"""python check.py NAME [NAME ...]: runs the programs in this folder and compares them with expected/NAME.txt"""
import subprocess, sys, pathlib, time
here = pathlib.Path(__file__).parent; ext = "kurz" if (here / "GUIDE.md").exists() else "py"
for name in sys.argv[1:]:
    path = here / f"{name}.{ext}"
    command = ["C:/Users/abdul/Desktop/AIPL/kurz.exe", "run", str(path)] if ext == "kurz" else [sys.executable, str(path)]
    try: r = subprocess.run(command, capture_output=True, timeout=120); out, err, code = r.stdout.decode("utf8", "replace").replace("\r", ""), r.stderr.decode("utf8", "replace"), r.returncode
    except subprocess.TimeoutExpired: out, err, code = "", "stopped after 120 seconds", 1
    wanted = (here / "expected" / f"{name}.txt").read_text(encoding="utf8").replace("\r", "")
    right = out == wanted and code == 0
    with open(here / "attempts.log", "a", encoding="utf8") as log: log.write(f"{name} {'right' if right else 'wrong'} {err.strip()[:300]!r}\n")
    print(f"{name}: right" if right else f"{name}: WRONG\n--- it printed:\n{out[:1500]}\n--- expected:\n{wanted[:1500]}\n--- messages:\n{err[-1500:]}")
