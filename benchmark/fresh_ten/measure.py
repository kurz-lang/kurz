"""Runs every program several times in turn and keeps the best time, processor time and highest memory.
python measure.py BIN_FOLDER LUA_EXE OUT_JSON ROUNDS SLOW_ROUNDS"""
import ctypes, json, subprocess, sys, time
from ctypes import wintypes
from pathlib import Path
from measure_names import TASKS, LANGS

HERE = Path(__file__).parent
bin_folder, lua, out, rounds, slow_rounds = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), int(sys.argv[5])

class Counters(ctypes.Structure):
    _fields_ = [("cb", wintypes.DWORD), ("faults", wintypes.DWORD)] + [(n, ctypes.c_size_t) for n in ("peak", "ws", "a", "b", "c", "d", "pagefile", "peak_pagefile")]

k32 = ctypes.WinDLL("kernel32", use_last_error=True)
k32.K32GetProcessMemoryInfo.argtypes = [wintypes.HANDLE, ctypes.POINTER(Counters), wintypes.DWORD]
k32.GetProcessTimes.argtypes = [wintypes.HANDLE] + [ctypes.POINTER(wintypes.FILETIME)] * 4

def command(task, lang):
    if lang == "js": return ["node", str(HERE / task / "main.js")]
    if lang == "py": return [sys.executable, str(HERE / task / "main.py")]
    if lang == "lua": return [lua, str(HERE / task / "main.lua")]
    return [f"{bin_folder}/{task}.{lang}.exe"]

def run(task, lang):
    start = time.perf_counter()
    p = subprocess.Popen(command(task, lang), stdout=subprocess.PIPE)
    text = p.stdout.read()
    p.wait()
    wall = time.perf_counter() - start
    m = Counters(); m.cb = ctypes.sizeof(m)
    k32.K32GetProcessMemoryInfo(int(p._handle), ctypes.byref(m), m.cb)
    t = [wintypes.FILETIME() for _ in range(4)]
    k32.GetProcessTimes(int(p._handle), *map(ctypes.byref, t))
    cpu = sum(x.dwHighDateTime * 2**32 + x.dwLowDateTime for x in t[2:]) / 1e7
    ok = text.replace(b"\r", b"") == (HERE / task / "expected.txt").read_bytes().replace(b"\r", b"") and p.returncode == 0
    return wall, cpu, m.peak / 1048576, ok

results = {}
for r in range(rounds):
    for task in TASKS:
        for lang in LANGS:
            if lang in ("py", "lua") and r >= slow_rounds: continue
            results.setdefault(task, {}).setdefault(lang, []).append(run(task, lang))
json.dump(results, open(out, "w"))
bad = [(t, l) for t in results for l in results[t] if not all(x[3] for x in results[t][l])]
print("wrong output:", bad or "none")
