"""Ten programs in eight languages: checks that they all show the same, then measures them.

Usage: python benchmark/projects/compare.py [sudoku lisp ...]
       python benchmark/projects/compare.py --drawn [ledger types ...]     the ten in benchmark/drawn, whose tasks were drawn at random

Shows the middle time of five runs, the most memory used and the tokens without comments. The runs take turns, in random
order. Languages that are not on PATH (node, lua, luajit, ruby, perl, gcc, rustc) are left out. Memory needs Windows, and
tokens need: pip install tiktoken. Do nothing else on the computer meanwhile. It takes about five minutes.
"""

import ctypes
import random
import re
import shutil
import subprocess
import sys
import tempfile
import time
from ctypes import wintypes
from pathlib import Path
from statistics import median

HERE = Path(__file__).resolve().parent
KURZ = HERE.parent.parent / ("kurz.exe" if sys.platform == "win32" else "kurz")
EXE = ".exe" if sys.platform == "win32" else ""
ENDINGS = {"kurz": "kurz", "python": "py", "js": "js", "lua": "lua", "luajit": "lua", "ruby": "rb", "perl": "pl", "c": "c", "rust": "rs"}
PROGRAMS = {"python": sys.executable, "js": "node", "c": "gcc", "rust": "rustc", "kurz": str(KURZ)}
ROUNDS = 5


class Counters(ctypes.Structure):
    _fields_ = [("size", wintypes.DWORD), ("faults", wintypes.DWORD), ("peak", ctypes.c_size_t), ("others", ctypes.c_size_t * 7)]


def without_comments(text, lang):
    mark = {"lua": "--", "luajit": "--", "c": "//", "js": "//", "rust": "//"}.get(lang, "#")
    out = []
    for line in text.splitlines():
        quote, cut, i = "", len(line), 0
        while i < len(line):
            c = line[i]
            if quote:
                if c == "\\":
                    i += 1
                elif c == quote:
                    quote = ""
            elif c == "'" and lang == "rust":
                if re.match(r"'(\\.|[^\\'])'", line[i:]):  # a character, and not a lifetime
                    i = line.index("'", i + 2)
            elif c in "\"'`" and not (lang == "kurz" and c != '"'):
                quote = c
            elif line.startswith(mark, i) and (i == 0 or line[i - 1] == " "):
                cut = i
                break
            i += 1
        kept = line[:cut].rstrip()
        if kept or (cut == len(line) and line == ""):
            out.append(kept)
    text = "\n".join(out).strip("\n") + "\n"
    return re.sub(r'\n +"""[^"]*"""(?=\n)', "", text) if lang == "python" else text


def command(folder, lang, build):
    source, program = folder / f"main.{ENDINGS[lang]}", build / f"{folder.name}-{lang}{EXE}"
    tool = shutil.which(PROGRAMS.get(lang, lang))
    if lang == "kurz":
        subprocess.run([tool, "build", source], check=True, stdout=subprocess.DEVNULL)
        shutil.move(source.with_name("main" + EXE), program)
    elif lang == "c":
        subprocess.run([tool, "-O2", "-s", "-o", program, source, "-lm"], check=True)
    elif lang == "rust":
        subprocess.run([tool, "--edition", "2021", "-C", "opt-level=2", "-C", "strip=symbols", "-o", program, source], check=True)
    start = [program] if lang in ("kurz", "c", "rust") else [tool, source.name]
    return [str(x) for x in start] + (["input.txt"] if (folder / "input.txt").exists() else [])


def run(line, folder):
    """Seconds and peak memory in MB"""
    with tempfile.TemporaryFile() as out:
        start = time.perf_counter()
        process = subprocess.Popen(line, cwd=folder, stdout=out)
        process.wait()
        seconds = time.perf_counter() - start
        out.seek(0)
        if out.read().replace(b"\r", b"") != (folder / "expected.txt").read_bytes():
            sys.exit(f"{folder.name}: {line[0]} shows something else")
    counters = Counters()
    if sys.platform == "win32":
        counters.size = ctypes.sizeof(counters)
        ctypes.windll.psapi.GetProcessMemoryInfo(int(process._handle), ctypes.byref(counters), counters.size)
    return seconds, counters.peak / 1e6


def main():
    wanted = [name for name in sys.argv[1:] if name != "--drawn"]
    if not (HERE / "log_analyzer/input.txt").exists():
        subprocess.run([sys.executable, HERE / "make_inputs.py"], check=True)
    home = HERE.parent / "drawn" if "--drawn" in sys.argv else HERE
    folders = [f for f in sorted(home.iterdir()) if (f / "main.kurz").exists() and (not wanted or f.name in wanted)]
    langs = [lang for lang in ENDINGS if shutil.which(PROGRAMS.get(lang, lang))]
    print("Languages:", ", ".join(langs))
    try:
        import tiktoken
        count = lambda text: len(tiktoken.get_encoding("o200k_base").encode(text))
    except ImportError:
        count = lambda text: 0
    with tempfile.TemporaryDirectory() as build:
        jobs = {(f, lang): command(f, lang, Path(build)) for f in folders for lang in langs}
        results = {job: [] for job in jobs}
        for number in range(ROUNDS + 1):  # the first round only warms up
            for job in random.sample(list(jobs), len(jobs)):
                result = run(jobs[job], job[0])
                if number: results[job].append(result)
    middle = lambda job, part: median(x[part] for x in results[job])
    tokens = {(f, lang): count(without_comments((f / f"main.{ENDINGS[lang]}").read_text(encoding="utf8"), lang)) for f, lang in jobs}
    for title, value, form in [("Milliseconds", lambda job: middle(job, 0) * 1000, "{:.0f}"), ("Memory in MB", lambda job: middle(job, 1), "{:.1f}"), ("Tokens", tokens.get, "{}")]:
        print(f"\n| {title} | {' | '.join(langs)} |\n|---|{'---|' * len(langs)}")
        for f in folders:
            print(f"| {f.name} | {' | '.join(form.format(value((f, lang))) for lang in langs)} |")
        total = [[value((f, lang)) for f in folders] for lang in langs]
        name = "middle one" if title.startswith("Memory") else "together"
        print(f"| **{name}** | {' | '.join(form.format(median(x) if title.startswith('Memory') else sum(x)) for x in total)} |")


if __name__ == "__main__":
    main()
