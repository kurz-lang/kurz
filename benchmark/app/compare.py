"""Compares examples/expenses.aipl with the same web app in Python: answers, tokens, speed and memory.

Usage: python benchmark/app/compare.py    (after `pip install tiktoken fastapi sqlmodel uvicorn flask`)

Each app runs on its own in an empty folder. Port 8000 must be free. Memory is only measured on Windows and Linux.
"""

import http.client
import json
import os
import shutil
import socket
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
AIPL = ROOT / ("aipl.exe" if os.name == "nt" else "aipl")
SOURCES = {
    "AIPL": ROOT / "examples" / "expenses.aipl",
    "Python, FastAPI and SQLModel": HERE / "fastapi_app.py",
    "Python, Flask and sqlite3": HERE / "flask_app.py",
}
REQUESTS = 3000
ROUNDS = 3
STEPS = [
    ("POST", "/expenses", {"person": "Ana", "item": "tea", "amount": 2.5}),
    ("POST", "/expenses", {"person": "Bo", "item": "cake", "amount": 4.0}),
    ("POST", "/expenses", {"person": "Ana", "item": "milk", "amount": 1.5}),
    ("POST", "/expenses", {"person": "Ana", "item": "nothing", "amount": -1}),
    ("POST", "/expenses", {"person": "Ana"}),
    ("GET", "/totals", None),
    ("POST", "/expenses/2/pay", None),
    ("POST", "/expenses/9/pay", None),
    ("DELETE", "/expenses/1", None),
    ("DELETE", "/expenses/1", None),
    ("GET", "/expenses", None),
    ("GET", "/totals", None),
]


def tokens(path):
    lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
    code = "".join(line for line in lines if not line.startswith("#")).strip() + "\n"
    return len(tiktoken.get_encoding("o200k_base").encode(code))


def ask(connection, method, path, body=None):
    data = None if body is None else json.dumps(body)
    connection.request(method, path, data, {"Content-Type": "application/json"})
    answer = connection.getresponse()
    return answer.status, answer.read()


def memory(process):
    if os.name == "nt":
        command = ["powershell", "-NoProfile", "-Command", f"(Get-Process -Id {process.pid}).WorkingSet64"]
        return int(subprocess.run(command, capture_output=True, text=True).stdout) / 2**20
    status = Path(f"/proc/{process.pid}/status")
    if not status.exists():
        return 0
    return int(status.read_text().split("VmRSS:")[1].split()[0]) / 1024


def try_app(command):
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as folder:
        process = subprocess.Popen(command, cwd=folder, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        try:
            while True:
                try:
                    connection = http.client.HTTPConnection("127.0.0.1", 8000, timeout=10)
                    ask(connection, "GET", "/totals")
                    break
                except OSError:
                    if process.poll() is not None:
                        sys.exit(f"this app did not start: {command}")
                    time.sleep(0.02)
            answers = []
            for step in STEPS:
                status, text = ask(http.client.HTTPConnection("127.0.0.1", 8000, timeout=10), *step)
                # an incomplete expense gets 400 in two of the apps and 422 in the other
                answers.append((status if status < 400 or status == 404 else "refused", json.loads(text) if status == 200 else None))
            start = time.perf_counter()
            for _ in range(REQUESTS):
                ask(connection, "GET", "/totals")
            speed = REQUESTS / (time.perf_counter() - start)
            return answers, speed, memory(process)
        finally:
            process.kill()
            process.wait()


with socket.socket() as test:
    if test.connect_ex(("127.0.0.1", 8000)) == 0:
        sys.exit("port 8000 is in use")

with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as build:
    source = Path(build) / "expenses.aipl"
    shutil.copy(SOURCES["AIPL"], source)
    subprocess.run([AIPL, "build", source], check=True, stdout=subprocess.DEVNULL)
    commands = {name: [sys.executable, path] for name, path in SOURCES.items()}
    commands["AIPL"] = [source.with_suffix(".exe" if os.name == "nt" else "")]
    results = {name: [] for name in SOURCES}
    for _ in range(ROUNDS):
        for name, command in commands.items():
            results[name].append(try_app(command))

expected = results["AIPL"][0][0]
own = tokens(SOURCES["AIPL"])
for name, rounds in results.items():
    if any(answers != expected for answers, _, _ in rounds):
        sys.exit(f"{name} gives other answers")
    size = tokens(SOURCES[name])
    speed = sorted(speed for _, speed, _ in rounds)[ROUNDS // 2]
    used = sorted(used for _, _, used in rounds)[ROUNDS // 2]
    print(f"{name}: {size} tokens (AIPL saves {100 * (1 - own / size):.0f}%), {speed:.0f} requests per second, {used:.0f} MB")
