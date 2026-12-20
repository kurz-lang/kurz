"""Runs the programs written in today's AIPL, checks what they show, and counts their tokens.

Usage: python benchmark/today/check.py    (after `pip install tiktoken`)

tasks/ has AIPL solutions to the tasks in benchmark/tasks that AIPL can do so far; they must show expected.txt.
new/ has tasks written after the language was settled; the AIPL and Python programs must show the same.
speed/ has the programs behind the speed table in the documentation.
"""

import os
import subprocess
import sys
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
AIPL = ROOT / ("aipl.exe" if os.name == "nt" else "aipl")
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
for program in sorted((HERE / "tasks").glob("*.aipl")):
    folder = next((ROOT / "benchmark" / "tasks").glob(f"{program.stem}_*"))
    if output([AIPL, "run", program], folder) != (folder / "expected.txt").read_text(encoding="utf-8"):
        print("FAILED", folder.name)
        failed += 1
    for other in folder.glob("main.*"):
        if other.suffix != ".aipl":
            savings.setdefault(other.suffix[1:], []).append(1 - tokens(program) / tokens(other))
report("Tasks used while designing the language", savings)

savings = {}
for program in sorted((HERE / "new").glob("*.aipl")):
    other = program.with_suffix(".py")
    if output([AIPL, "run", program], program.parent) != output([sys.executable, other], program.parent):
        print("FAILED", program.stem)
        failed += 1
    savings.setdefault("py", []).append(1 - tokens(program) / tokens(other))
report("New tasks", savings)
sys.exit(failed > 0)
