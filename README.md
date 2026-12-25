# Kurz

[![Tests](https://github.com/TheAbdullahSaleem/kurz/actions/workflows/test.yml/badge.svg)](https://github.com/TheAbdullahSaleem/kurz/actions/workflows/test.yml)
[![VS Code extension](https://img.shields.io/visual-studio-marketplace/v/Mewton1.kurz-lang?label=VS%20Code)](https://marketplace.visualstudio.com/items?itemName=Mewton1.kurz-lang)

Kurz is a small, readable programming language that is a little shorter than Python and runs as fast native code.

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
- **Few tokens:** in [ten programs](benchmark/README.md#ten-programs-in-eight-languages) in eight languages, Kurz took 40% fewer tokens than C, 22% fewer than Rust, 17% fewer than Go and 9% fewer than JavaScript, but 8% more than Python and 2% more than Nim. When [new AI agents](benchmark/README.md#kurz-and-python-with-the-guide) wrote programs with the short guide, the Kurz ones were 18%, 13%, 21% and 12% shorter than the Python ones in four tests, though the agents wrote more in total to get there.
- **Fast:** programs become machine code through LLVM. The same ten programs ran about as fast as in Rust, Go and Nim, 16 times as fast as in Python, and took 1.7 times as long as in C. In two tests with ten sealed tasks each ([first](benchmark/README.md#ten-sealed-tasks), [second](benchmark/README.md#ten-strange-tasks)), Kurz was 17 and 12 times as fast as Python and took 1.4 and 1.3 times as long as Rust.
- **Small in memory:** the middle one of the ten needed 14 MB, against 25 MB in Python and 66 MB in JavaScript. Memory is freed for you.
- **Finds mistakes early:** wrong types, missing inputs and unknown names are found before the program runs.
- **Everything included:** menus, tables and charts in the terminal, JSON, database tables, dates and times, web servers with forms, cookies, uploads and files, safe passwords, timed jobs, requests and tests need no extra packages.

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
| [tasks.kurz](examples/tasks.kurz) | A to-do list that fills the terminal |
| [primes.kurz](examples/primes.kurz) | Counting prime numbers, to see the speed |
| [expenses.kurz](examples/expenses.kurz) | A web app that keeps shared expenses in a database |
| [login.kurz](examples/login.kurz) | Accounts with passwords and cookies |
| [account_rules.kurz](examples/account_rules.kurz) | Rules in a model, and a function inside a function |
| [meeting_zones.kurz](examples/meeting_zones.kurz) | A meeting in the time zones of several cities |
| [everyday/](examples/everyday) | A to-do list, a sales report, a log summary, memberships and a link shortener |
| [ai/](examples/ai) | 20 small programs that an AI wrote from the short guide |
| [ai_fresh/](examples/ai_fresh) | 20 more, for other tasks |
| [ai_unseen/](examples/ai_unseen) | 30 more, for harder tasks |
| [ai_later/](examples/ai_later) | 20 programs by an AI, among them web apps and reports |
| [store/](examples/store) | An online store with products, customers, orders and a web page |
| [linking.kurz](examples/linking.kurz) | A tour of many features at once; the tests build it to check Kurz's own linker |

## Use it with AI

AI models have not learned Kurz yet. Give them [llms.txt](llms.txt), the language in one short file of about 1,500 tokens; [llms-web.txt](llms-web.txt) adds JSON, databases and the web, and [llms-full.txt](llms-full.txt) has all of it. The documentation shows how to [connect AI tools](https://theabdullahsaleem.github.io/kurz/#ai) to it.

We [tested](benchmark/README.md#ten-programs-in-eight-languages) how well it goes without the guide: an AI that only had the compiler and its messages got 5 of 10 Kurz programs right the first time, against 9 or 10 in the other languages, and all of them after corrections.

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
| `llms.txt`, `llms-web.txt`, `llms-full.txt`, `mcp.kurz` | The short guide for AI, its part about the web and data, the whole guide, and a program that lets AI tools search them |
| `vscode/`, `raycast/` | The VS Code extension, and a search of the documentation from Raycast |

To change the compiler, see [Changing the compiler](https://theabdullahsaleem.github.io/kurz/#changing).

## Licence

[MIT](LICENSE)
