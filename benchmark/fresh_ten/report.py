import json, sys, math
from measure_names import TASKS, LANGS
runs = {}
for f in sys.argv[1:]:
    for t, d in json.load(open(f)).items():
        for l, v in d.items(): runs.setdefault(t, {}).setdefault(l, []).extend(v)
for name, pick, scale in [("best wall ms", lambda v: min(x[0] for x in v), 1000), ("best cpu ms", lambda v: min(x[1] for x in v), 1000), ("peak MB", lambda v: max(x[2] for x in v), 1)]:
    print("\n" + name.ljust(15) + "".join(l.rjust(8) for l in LANGS))
    for t in TASKS: print(t.ljust(15) + "".join(f"{pick(runs[t][l]) * scale:8.1f}" for l in LANGS))
    print("total".ljust(15) + "".join(f"{sum(pick(runs[t][l]) for t in TASKS) * scale:8.1f}" for l in LANGS))
    geo = {l: math.exp(sum(math.log(max(pick(runs[t][l]), 1e-3) / max(pick(runs[t]["c"]), 1e-3)) for t in TASKS) / 10) for l in LANGS}
    print("geomean vs C".ljust(15) + "".join(f"{geo[l]:8.2f}" for l in LANGS))
print("rounds:", {l: len(runs["heat"][l]) for l in LANGS}, "all right:", all(x[3] for t in runs for l in runs[t] for x in runs[t][l]))
