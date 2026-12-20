"""Compiles small AIPL programs and checks what they print. Run: python -m unittest discover tests"""

import html
import re
import subprocess
import sys
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).parent.parent
sys.path.insert(0, str(ROOT))
import aipl  # noqa: E402

# name: (program, input, expected output)
PROGRAMS = {
    "arithmetic": ("print(2 + 3 * 4, 10 / 4, 10 / 5, 7 // 2, -7 // 2, -7 % 3, 7 % -3, -(2 + 3))", "",
                   "14 2.5 2.0 3 -4 2 -2 -5"),
    "text": ('name = "Zoë"\nprint("Hi {name}, {1 + 1} \\{ok\\} \\"{"in{name}"}\\"", true)', "",
             'Hi Zoë, 2 {ok} "inZoë" true'),
    "formats": ('x = 2.5\nprint("{x:.2f} {x:+.1f} {3:.1f}")\nt = "{x:.3f}!"\nprint(t)', "", "2.50 +2.5 3.0\n2.500!"),
    "decimals": ("print(0.1 + 0.2, 1.0, 1000000.0 * 1000000)", "", "0.30000000000000004 1.0 1000000000000.0"),
    "widening": ("total = 0\nfor i in 1..3: total += i / 2\nprint(total)", "", "3.0"),
    "widened input": ("half(n) =\n    n = n / 2\n    n\nprint(half(5))", "", "2.5"),
    "if value": ('for n in 1..3: print(if n == 2: "two" else: "other")', "", "other\ntwo\nother"),
    "else if": ('size(n) =\n    if n < 10: "small"\n    else if n < 100: "medium"\n    else: "large"\n'
                "print(size(5), size(50), size(500))", "", "small medium large"),
    "recursion": ("factorial(n) = if n <= 1: 1 else: n * factorial(n - 1)\nprint(factorial(20))", "",
                  "2432902008176640000"),
    "mutual recursion": ("even(n) = if n == 0: true else: odd(n - 1)\nodd(n) = if n == 0: false else: even(n - 1)\n"
                         "print(even(10), even(7))", "", "true false"),
    "no result": ("countdown(n) =\n    if n > 0:\n        print(n)\n        countdown(n - 1)\ncountdown(3)", "", "3\n2\n1"),
    "bare return": ('f(n) =\n    if n > 1: return\n    print("small")\nf(1)\nf(2)', "", "small"),
    "several types": ("twice(x) = x * 2\nprint(twice(4), twice(1.5))", "", "8 3.0"),
    "typed input": ("half(x: Decimal) = x / 2\nprint(half(3))", "", "1.5"),
    "reads main variables": ("rate = 3\ntimes(x) = x * rate\nprint(times(5))\nrate = 4\nprint(times(5))", "", "15\n20"),
    "local names": ("x = 1\nf() =\n    x = 5\n    x\nprint(f(), x)", "", "5 1"),
    "ranges": ("for i in 3..1: print(i)\nfor i in 1..<3: print(i)\nprint(5 in 1..5, 5 in 1..<5, 2.5 in 1..3)", "",
               "1\n2\ntrue false true"),
    "largest number": ("for i in 9223372036854775806..9223372036854775807: print(i)", "",
                       "9223372036854775806\n9223372036854775807"),
    "left to right": ('say(n) =\n    print("say", n)\n    n\nadd(a, b) = a - b\nprint(add(say(1), say(2)), say(5) > say(4))',
                      "", "say 1\nsay 2\n-1 say 5\nsay 4\ntrue"),
    "skips the rest": ('loud() =\n    print("ran")\n    true\nif false and loud(): print("no")\n'
                       'if true or loud(): print("yes")', "", "yes"),
    "input": ('name = ask("Name? ")\nage = ask_number("Age? ")\nprint("{name} {age + 1}")', "Ana\nx\n 1.5\n 30 \n",
              "Name? Age? Please enter a whole number\nAge? Please enter a whole number\nAge? Ana 31"),
    "text order": ('print("a" < "b", "a" == "a", "b" != "b")', "", "true true false"),
    "comments": ("# first\nx = 1  # note\n\n    # odd indent\nif x == 1:\n\n    print(x)\n# end", "", "1"),
    "C names": ("int = 1\nmain = 2\nstatic = int + main\nprint(static)", "", "3"),
    "never reached": ('f(n) =\n    x = if n > 0: n else: fail("small")\n    y = 1.5 + (if x > 1: x else: 0)\n    y\n'
                      'g() =\n    z = fail("never")\n    print(z, z + 1)\nprint(f(2))\nif f(1) < 0: g()', "", "3.5"),
    "deep calls": ("deep(n) = if n == 0: 0 else: 1 + deep(n - 1)\nprint(deep(1000000))", "", "1000000"),
    "random": ("ok = true\nfor i in 1..1000:\n    if not (random(1, 6) in 1..6): ok = false\nprint(ok, random(4, 4))",
               "", "true 4"),
}

# name: (program, part of the message, line)
STOPS = {
    "overflow": ("x = 9223372036854775807\nprint(x + 1)", "too large", 2),
    "divide by zero": ("x = 0\nprint(1 / x)", "divide by zero", 2),
    "remainder by zero": ("x = 0\nprint(1 % x)", "divide by zero", 2),
    "fail": ('f(x) = if x > 0: x else: fail("bad {x}")\nprint(f(1))\nprint(f(-2))', "bad -2", 1),
    "check": ('age = -1\ncheck(age >= 0, "age is below zero")', "age is below zero", 2),
    "no input": ('ask("? ")', "input ended", 1),
}

# name: (program, part of the message, line)
MISTAKES = {
    "unknown name": ("print(1)\nprint(nmae)", 'nothing is called "nmae"', 2),
    "unknown function": ("foo(1)", 'no function called "foo"', 1),
    "type change": ('x = 1\nx = "a"', "already holds a whole number", 2),
    "text plus": ('print("a" + 1)', "join text", 1),
    "test type": ("if 1: print(1)", "needs true or false", 1),
    "maybe unset": ("if random(1, 2) == 1: x = 1\nprint(x)", "may not have a value", 2),
    "unset in loop": ("while false: x = 1\nprint(x)", "may not have a value", 2),
    "mixed results": ("f(x) =\n    if x > 0: 1\nprint(f(1))", "in some cases", 1),
    "different results": ('f(x) = if x > 0: 1 else: "a"\nprint(f(1))', "in one case", 1),
    "never ends": ("f(x) = f(x)\nprint(f(1))", "cannot work out", 1),
    "input count": ("f(a, b) = a\nprint(f(1))", "needs 2 inputs", 2),
    "input type": ('f(a: Integer) = a\nprint(f("x"))', "must be a whole number", 2),
    "no value": ("x = print(1)", "gives no value", 1),
    "unused value": ("1 + 2", "not used", 1),
    "chained": ("print(1 < 2 < 3)", "x in 1..10", 1),
    "missing colon": ("if true print(1)", 'expected ":"', 1),
    "open text": ('print("abc)', "no closing", 1),
    "bad indent": ("if true:\n        print(1)\n    print(2)", "line up", 3),
    "missing block": ("if true:\nprint(1)", "indented block", 2),
    "not yet": ("model User:\n    name: Text", "not supported yet", 1),
    "huge number": ("x = 99999999999999999999", "too large", 1),
}


def run_program(source, text="", build=False):
    """Run from memory or as a built program, and return the exit code, output and errors."""
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as temp:
        path = Path(temp) / "example.aipl"
        path.write_text(source, encoding="utf-8")
        if build:
            command = [str(path.with_suffix(".exe"))]
            aipl.build(aipl.to_llvm(source)[0], command[0])
        else:
            command = [sys.executable, str(ROOT / "aipl.py"), "run", str(path)]
        result = subprocess.run(command, input=text.encode(), capture_output=True, timeout=60)
    return result.returncode, *(out.decode().replace("\r\n", "\n") for out in (result.stdout, result.stderr))


def run_all(jobs, build=False):
    """Run several (program, input) pairs, a few at a time."""
    with ThreadPoolExecutor(4) as pool:
        return list(pool.map(lambda job: run_program(*job, build), jobs))


class Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        aipl.support_code()  # prepare this once, before several programs need it

    def test_programs(self):
        self.check_programs(build=False)

    def test_built_programs(self):
        self.check_programs(build=True)

    def check_programs(self, build):
        results = run_all([case[:2] for case in PROGRAMS.values()], build)
        for (name, case), result in zip(PROGRAMS.items(), results):
            with self.subTest(name):
                self.assertEqual(result, (0, case[2] + "\n", ""))

    def test_stops(self):
        self.check_stops(build=False)

    def test_built_stops(self):
        self.check_stops(build=True)

    def check_stops(self, build):
        results = run_all([(case[0], "") for case in STOPS.values()], build)
        for (name, (_, message, line)), (code, _, error) in zip(STOPS.items(), results):
            with self.subTest(name):
                self.assertEqual(code, 1)
                self.assertIn(f"error on line {line}: ", error)
                self.assertIn(message, error)

    def test_mistakes(self):
        for name, (source, message, line) in MISTAKES.items():
            with self.subTest(name):
                with self.assertRaises(aipl.AiplError) as caught:
                    aipl.to_llvm(source)
                self.assertIn(message, str(caught.exception))
                self.assertEqual(caught.exception.line, line)

    def test_documentation(self):
        """Every example in index.html does what the page says."""
        page = (ROOT / "index.html").read_text(encoding="utf-8")
        pattern = r'<pre class="(run|bad)">(.*?)</pre>\s*<pre class="(?:out|msg)">(.*?)</pre>'
        examples = [(kind, html.unescape(source), html.unescape(shown))
                    for kind, source, shown in re.findall(pattern, page, re.DOTALL)]
        self.assertEqual(len(examples), len(re.findall(r'<pre class="(?:run|bad)">', page)))

        results = run_all([(source, "") for _, source, _ in examples])
        for (kind, source, shown), actual in zip(examples, results):
            with self.subTest(source):
                code, output, error = actual
                self.assertEqual((code, output, error), (0, shown + "\n", "") if kind == "run" else (1, "", shown + "\n"))
        for source in re.findall(r'<pre class="code">(.*?)</pre>', page, re.DOTALL):
            aipl.to_llvm(html.unescape(source))

    def test_game(self):
        """Play the guessing game to the end by halving the range each time."""
        command = [sys.executable, str(ROOT / "aipl.py"), "run", str(ROOT / "examples/game.aipl")]
        with subprocess.Popen(command, stdin=subprocess.PIPE, stdout=subprocess.PIPE) as game:
            def read():
                seen = b""
                while not seen.endswith(b"Guess 1-100: "):
                    if not (byte := game.stdout.read(1)):
                        break
                    seen += byte
                return seen.decode()

            read()
            low, high, tries = 1, 100, 0
            while True:
                self.assertLessEqual(low, high)
                guess, tries = (low + high) // 2, tries + 1
                game.stdin.write(f"{guess}\n".encode())
                game.stdin.flush()
                answer = read()
                if "Correct" in answer:
                    break
                low, high = (guess + 1, high) if "low" in answer else (low, guess - 1)
            self.assertIn(f"Correct! Tries: {tries}", answer)


if __name__ == "__main__":
    unittest.main()
