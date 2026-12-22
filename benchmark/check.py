"""Runs the programs written in today's Kurz, checks what they show, and counts their tokens.

Usage: python benchmark/check.py    (after `pip install tiktoken`)

tasks/ has Kurz solutions to the tasks in draft/tasks that Kurz can do so far; they must show expected.txt.
new/ has tasks written after the language was settled; the Kurz and Python programs must show the same.
real/ has everyday programs in Kurz and Python: each runs in a fresh copy of the folder, with the arguments on each line
of its .commands file if it has one. links is a web app: real/links_check.py compares its answers (it needs flask).
Comment lines are not counted there, and the web app and the shop from app/ and shop/ count too.
speed/ has the programs behind the speed table in the documentation.
"""

import os
import shutil
import subprocess
import tempfile
import sys
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
Kurz = ROOT / ("kurz.exe" if os.name == "nt" else "kurz")
encoding = tiktoken.get_encoding("o200k_base")


def tokens(path):
    return len(encoding.encode(path.read_text(encoding="utf-8")))


def output(command, folder):
    run = subprocess.run([str(x) for x in command], cwd=folder, capture_output=True, text=True, encoding="utf-8")
    return run.stdout if run.returncode == 0 else f"exit {run.returncode}: {run.stderr}"


def report(title, savings):
    print(title)
    for language, values in savings.items():
        print(f"  {language}: {100 * sum(values) / len(values):.0f}% fewer tokens on average, in {len(values)} tasks")


failed = 0
savings = {}
for program in sorted((HERE / "tasks").glob("*.kurz")):
    folder = next((HERE / "draft" / "tasks").glob(f"{program.stem}_*"))
    if output([Kurz, "run", program], folder) != (folder / "expected.txt").read_text(encoding="utf-8"):
        print("FAILED", folder.name)
        failed += 1
    for other in folder.glob("main.*"):
        if other.suffix != ".kurz":
            savings.setdefault(other.suffix[1:], []).append(1 - tokens(program) / tokens(other))
report("Tasks used while designing the language", savings)

savings = {}
for program in sorted((HERE / "new").glob("*.kurz")):
    other = program.with_suffix(".py")
    if output([Kurz, "run", program], program.parent) != output([sys.executable, other], program.parent):
        print("FAILED", program.stem)
        failed += 1
    savings.setdefault("py", []).append(1 - tokens(program) / tokens(other))
report("New tasks", savings)


def code_tokens(path):
    lines = path.read_text(encoding="utf-8").split("\n")
    return len(encoding.encode("\n".join(x for x in lines if not x.lstrip().startswith("#"))))


def everyday_output(program, command):
    folder = Path(tempfile.mkdtemp())
    for data in (HERE / "real").iterdir():
        if data.suffix not in [".kurz", ".py"]:
            shutil.copy(data, folder)
    commands = program.with_suffix(".commands")
    lines = commands.read_text().splitlines() if commands.exists() else [""]
    shown = "".join(output(command + [program] + line.split(), folder) for line in lines)
    shutil.rmtree(folder, ignore_errors=True)
    return shown


savings = []
print("Everyday programs, against Python")
pairs = [(x, x.with_suffix(".py")) for x in sorted((HERE / "real").glob("*.kurz"))]
pairs += [(ROOT / "examples" / "expenses.kurz", HERE / "app" / "flask_app.py"), (HERE / "shop" / "shop.kurz", HERE / "shop" / "shop.py")]
for program, other in pairs:
    if program.parent.name == "real" and program.stem != "links":
        if everyday_output(program, [Kurz, "run"]) != everyday_output(other, [sys.executable]):
            print("FAILED", program.stem)
            failed += 1
    saving = 1 - code_tokens(program) / code_tokens(other)
    savings.append(saving)
    print(f"  {program.stem}: {code_tokens(program)} and {code_tokens(other)} tokens, {100 * saving:.0f}% fewer")
print(f"  {100 * sum(savings) / len(savings):.1f}% fewer tokens on average, in {len(savings)} programs")
sys.exit(failed > 0)
