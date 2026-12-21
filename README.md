# AIPL

[![Tests](https://github.com/TheAbdullahSaleem/AIPL/actions/workflows/test.yml/badge.svg)](https://github.com/TheAbdullahSaleem/AIPL/actions/workflows/test.yml)

AIPL is a small, readable programming language that uses few AI tokens and runs as fast native code.

```
model Item:
    name: text
    price: float
    count: int = 1
    total() = price * count

items := [Item("tea", 2.5, 4), Item("cake", 6)]
for item in items: print("{item.name}: {item.total():.2f}")
print("Sum: {items.sum(.total()):.2f}")
```

```
tea: 10.00
cake: 6.00
Sum: 16.00
```

**[Read the documentation](https://theabdullahsaleem.github.io/AIPL/)**

## Why AIPL

- **Easy to read:** plain words, few symbols, and types that are worked out for you.
- **Few tokens:** 14% fewer than Python on average in small tasks, and 29–42% fewer in web apps with a database, such as the [online store](examples/store/store.aipl). An AI that does not know AIPL also needs to read its 2,800-token guide first.
- **Fast:** programs become machine code through LLVM. On average our [speed tests](https://theabdullahsaleem.github.io/AIPL/#results) run as fast as C (3% slower), from 2.6 times faster to 2.3 times slower, and 14 times as fast as Python.
- **Finds mistakes early:** wrong types, missing values and unknown names are found before the program runs.
- **Everything included:** JSON, database tables, dates and times, web servers, requests and tests need no extra packages.

AIPL is at an early stage, so names and rules can still change.

## Start

The setup downloads LLVM, about 45 MB (60 MB on Linux), which is all that running programs and building program files needs (AIPL has its own linker for Windows, Linux and Macs with Apple chips). Only a build for another system, on an Intel Mac, or of a program with its own C files downloads Clang, about 100 MB, the first time. Nothing is installed outside the AIPL folder.

**Windows** (64-bit Intel or AMD):

```
git clone https://github.com/TheAbdullahSaleem/AIPL.git
cd AIPL
.\setup.cmd
.\aipl run examples\game.aipl
```

**Linux** (64-bit Intel, AMD or Arm) and **Mac** (Apple chips):

```
git clone https://github.com/TheAbdullahSaleem/AIPL.git
cd AIPL
./setup.sh
./aipl run examples/game.aipl
```

| Command | What it does |
|---|---|
| `aipl run game.aipl` | Runs the program right away |
| `aipl build game.aipl` | Creates a program file that runs without AIPL |
| `aipl test game.aipl` | Runs the tests in the file |
| `aipl install money` | Gets a [package](https://theabdullahsaleem.github.io/AIPL/#packages), which a program uses with `use money` |

## Examples

| Program | What it shows |
|---|---|
| [game.aipl](examples/game.aipl) | A number guessing game |
| [primes.aipl](examples/primes.aipl) | Counting prime numbers, to see the speed |
| [expenses.aipl](examples/expenses.aipl) | A web app that keeps shared expenses in a database |
| [store/](examples/store) | An online store with products, customers, orders and a web page |
| [linking.aipl](examples/linking.aipl) | A tour of many features at once; the tests build it to check AIPL's own linker |

## Use it with AI

AI models have not learned AIPL yet. Give them [llms.txt](llms.txt), which holds the whole language in one short file. The documentation shows how to [connect AI tools](https://theabdullahsaleem.github.io/AIPL/#ai) to it.

## What is in this folder

| Path | Contents |
|---|---|
| `aipl.exe`, `bin/` | The compiler, ready to use on Windows, and on Linux and Mac |
| `compiler/` | Its source: the compiler is written in AIPL, with support code in C |
| `lib/` | The standard library, written in AIPL: used without a `use` line |
| `package-list.txt` | The packages that `aipl install name` knows; add yours with a pull request |
| `examples/` | Programs to try |
| `tests/` | Tests: `aipl run tests/run.aipl` and `bash tests/web.sh` |
| `benchmark/` | Comparisons of [tokens and speed](benchmark/README.md) with other languages |
| `index.html` | The documentation website |
| `llms.txt`, `mcp.aipl` | The guide for AI, and a program that lets AI tools search it |
| `vscode/`, `raycast/` | The VS Code extension, and a search of the documentation from Raycast |

To change the compiler, see [Changing the compiler](https://theabdullahsaleem.github.io/AIPL/#changing).

## Licence

[MIT](LICENSE)
