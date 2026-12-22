"""Runs links.kurz and links.py in turn on port 8000, sends both the same requests and shows the status of each."""
import http.client, json, os, subprocess, sys, tempfile, time, shutil
from pathlib import Path
HERE = Path(__file__).resolve().parent
KURZ = HERE.parent.parent / ("kurz.exe" if os.name == "nt" else "kurz")
STEPS = [("POST", "/links", {"code": "kurz", "url": "https://example.com/kurz"}),
         ("POST", "/links", {"code": "docs", "url": "https://example.com/docs"}),
         ("POST", "/links", {"code": "kurz", "url": "https://example.com/other"}),
         ("POST", "/links", {"code": "bad", "url": "ftp://example.com"}),
         ("GET", "/docs", None), ("GET", "/docs", None), ("GET", "/kurz", None), ("GET", "/nothing", None),
         ("GET", "/links", None), ("DELETE", "/links/kurz", None), ("DELETE", "/links/kurz", None), ("GET", "/links", None)]
def run(command):
    folder = tempfile.mkdtemp()
    server = subprocess.Popen(command, cwd=folder, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    for _ in range(100):
        try: http.client.HTTPConnection("127.0.0.1", 8000).request("GET", "/links"); break
        except OSError: time.sleep(0.1)
    shown = []
    for method, path, body in STEPS:
        c = http.client.HTTPConnection("127.0.0.1", 8000)
        c.request(method, path, json.dumps(body) if body else None, {"Content-Type": "application/json"})
        r = c.getresponse(); text = r.read().decode()
        if r.status == 200 and text.startswith("["): text = json.dumps([{k: v for k, v in x.items()} for x in json.loads(text)], sort_keys=True)
        elif r.status == 200: text = json.dumps(json.loads(text), sort_keys=True)
        else: text = r.getheader("Location", "")
        shown.append(f"{method} {path} {r.status} {text}")
    server.kill(); server.wait(); shutil.rmtree(folder, ignore_errors=True)
    return shown
a = run([KURZ, "run", HERE / "links.kurz"]); b = run([sys.executable, HERE / "links.py"])
for x, y in zip(a, b): print(("same  " if x == y else "DIFF  ") + x + ("" if x == y else "\n      " + y))
