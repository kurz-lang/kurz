"""The speed table in the documentation: each program here in AIPL (built), C, JavaScript and Python.

Usage: python benchmark/speed/compare.py [primes calls ...]

It checks that the four versions show the same, then shows the fastest of seven runs (three for Python) and the
largest memory each used. The runs take turns, so that other work on the computer slows every program alike.
Needs Windows, node on PATH, and the Clang that AIPL downloads (setup.cmd clang). Do nothing else on the computer
meanwhile.
"""

import ctypes
import subprocess
import sys
import tempfile
import time
from ctypes import wintypes
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
AIPL = ROOT / "aipl.exe"
CLANG = [ROOT / "tools/zig/zig.exe", "cc", "-O2", "-mcpu=baseline", "-fno-sanitize=undefined", "-s"]
PROGRAMS = ["primes", "calls", "matrix", "sort", "maps", "objects", "text"]


class Counters(ctypes.Structure):
    _fields_ = [("size", wintypes.DWORD), ("faults", wintypes.DWORD), ("peak", ctypes.c_size_t), ("others", ctypes.c_size_t * 7)]


def run(command):
    """Seconds, peak memory in MB, and output"""
    start = time.perf_counter()
    process = subprocess.Popen([str(x) for x in command], cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    output, _ = process.communicate()
    seconds = time.perf_counter() - start
    counters = Counters()
    counters.size = ctypes.sizeof(counters)
    ctypes.windll.psapi.GetProcessMemoryInfo(int(process._handle), ctypes.byref(counters), counters.size)
    return seconds, counters.peak / 2**20, output.replace(b"\r", b"")


with tempfile.TemporaryDirectory() as folder:
    folder = Path(folder)
    names = sys.argv[1:] or PROGRAMS
    commands = {}
    for name in names:
        subprocess.run([AIPL, "build", HERE / f"{name}.aipl"], check=True, capture_output=True)
        (HERE / f"{name}.exe").replace(folder / f"{name}-aipl.exe")
        subprocess.run([*CLANG, HERE / f"{name}.c", "-o", folder / f"{name}-c.exe"], check=True)
        commands[name] = [[folder / f"{name}-aipl.exe"], [folder / f"{name}-c.exe"], ["node", f"{name}.js"], [sys.executable, f"{name}.py"]]
    # Every program runs once in each round, so that anything else the computer does slows all of them alike.
    # The first round only warms up: Windows checks a new program file the first times it runs.
    best = {}
    for round in range(8):
        for name in names:
            for language, command in enumerate(commands[name]):
                if language == 3 and round not in (0, 3, 5, 7):
                    continue
                seconds, memory, output = run(command)
                if round == 0:
                    best[name, language] = [1e9, 0, output]
                    continue
                old = best[name, language]
                best[name, language] = [min(old[0], seconds), max(old[1], memory), old[2]]
    print("| Program | AIPL | C | JavaScript | Python |")
    print("|---|---|---|---|---|")
    for name in names:
        results = [best[name, language] for language in range(4)]
        same = len({r[2] for r in results}) == 1
        cells = " | ".join(f"{seconds:.2f} s, {memory:.0f} MB" for seconds, memory, _ in results)
        print(f"| {name} | {cells} |" + ("" if same else " DIFFERENT OUTPUT"), flush=True)
