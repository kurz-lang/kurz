"""Lets an AI write programs in Kurz from the guide alone, and counts what that costs with the mistakes it makes.

Usage: python benchmark/ai/test.py MODEL LANGUAGE [GUIDE] [--runs 1] [--set unseen] [task ...]
    python benchmark/ai/test.py haiku kurz llms.txt
    python benchmark/ai/test.py haiku python

--set chooses the tasks: unseen (unseen.py), later (later.py), or fresh or tasks, the two older sets that helped to improve Kurz.

Needs the Claude Code command `claude` and uses your account. The AI has no tools: it gets the guide and the task, and
gives a program. If that does not compile or shows something else, it gets the output and may try again, three times.
Every program and message is kept in cache/ai/, and the numbers in cache/ai/NAME.json. Tokens are counted with o200k_base, as in the other benchmarks.
"""

import concurrent.futures
import http.client
import json
import os
import re
import shutil
import socket
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import tiktoken

sys.path.insert(0, str(Path(__file__).resolve().parent))
import fresh
import later
import tasks as earlier
import unseen

ROOT = Path(__file__).resolve().parent.parent.parent
KURZ = ROOT / ("kurz.exe" if os.name == "nt" else "kurz")
count = lambda text: len(tiktoken.get_encoding("o200k_base").encode(text, disallowed_special=()))
TRIES = 4


def ask(model, prompt):
    command = [shutil.which("claude"), "-p", "--model", model, "--tools", "", "--strict-mcp-config", "--setting-sources", "", "--disable-slash-commands",
               "--no-session-persistence", "--output-format", "json", "--system-prompt", "You write programs. Answer with one code block that holds the whole program, and nothing else."]
    for again in range(4):  # the service can be busy; that is not a mistake of the AI
        try:
            done = subprocess.run(command, input=prompt, capture_output=True, text=True, encoding="utf-8", cwd=tempfile.gettempdir(), timeout=900)
            answer = json.loads(done.stdout)
            if not answer.get("is_error"):
                break
            trouble = answer.get("result")
        except (subprocess.TimeoutExpired, ValueError) as problem:
            trouble = problem
        print("no answer from the service:", str(trouble)[:200], file=sys.stderr, flush=True)
        time.sleep(30)
    else:
        raise RuntimeError(trouble)
    text = answer["result"]
    block = re.search(r"```\w*\r?\n(.*?)```", text, re.S)
    return (block.group(1) if block else text), answer["usage"]["output_tokens"]


class Port:
    """One web server at a time, also between two of these tests: whoever holds port 8001 may use 8000."""

    def __enter__(self):
        while True:
            self.held = socket.socket()
            try:
                self.held.bind(("127.0.0.1", 8001))
                return
            except OSError:
                self.held.close()
                time.sleep(0.2)

    def __exit__(self, *_):
        self.held.close()


def run_web(command, folder, steps):
    """What went wrong, or "" """
    with Port(), open(folder / "shown.txt", "w+") as shown:
        server = subprocess.Popen(command, cwd=folder, stdout=shown, stderr=subprocess.STDOUT)
        try:
            for _ in range(150):
                if server.poll() is not None:
                    shown.seek(0)
                    return "the server stopped:\n" + shown.read()[-1500:]
                try:
                    http.client.HTTPConnection("127.0.0.1", 8000, timeout=1).connect()
                    break
                except OSError:
                    time.sleep(0.1)
            cookie = ""
            for method, path, body, status, wanted in steps:
                connection = http.client.HTTPConnection("127.0.0.1", 8000, timeout=10)
                headers = {"Content-Type": "application/json"} if body else {}
                if cookie:
                    headers["Cookie"] = cookie
                try:
                    connection.request(method, path, body, headers)
                    answer = connection.getresponse()
                    text = answer.read().decode()
                except OSError as problem:
                    return f"{method} {path} got no answer: {problem}"
                if answer.getheader("Set-Cookie"):
                    cookie = answer.getheader("Set-Cookie").split(";")[0]
                good = answer.status in (status if isinstance(status, tuple) else (status,)) or status == 200 and answer.status == 201
                if good and wanted is not None:
                    try:
                        good = json.loads(text) == wanted
                    except ValueError:
                        good = False
                if not good:
                    return f"{method} {path} {body or ''} should give {status} {json.dumps(wanted) if wanted else ''}, but gave {answer.status} {text[:500]}"
            return ""
        finally:
            subprocess.run(["taskkill", "/F", "/T", "/PID", str(server.pid)], capture_output=True) if os.name == "nt" else server.kill()
            server.wait()


def check(program, language, files, solution):
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as name:
        folder = Path(name)
        for file, text in files.items():
            (folder / file).write_text(text, newline="\n")
        source = folder / ("main.kurz" if language == "kurz" else "main.py")
        source.write_text(program, encoding="utf-8", newline="\n")
        command = [str(KURZ), "run", source.name] if language == "kurz" else [sys.executable, source.name]
        if not isinstance(solution, str):
            return run_web(command, folder, solution)
        wanted = subprocess.run([sys.executable, "-c", solution], cwd=folder, capture_output=True, text=True, check=True).stdout
        try:
            done = subprocess.run(command, cwd=folder, capture_output=True, text=True, encoding="utf-8", timeout=30, stdin=subprocess.DEVNULL)
        except subprocess.TimeoutExpired:
            return "it did not end within 30 seconds"
        lines = lambda text: [x.rstrip() for x in text.rstrip().splitlines()]
        if done.returncode == 0 and lines(done.stdout) == lines(wanted):
            return ""
        return (done.stdout[-1000:] + done.stderr[-1500:]).strip() if done.returncode else f"it showed\n{done.stdout[-1000:]}\nbut should show\n{wanted}"


def solve(model, language, guide, label, task, run):
    name, wish, files, solution = task
    start = f"Write a {language.title()} program. {'Use only the standard library and Flask. ' if language == 'python' else ''}{wish}"
    prompt = (f"This is the guide to the programming language Kurz:\n\n{guide}\n\n" if guide else "") + start
    folder = ROOT / "cache" / "ai" / f"{label}-{run}"
    folder.mkdir(parents=True, exist_ok=True)
    read, written, billed, problems = count(prompt), 0, 0, []
    problem = "-"
    for attempt in range(1, TRIES + 1):
        program, tokens = ask(model, prompt)
        written += count(program)
        billed += tokens
        problem = check(program, language, files, solution)
        (folder / f"{name}-{attempt}.txt").write_text(program + ("\n\n=== " + problem if problem else ""), encoding="utf-8")
        if not problem:
            break
        problems.append(problem)
        more = f"\n\nThis program:\n\n```\n{program}```\n\ndoes not work:\n\n{problem}\n\nGive the whole corrected program."
        read += count(problem)
        prompt += more
    return name, attempt, not problem, count(program), written, read, billed, problems


def main():
    arguments = sys.argv[1:]
    runs = 1
    if "--runs" in arguments:
        at = arguments.index("--runs")
        runs = int(arguments[at + 1])
        del arguments[at : at + 2]
    chosen = "unseen"
    if "--set" in arguments:
        at = arguments.index("--set")
        chosen = arguments[at + 1]
        del arguments[at : at + 2]
    known = {"unseen": unseen, "later": later, "fresh": fresh, "tasks": earlier}[chosen].TASKS
    model, language = arguments[:2]
    rest = arguments[2:]
    guide_file = Path(rest.pop(0)) if language == "kurz" else None
    guide = guide_file.read_text(encoding="utf-8") if guide_file else ""
    label = f"{model}-{guide_file.stem if guide_file else language}-{chosen}"
    tasks = [x for x in known if not rest or x[0] in rest]
    with concurrent.futures.ThreadPoolExecutor(6) as pool:
        jobs = [pool.submit(solve, model, language, guide, label, task, run) for run in range(runs) for task in tasks]
        results = [job.result() for job in jobs]
    for name, attempt, good, size, written, read, billed, problems in results:
        print(f"{name:12} {'ok    ' if good else 'FAILED'} tries {attempt}  program {size:4}  written {written:4}")
        for problem in problems:
            print("      " + problem.replace("\n", "\n      ")[:300])
    groups = {"all": results}
    if chosen in ["unseen", "later"]:
        everyday = {x[0] for x in (unseen if chosen == "unseen" else later).EVERYDAY}
        groups = {"small": [x for x in results if x[0] not in everyday], "everyday": [x for x in results if x[0] in everyday], **groups}
    for group, part in groups.items():
        if part:
            average = lambda at: sum(x[at] for x in part) / len(part)
            print(f"{label}, {group}: {sum(x[1] == 1 and x[2] for x in part)} of {len(part)} right the first time, {sum(x[2] for x in part)} in the end; "
                  f"program {average(3):.0f}, written {average(4):.0f}, read {average(5):.0f}, output with thinking {average(6):.0f} tokens per task")
    if not rest:
        (ROOT / "cache" / "ai" / f"{label}.json").write_text(json.dumps(results, indent=1), encoding="utf-8")


if __name__ == "__main__":
    main()
