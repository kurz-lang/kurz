"""Run every solution except Kurz (which has no compiler yet) and check what it does.

Usage: python benchmark/draft/run.py

Needs node, go, nim and gcc (with SQLite) on PATH, and `pip install fastapi uvicorn`.
The TypeScript web tasks need `npm install hono @hono/node-server zod` in the folder named by
the WORK_DIR environment variable (default: this folder). Programs run in temporary copies of
their task folders created there. Port 8000 must be free.
"""

import http.client
import json
import os
import shutil
import socket
import subprocess
import sys
import tempfile
import threading
import time
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

HERE = Path(__file__).parent
TASKS = HERE / "tasks"
WORK = os.environ.get("WORK_DIR", HERE)
LANGUAGES = ("py", "ts", "js", "java", "go", "c", "nim")
BUILD = {
    ".c": ["gcc", "-std=c17", "-O2", "-Wall", "-Wextra", "main.c", "-o", "main.exe", "-lsqlite3", "-lm"],
    ".go": ["go", "build", "-o", "main.exe", "main.go"],
    ".nim": ["nim", "c", "--hints:off", "--nimcache:cache", "-o:main.exe", "main.nim"],
}


class Site(BaseHTTPRequestHandler):
    """The small website that 03_web_fetch downloads from."""

    def do_GET(self):
        body = b"hello" if self.path == "/ok" else b"missing!"
        self.send_response(200 if self.path == "/ok" else 404)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):
        pass


def prepare(source, temp):
    """Copy the task, build it if needed, and return its folder and command."""
    folder = Path(temp) / "task"
    shutil.copytree(source.parent, folder)
    (folder / "package.json").write_text('{"type": "module"}')
    if source.suffix == ".go":
        for name in ("go.mod", "go.sum"):
            shutil.copy(HERE / name, folder)
    if source.suffix in BUILD:
        build = subprocess.run(BUILD[source.suffix], cwd=folder, capture_output=True, text=True)
        if build.returncode or build.stderr:
            raise AssertionError("build: " + (build.stderr or build.stdout).strip())
        return folder, [str(folder / "main.exe")]
    return folder, [{".py": sys.executable, ".ts": "node", ".js": "node", ".java": "java"}[source.suffix], source.name]


def check_output(source, temp, calls, expected):
    folder, command = prepare(source, temp)
    output = ""
    for args in calls:
        run = subprocess.run(command + args, cwd=folder, capture_output=True, text=True, timeout=60)
        assert run.returncode == 0, f"exit {run.returncode}: {run.stderr.strip()}"
        output += run.stdout
    assert output == expected, f"output:\n{output}"


def request(method, path, body=None, token=None):
    headers = {"Content-Type": "application/json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    data = json.dumps(body).encode() if body is not None else None
    call = urllib.request.Request(f"http://127.0.0.1:8000{path}", data, headers, method=method)
    try:
        with urllib.request.urlopen(call, timeout=30) as response:
            text = response.read()
            return response.status, json.loads(text) if text else None
    except urllib.error.HTTPError as error:
        return error.code, None


def expect(actual, wanted):
    assert actual == wanted, f"got {actual}, wanted {wanted}"


def check_crud():
    ana = {"id": 1, "name": "Ana", "age": 31}
    expect(request("GET", "/users"), (200, []))
    expect(request("POST", "/users", {"name": "Ana", "age": 31}), (201, ana))
    expect(request("POST", "/users", {"name": "", "age": 31}), (422, None))
    expect(request("POST", "/users", {"name": "Bo", "age": 151}), (422, None))
    expect(request("GET", "/users"), (200, [ana]))
    expect(request("GET", "/users/1"), (200, ana))
    expect(request("GET", "/users/9")[0], 404)
    expect(request("DELETE", "/users/1"), (204, None))
    expect(request("DELETE", "/users/1")[0], 404)


def check_auth():
    login = {"email": "ana@example.com", "password": "correct horse"}
    expect(request("POST", "/register", login), (201, {"email": login["email"]}))
    expect(request("POST", "/register", login)[0], 409)
    expect(request("POST", "/register", {**login, "password": "short"})[0], 422)
    expect(request("POST", "/login", {**login, "password": "wrong horse"})[0], 401)
    expect(request("POST", "/login", {**login, "email": "bo@example.com"})[0], 401)
    status, body = request("POST", "/login", login)
    expect(status, 200)
    expect(request("GET", "/me", token=body["token"]), (200, {"email": login["email"]}))
    expect(request("GET", "/me", token="made-up")[0], 401)


def check_links():
    status, body = request("POST", "/links", {"url": "https://example.com/a"})
    expect(status, 201)
    expect(request("POST", "/links", {"url": "nope"})[0], 422)
    expect(request("GET", "/missing")[0], 404)
    connection = http.client.HTTPConnection("127.0.0.1", 8000, timeout=30)
    connection.request("GET", "/" + body["code"])  # unlike urllib, this does not follow redirects
    response = connection.getresponse()
    expect((response.status, response.getheader("Location")), (307, "https://example.com/a"))
    connection.close()


def port_open():
    with socket.socket() as s:
        s.settimeout(0.5)
        return s.connect_ex(("127.0.0.1", 8000)) == 0


def check_server(source, temp, check):
    folder, command = prepare(source, temp)
    assert not port_open(), "port 8000 is already in use"
    with open(folder / "server.log", "w+") as log:
        server = subprocess.Popen(command, cwd=folder, stdout=log, stderr=log)
        try:
            deadline = time.monotonic() + 30
            while not port_open():
                if server.poll() is not None or time.monotonic() > deadline:
                    log.seek(0)
                    raise AssertionError("server did not start: " + log.read()[-800:])
                time.sleep(0.05)
            check()
        finally:
            if os.name == "nt":  # a virtual environment's python.exe starts a child process
                subprocess.run(["taskkill", "/F", "/T", "/PID", str(server.pid)], capture_output=True)
            else:
                server.terminate()
            server.wait()


def attempt(job):
    function, source, *rest = job
    with tempfile.TemporaryDirectory(dir=WORK, ignore_cleanup_errors=True) as temp:
        try:
            function(source, temp, *rest)
        except (AssertionError, OSError, subprocess.SubprocessError) as error:
            return source, f"FAIL {error}"
    return source, "ok"


def main():
    site = ThreadingHTTPServer(("127.0.0.1", 0), Site)
    threading.Thread(target=site.serve_forever, daemon=True).start()
    base = f"http://127.0.0.1:{site.server_port}"
    servers = {"01_web_crud": check_crud, "02_web_auth": check_auth, "21_url_shortener": check_links}

    programs, web = [], []
    for task in sorted(TASKS.iterdir()):
        for source in (task / f"main.{x}" for x in LANGUAGES):
            if not source.exists():
                continue
            if task.name in servers:
                web.append((check_server, source, servers[task.name]))
                continue
            calls = [[]]
            if task.name == "03_web_fetch":
                calls = [[f"{base}/ok", f"{base}/none", "http://127.0.0.1:1/"]]
                expected = f"{base}/ok 200 5\n{base}/none 404 8\nfailed\n"
            else:
                expected = (task / "expected.txt").read_text()
            if task.name == "11_todo_cli":
                calls = [["add", "buy milk"], ["add", "call Ana"], ["done", "1"], ["list"]]
            programs.append((check_output, source, calls, expected))

    with ThreadPoolExecutor(4) as pool:
        results = list(pool.map(attempt, programs))
    results += [attempt(job) for job in web]  # one at a time: they share port 8000

    for source, result in results:
        if result != "ok":
            print(f"{source.parent.name}/{source.name}: {result}")
    for x in LANGUAGES:
        own = [result for source, result in results if source.suffix == f".{x}"]
        print(f"{x}: {own.count('ok')} of {len(own)} passed")
    sys.exit(any(result != "ok" for _, result in results))


if __name__ == "__main__":
    main()
