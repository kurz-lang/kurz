"""Tokens (two OpenAI tokenizers), lines and letters of every program. Needs tiktoken."""
import tiktoken
from pathlib import Path
from measure_names import TASKS, LANGS
encs = [tiktoken.get_encoding("o200k_base"), tiktoken.get_encoding("cl100k_base")]
total = {l: [0, 0, 0, 0] for l in LANGS}
print("task".ljust(15) + "".join(l.rjust(7) for l in LANGS))
for t in TASKS:
    row = t.ljust(15)
    for l in LANGS:
        s = (Path(__file__).parent / t / f"main.{l}").read_text(encoding="utf8")
        v = [len(encs[0].encode(s)), len(encs[1].encode(s)), sum(1 for x in s.splitlines() if x.strip()), len(s)]
        total[l] = [a + b for a, b in zip(total[l], v)]
        row += str(v[0]).rjust(7)
    print(row)
for i, n in enumerate(["o200k", "cl100k", "lines", "letters"]):
    print(n.ljust(15) + "".join(str(total[l][i]).rjust(7) for l in LANGS))
