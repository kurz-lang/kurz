"""Compare the size of each solution in tokens.

Usage: python benchmark/draft/count.py

With `pip install tiktoken "tokenizers<1"` it counts real tokens using several models' tokenizers
(their vocabularies are downloaded on first use). Without them it falls back to a rough
estimate, which is only good for spotting trends.
"""

import re
from pathlib import Path

TASKS = Path(__file__).parent / "tasks"
OTHERS = {"py": "Python", "ts": "TypeScript", "go": "Go", "nim": "Nim", "c": "C"}
GROUPS = {"Web": (1, 3), "Data": (4, 7), "Scripts": (8, 11), "Algorithms": (12, 17), "Games, devices": (18, 20)}
SETS = {"Tasks 1-20 (used to design v1)": (1, 20), "Tasks 21-30 (new)": (21, 30)}


def estimate(text):
    """Words (camelCase split), 3-digit groups, pairs of symbols, and line breaks with indentation."""
    pattern = r" ?[A-Z]?[a-z]+| ?[A-Z]+|\d{1,3}|\n\s*| ?[^\sA-Za-z\d]{1,2}|\s+"
    return len(re.findall(pattern, text))


def load_counters():
    counters = {}
    try:
        import tiktoken
        for name in ("o200k_base", "cl100k_base"):
            encoding = tiktoken.get_encoding(name)
            counters[f"OpenAI {name}"] = lambda text, e=encoding: len(e.encode(text))
    except ImportError:
        pass
    try:
        from tokenizers import Tokenizer
        for name in ("Qwen/Qwen2.5-Coder-7B", "deepseek-ai/DeepSeek-V3"):
            tokenizer = Tokenizer.from_pretrained(name)
            counters[name] = lambda text, t=tokenizer: len(t.encode(text, add_special_tokens=False).ids)
    except ImportError:
        pass
    return counters or {"ROUGH ESTIMATE, not a real tokenizer": estimate}


def saving(ours, theirs):
    return f"{100 * (1 - ours / theirs):.0f}%" if theirs else "-"


def main():
    tasks = sorted(TASKS.iterdir())
    for name, count in load_counters().items():
        sizes = {
            task.name: {p.suffix[1:]: count(p.read_text(encoding="utf-8")) for p in task.glob("main.*")}
            for task in tasks
        }
        present = [x for x in OTHERS if any(x in s for s in sizes.values())]
        print(f"\n## {name}\n")
        print("| Task | AIPL | " + " | ".join(OTHERS[x] for x in present) + " |")
        print("|---" * (len(present) + 2) + "|")
        for task, s in sizes.items():
            print(f"| {task} | {s['aipl']} | " + " | ".join(str(s.get(x, "-")) for x in present) + " |")

        print("\nTokens saved by AIPL, on the tasks both languages have:\n")
        print("| Group | " + " | ".join(OTHERS[x] for x in present) + " |")
        print("|---" * (len(present) + 1) + "|")
        totals = {f"**{name}: total**": span for name, span in SETS.items()}
        for group, (first, last) in {**GROUPS, **totals}.items():
            cells = []
            for x in present:
                shared = [s for t, s in sizes.items() if x in s and first <= int(t[:2]) <= last]
                cells.append(saving(sum(s["aipl"] for s in shared), sum(s[x] for s in shared)))
            print(f"| {group} | " + " | ".join(cells) + " |")
        for group, (first, last) in SETS.items():
            averages = []
            for x in present:
                ratios = [s["aipl"] / s[x] for t, s in sizes.items() if x in s and first <= int(t[:2]) <= last]
                averages.append(saving(sum(ratios), len(ratios)))
            print(f"| **{group}: average per task** | " + " | ".join(averages) + " |")


if __name__ == "__main__":
    main()
