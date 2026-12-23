"""How long the correct programs are that the AI wrote in benchmark/ai/test.py, in Kurz and in Python.

Usage: python benchmark/ai/sizes.py haiku sonnet opus [--set later]    (after test.py has run for them in both languages)

Comments and docstrings are left out. The saving is worked out for each task, from the average of its runs, and then
averaged over the tasks.
"""

import argparse
import ast
import importlib
import io
import re
import sys
import tokenize
from pathlib import Path

import tiktoken

sys.path.insert(0, str(Path(__file__).resolve().parent))

parser = argparse.ArgumentParser()
parser.add_argument("models", nargs="+")
parser.add_argument("--set", default="unseen", choices=["unseen", "later"])
options = parser.parse_args()
chosen = importlib.import_module(options.set)

FOLDER = Path(__file__).resolve().parent.parent.parent / "cache" / "ai"
encoding = tiktoken.get_encoding("o200k_base")


def without_comments(program, language):
    if language == "python":
        lines = program.splitlines(keepends=True)
        for node in ast.walk(ast.parse(program)):
            if isinstance(node, (ast.Module, ast.FunctionDef, ast.ClassDef)) and ast.get_docstring(node) and len(node.body) > 1:
                for at in range(node.body[0].lineno - 1, node.body[0].end_lineno):
                    lines[at] = "\n"
        program = "".join(lines)
        comments = [x.start for x in tokenize.generate_tokens(io.StringIO(program).readline) if x.type == tokenize.COMMENT]
    else:
        comments = []
        for row, line in enumerate(program.splitlines(), 1):
            hidden = re.sub(r'"(\\.|[^"\\])*"', lambda x: "_" * len(x[0]), line)
            if "#" in hidden:
                comments.append((row, hidden.index("#")))
    lines = program.splitlines()
    for row, column in comments:
        lines[row - 1] = lines[row - 1][:column]
    return "\n".join(x.rstrip() for x in lines if x.strip()) + "\n"


def size(model, language, task):
    """The average tokens of the programs that worked"""
    found = []
    for folder in FOLDER.glob(f"{model}-{'llms' if language == 'kurz' else language}-{options.set}-?"):
        last = sorted(folder.glob(f"{task}-?.txt"))[-1].read_text(encoding="utf-8")
        if "\n\n=== " not in last:
            found.append(len(encoding.encode(without_comments(last, language))))
    return sum(found) / len(found)


for model in options.models:
    for title, tasks in {"small": chosen.SMALL, "everyday": chosen.EVERYDAY, "all": chosen.TASKS}.items():
        pairs = [(x[0], size(model, "kurz", x[0]), size(model, "python", x[0])) for x in tasks]
        kurz, python = (sum(x[at] for x in pairs) / len(pairs) for at in (1, 2))
        saving = 100 * sum(1 - x[1] / x[2] for x in pairs) / len(pairs)
        print(f"{model}, {title}: Kurz {kurz:.0f}, Python {python:.0f}, {saving:.0f}% fewer on average per task")
        if title != "all":
            print("   " + ", ".join(f"{name} {a:.0f}/{b:.0f} {100 * (1 - a / b):.0f}%" for name, a, b in pairs))
