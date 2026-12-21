"""Compares the online store in examples/store with the same store in Python, FastAPI and SQLModel.

Usage: python benchmark/store/compare.py    (after `pip install tiktoken fastapi sqlmodel uvicorn`)

Both run the same 30 requests, which must give the same answers. Then it counts the tokens of everything an AI
would write or read: the server, the web page they share, and for AIPL the guide llms.txt. Port 8000 must be free.
"""

import http.client
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
STORE = ROOT / "examples" / "store"
AIPL = ROOT / ("aipl.exe" if os.name == "nt" else "aipl")
PRODUCT = "/products"
STEPS = [
    ("POST", "/products", {"name": "Lamp", "price": 25.5, "stock": 10}),
    ("POST", "/products", {"name": "Desk", "price": 120, "stock": 2}),
    ("POST", "/products", {"name": "Mug", "price": 4.25}),
    ("POST", "/products", {"name": "  ", "price": 3}),
    ("POST", "/products", {"name": "Free", "price": 0}),
    ("POST", "/products", {"price": 3}),
    ("POST", "/products/3/stock", {"add": 50}),
    ("POST", "/products/3/stock", {"add": -100}),
    ("POST", "/products/9/stock", {"add": 1}),
    ("GET", "/products?search=a", None),
    ("GET", "/products?max_price=30", None),
    ("POST", "/customers", {"name": "Ana", "email": "ana@example.com"}),
    ("POST", "/customers", {"name": "Bo", "email": "bo@example.com"}),
    ("POST", "/customers", {"name": "Ana again", "email": "ana@example.com"}),
    ("POST", "/customers", {"name": "Cy", "email": "no address"}),
    ("POST", "/orders", {"customer": 1, "items": [{"product": 1, "count": 2}, {"product": 3, "count": 4}]}),
    ("POST", "/orders", {"customer": 2, "items": [{"product": 2, "count": 1}]}),
    ("POST", "/orders", {"customer": 2, "items": [{"product": 2, "count": 5}]}),
    ("POST", "/orders", {"customer": 2, "items": []}),
    ("POST", "/orders", {"customer": 7, "items": [{"product": 1, "count": 1}]}),
    ("POST", "/orders", {"customer": 1, "items": [{"product": 8, "count": 1}]}),
    ("POST", "/orders", {"customer": 1, "items": [{"product": 1, "count": 0}]}),
    ("GET", "/sales", None),
    ("POST", "/orders/1/cancel", None),
    ("POST", "/orders/1/cancel", None),
    ("POST", "/orders/5/cancel", None),
    ("GET", "/sales", None),
    ("GET", "/products", None),
    ("GET", "/customers/1", None),
    ("GET", "/customers/4", None),
]


def answers(command, folder):
    shutil.copy(STORE / "store.html", folder)
    process = subprocess.Popen(command, cwd=folder, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        for _ in range(500):
            try:
                connection = http.client.HTTPConnection("127.0.0.1", 8000, timeout=10)
                connection.request("GET", "/")
                page = connection.getresponse().read().decode()
                break
            except OSError:
                time.sleep(0.02)
        else:
            sys.exit(f"this did not start: {command}")
        result = [page == (STORE / "store.html").read_text(encoding="utf-8")]
        for method, path, body in STEPS:
            connection = http.client.HTTPConnection("127.0.0.1", 8000, timeout=10)
            connection.request(method, path, None if body is None else json.dumps(body), {"Content-Type": "application/json"})
            answer = connection.getresponse()
            text = answer.read()
            # Wrong input gets 400 in AIPL and 422 in FastAPI; only the status of a refusal is compared.
            status = "refused" if answer.status in (400, 422) else answer.status
            result.append((method, path, status, json.loads(text) if answer.status == 200 else None))
        return result
    finally:
        process.kill()
        process.wait()


encoding = tiktoken.get_encoding("o200k_base")


def tokens(path):
    lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
    return len(encoding.encode("".join(line for line in lines if not line.startswith("#")).strip() + "\n"))


with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as first, tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as second:
    shutil.copy(STORE / "store.aipl", first)
    subprocess.run([AIPL, "build", Path(first) / "store.aipl"], check=True, stdout=subprocess.DEVNULL)
    ours = answers([Path(first) / ("store.exe" if os.name == "nt" else "store")], Path(first))
    theirs = answers([sys.executable, HERE / "store_fastapi.py"], Path(second))
different = [(a, b) for a, b in zip(ours, theirs) if a != b]
for a, b in different:
    print("AIPL:   ", a, "\nPython: ", b)
print(f"{len(STEPS)} requests and the page: {'the same answers' if not different else f'{len(different)} differ'}")

server, python, html, guide = tokens(STORE / "store.aipl"), tokens(HERE / "store_fastapi.py"), tokens(STORE / "store.html"), tokens(ROOT / "llms.txt")
print(f"| | AIPL | Python | AIPL saves |\n|---|---|---|---|")
print(f"| Server | {server} | {python} | {100 * (1 - server / python):.0f}% |")
print(f"| With the web page | {server + html} | {python + html} | {100 * (1 - (server + html) / (python + html)):.0f}% |")
print(f"| With the page and the AIPL guide | {server + html + guide} | {python + html} | {100 * (1 - (server + html + guide) / (python + html)):.0f}% |")
sys.exit(1 if different else 0)
