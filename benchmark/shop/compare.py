"""Compares one ordinary program, a shop with 5 million orders, in seven languages.

Usage: python benchmark/shop/compare.py    (after `pip install tiktoken`)

It shows the size, build time, running time and memory of each version, after checking that all of them show the same.
Then it runs the programs in benchmark/mistakes. Needs Windows, with go, nim, java and node on PATH. C uses the Clang
that comes with AIPL. Do nothing else on the computer meanwhile.
"""

import ctypes
import os
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
AIPL = ROOT / "aipl.exe"
CLANG = [ROOT / "tools/zig/zig.exe", "cc", "-O2", "-mcpu=baseline", "-fno-sanitize=undefined", "-s"]
ROUNDS = 5


def java_folder():
    """The java on PATH can be a small program that starts the real one."""
    shown = subprocess.run(["java", "-XshowSettings:properties", "-version"], capture_output=True, text=True).stderr
    return Path(re.search(r"java\.home = (.+)", shown)[1].strip()) / "bin"


JAVA = java_folder()
# language: source, how to build it, how to run it, the program file
LANGUAGES = {
    "AIPL": ("shop.aipl", [AIPL, "build", "shop.aipl"], ["shop.exe"], "shop.exe"),
    "C": ("shop.c", [*CLANG, "shop.c", "-o", "c.exe"], ["c.exe"], "c.exe"),
    "Go": ("shop.go", ["go", "build", "-o", "go.exe", "shop.go"], ["go.exe"], "go.exe"),
    "Nim": ("shop.nim", ["nim", "c", "-d:release", "--hints:off", "--nimcache:nc", "-o:nim.exe", "shop.nim"], ["nim.exe"], "nim.exe"),
    "Java": ("Shop.java", [JAVA / "javac", "Shop.java"], [JAVA / "java", "Shop"], None),
    "TypeScript": ("shop.ts", None, ["node", "shop.ts"], None),
    "Python": ("shop.py", None, [sys.executable, "shop.py"], None),
    "Python, in a function": ("shop_in_function.py", None, [sys.executable, "shop_in_function.py"], None),
    "AIPL, from memory": ("shop.aipl", None, [AIPL, "run", "shop.aipl"], None),
}


class Counters(ctypes.Structure):
    _fields_ = [("size", ctypes.c_uint32), ("faults", ctypes.c_uint32), ("peak", ctypes.c_size_t), ("others", ctypes.c_size_t * 7)]


def run(command, folder):
    """Seconds, peak memory in MB, output and exit code"""
    first = folder / command[0] if (folder / command[0]).exists() else shutil.which(command[0])
    start = time.perf_counter()
    process = subprocess.Popen([first, *command[1:]], cwd=folder, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    output, _ = process.communicate()
    seconds = time.perf_counter() - start
    counters = Counters(size=ctypes.sizeof(Counters))
    ask = ctypes.windll.psapi.GetProcessMemoryInfo
    ask.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_uint32]
    ask(int(process._handle), ctypes.byref(counters), counters.size)
    return seconds, counters.peak / 2**20, output.decode("utf-8", "replace").replace("\r", ""), process.returncode


def build_seconds(source, command, folder):
    """The middle of three builds, each after a change, so that nothing is reused"""
    original = (folder / source).read_text(encoding="utf-8")
    comment = "#" if source.endswith((".aipl", ".nim")) else "//"
    seconds = []
    for i in range(4):  # the first one also prepares the language's own libraries
        (folder / source).write_text(f"{original}{comment} {i}\n", encoding="utf-8", newline="\n")
        result = run(command, folder)
        if result[3] != 0:
            sys.exit(f"cannot build {source}:\n{result[2]}")
        seconds.append(result[0])
    (folder / source).write_text(original, encoding="utf-8", newline="\n")
    return statistics.median(seconds[1:])


encoding = tiktoken.get_encoding("o200k_base")
with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as temporary:
    folder = Path(temporary)
    for file in [*HERE.glob("*hop*.*"), *(HERE.parent / "mistakes").iterdir()]:
        shutil.copy(file, folder)
    facts, runs = {}, {name: [] for name in LANGUAGES}
    for name, (source, build, _, program) in LANGUAGES.items():
        text = (folder / source).read_text(encoding="utf-8")
        facts[name] = [len(encoding.encode(text)), sum(1 for line in text.splitlines() if line.strip())]
        facts[name].append(f"{build_seconds(source, build, folder):.2f} s" if build else "-")
        facts[name].append(f"{(folder / program).stat().st_size / 1024:.0f} KB" if program else "-")
    for _ in range(ROUNDS):
        for name, (_, _, command, _) in LANGUAGES.items():
            runs[name].append(run(command, folder))
    expected = runs["Python"][0][2]
    print("| Language | Tokens | Lines | Build | Program file | Time | Memory |\n|---|---|---|---|---|---|---|")
    for name, results in runs.items():
        if any(result[2] != expected or result[3] for result in results):
            sys.exit(f"{name} shows something else")
        seconds, memory = statistics.median(x[0] for x in results), statistics.median(x[1] for x in results)
        print(f"| {name} | {' | '.join(map(str, facts[name]))} | {seconds:.2f} s | {memory:.0f} MB |")

    for mistake in ("typo", "position", "large_number"):
        print(f"\n{mistake}")
        commands = {
            "AIPL": [AIPL, "run", f"{mistake}.aipl"], "C": [*CLANG, f"{mistake}.c", "-o", "m.exe"],
            "Go": ["go", "run", f"{mistake}.go"], "Nim": ["nim", "r", "-d:release", "--hints:off", "--nimcache:nm", f"{mistake}.nim"],
            "Java": [JAVA / "java", f"{mistake}.java"], "TypeScript": ["node", f"{mistake}.ts"],
            "Python": [sys.executable, f"{mistake}.py"],
        }
        for name, command in commands.items():
            _, _, output, code = run(command, folder)
            if name == "C" and code == 0:
                _, _, output, code = run(["m.exe"], folder)
            print(f"  {name}: exit code {code}: {' / '.join(output.split(chr(10)))[-150:]}")
