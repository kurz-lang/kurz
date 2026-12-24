"""Six programs in Kurz and Python: checks their results and measures time, memory and tokens.

They were written after Kurz got models with several kinds of value. Kurz was not made shorter for them; only faults that they found were corrected.
From the Kurz folder, on Windows: python benchmark/six/compare.py
"""
import ctypes
import random
import subprocess
import sys
import time
from ctypes import wintypes
from pathlib import Path
from statistics import median

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "projects"))
from compare import without_comments  # noqa: E402

KURZ = HERE.parent.parent / "kurz.exe"
ROUNDS = 7


class Memory(ctypes.Structure):
    _fields_ = [("size", wintypes.DWORD), ("faults", wintypes.DWORD), ("peak", ctypes.c_size_t), ("others", ctypes.c_size_t * 7)]


def run(command, folder):
    start = time.perf_counter()
    process = subprocess.Popen(command, stdout=subprocess.PIPE)
    shown = process.stdout.read()
    process.wait()
    taken = time.perf_counter() - start
    wanted = (folder / "expected.txt").read_bytes().replace(b"\r", b"")
    assert shown.replace(b"\r", b"") == wanted, f"wrong result: {command}"
    memory = Memory(size=ctypes.sizeof(Memory))
    ctypes.windll.psapi.GetProcessMemoryInfo(int(process._handle), ctypes.byref(memory), memory.size)
    return taken * 1000, memory.peak / 1e6


def main():
    import tiktoken
    count = tiktoken.get_encoding("o200k_base").encode
    folders = sorted(path.parent for path in HERE.glob("*/main.kurz"))
    commands = {}
    for folder in folders:
        subprocess.run([KURZ, "build", folder / "main.kurz"], check=True, stdout=subprocess.DEVNULL)
        commands[folder, "kurz"] = [folder / "main.exe"]
        commands[folder, "python"] = [sys.executable, folder / "main.py"]
    results = {job: [] for job in commands}
    for turn in range(ROUNDS + 1):  # the first one only warms up
        for job in random.sample(list(commands), len(commands)):
            result = run(commands[job], job[0])
            if turn:
                results[job].append(result)
    print("| Program | Tokens: Kurz | Python | Milliseconds: Kurz | Python | MB: Kurz | Python |\n|---|---|---|---|---|---|---|")
    total = [0] * 4
    for folder in folders:
        tokens = [len(count(without_comments((folder / f"main.{end}").read_text(encoding="utf8"), lang))) for lang, end in [("kurz", "kurz"), ("python", "py")]]
        times, sizes = ([median(x[i] for x in results[folder, lang]) for lang in ("kurz", "python")] for i in (0, 1))
        total = [a + b for a, b in zip(total, tokens + times)]
        print(f"| {folder.name} | {tokens[0]} | {tokens[1]} | {times[0]:.0f} | {times[1]:.0f} | {sizes[0]:.1f} | {sizes[1]:.1f} |")
        (folder / "main.exe").unlink()
    print(f"| **together** | {total[0]} | {total[1]} | {total[2]:.0f} | {total[3]:.0f} | | |")


main()
