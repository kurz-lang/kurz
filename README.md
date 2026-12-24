# Kurz

[![Tests](https://github.com/TheAbdullahSaleem/kurz/actions/workflows/test.yml/badge.svg)](https://github.com/TheAbdullahSaleem/kurz/actions/workflows/test.yml)
[![VS Code extension](https://img.shields.io/visual-studio-marketplace/v/Mewton1.kurz-lang?label=VS%20Code)](https://marketplace.visualstudio.com/items?itemName=Mewton1.kurz-lang)

Kurz is a small, readable programming language that uses few AI tokens and runs as fast native code.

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

**[Read the documentation](https://theabdullahsaleem.github.io/kurz/)**

## Why Kurz

- **Easy to read:** plain words, few symbols, and types that are worked out for you.
- **Few tokens:** in 8 [everyday programs](benchmark/README.md#tokens-in-programs-that-an-ai-wrote) that AI models wrote in both languages, Kurz was 34–45% shorter than Python on average. In small tasks it depends: 13–29% shorter in the latest test, but 2–9% longer in an earlier one. An AI also has to read the 1,900-token guide, mostly thinks longer and makes more mistakes than in Python, so one new program [costs more in total](benchmark/README.md#when-does-kurz-pay-off); the saving comes from code that is read again and again.
- **Fast:** programs become machine code through LLVM. On average our [speed tests](https://theabdullahsaleem.github.io/kurz/#results) run about as fast as C, from 3.3 times faster to 1.5 times slower, and 19 times as fast as Python. (Sorting is not counted, because Kurz has a special way to do it.)
- **Small in memory:** in the same tests, programs needed 4 to 42 MB: close to C in most, and less than Python in all of them. Memory is freed for you.
- **Finds mistakes early:** wrong types, missing inputs and unknown names are found before the program runs.
- **Everything included:** JSON, database tables, dates and times, web servers with forms, cookies, uploads and files, safe passwords, timed jobs, requests and tests need no extra packages.

Kurz is at an early stage, so names and rules can still change.

## Start

The easiest way: install the [Kurz Language extension](https://marketplace.visualstudio.com/items?itemName=Mewton1.kurz-lang) in VS Code (search for "Kurz" in the Extensions view). It comes with the whole language and gives run and build buttons.

> **The extension is out of date.** It comes with an older Kurz, without the newest parts such as the backend features, `match`, `it`, widths in `{}` and open parts like `s[2..]`. It gets the newest Kurz from GitHub once a day; run **Kurz: Get the Newest Version** from the command palette to get it right away, or set Kurz up without VS Code as described below.

Without VS Code:

The setup downloads LLVM, about 45 MB (60 MB on Linux), which is all that running programs and building program files needs (Kurz has its own linker for Windows, Linux and Macs with Apple chips). Only a build for another system, on an Intel Mac, or of a program with its own C files downloads Clang, about 100 MB, the first time. Nothing is installed outside the Kurz folder.

**Windows** (64-bit Intel or AMD):

```
git clone https://github.com/TheAbdullahSaleem/kurz.git
cd kurz
.\setup.cmd
.\kurz run examples\game.kurz
```

**Linux** (64-bit Intel, AMD or Arm) and **Mac** (Apple chips):

```
git clone https://github.com/TheAbdullahSaleem/kurz.git
cd kurz
./setup.sh
./kurz run examples/game.kurz
```

| Command | What it does |
|---|---|
| `kurz run game.kurz` | Runs the program right away |
| `kurz build game.kurz` | Creates a program file that runs without Kurz |
| `kurz test game.kurz` | Runs the tests in the file |
| `kurz install money` | Gets a [package](https://theabdullahsaleem.github.io/kurz/#packages), which a program uses with `use money` |

## Examples

| Program | What it shows |
|---|---|
| [game.kurz](examples/game.kurz) | A number guessing game |
| [primes.kurz](examples/primes.kurz) | Counting prime numbers, to see the speed |
| [expenses.kurz](examples/expenses.kurz) | A web app that keeps shared expenses in a database |
| [login.kurz](examples/login.kurz) | Accounts with passwords and cookies |
| [account_rules.kurz](examples/account_rules.kurz) | Rules in a model, and a function inside a function |
| [meeting_zones.kurz](examples/meeting_zones.kurz) | A meeting in the time zones of several cities |
| [everyday/](examples/everyday) | A to-do list, a sales report, a log summary, memberships and a link shortener |
| [ai/](examples/ai) | 20 small programs that an AI wrote from the short guide |
| [ai_fresh/](examples/ai_fresh) | 20 more, for other tasks |
| [ai_unseen/](examples/ai_unseen) | 30 more, for harder tasks |
| [ai_later/](examples/ai_later) | The 20 programs by an AI from the latest [test](benchmark/README.md#what-an-ai-spends-in-practice) |
| [store/](examples/store) | An online store with products, customers, orders and a web page |
| [linking.kurz](examples/linking.kurz) | A tour of many features at once; the tests build it to check Kurz's own linker |

## Use it with AI

AI models have not learned Kurz yet. Give them [llms.txt](llms.txt), the language in one short file of about 1,900 tokens; [llms-full.txt](llms-full.txt) has all of it. The documentation shows how to [connect AI tools](https://theabdullahsaleem.github.io/kurz/#ai) to it.

We [tested this](benchmark/README.md#what-an-ai-spends-in-practice) with 20 new tasks. From the short guide alone, Claude Haiku got 37 of 60 Kurz programs right the first time and 48 of 60 in Python; Sonnet and Opus got 18 of 20 in Kurz and all 20 in Python. After corrections Sonnet and Opus solved everything in both languages; Haiku failed three times in Kurz, always with one of the two web apps, and never in Python.

## What is in this folder

| Path | Contents |
|---|---|
| `kurz.exe`, `bin/` | The compiler, ready to use on Windows, and on Linux and Mac |
| `compiler/` | Its source: the compiler is written in Kurz, with support code in C |
| `lib/` | The standard library, written in Kurz: used without a `use` line |
| `package-list.txt` | The packages that `kurz install name` knows; add yours with a pull request |
| `examples/` | Programs to try |
| `tests/` | Tests: `kurz run tests/run.kurz` and `bash tests/web.sh` |
| `benchmark/` | Comparisons of [tokens and speed](benchmark/README.md) with other languages |
| `index.html` | The documentation website |
| `llms.txt`, `llms-full.txt`, `mcp.kurz` | The short and the whole guide for AI, and a program that lets AI tools search them |
| `vscode/`, `raycast/` | The VS Code extension, and a search of the documentation from Raycast |

To change the compiler, see [Changing the compiler](https://theabdullahsaleem.github.io/kurz/#changing).

## Licence

[MIT](LICENSE)
