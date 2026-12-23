# Benchmarks

How Kurz compares with other languages in tokens and speed. Every program runs, and gives the same answers in each language.

| Path | Contents |
|---|---|
| `app/` | A web app with a database: [examples/expenses.kurz](../examples/expenses.kurz) and the same app in Python, twice |
| `store/` | A bigger web app: [examples/store](../examples/store) and the same store with FastAPI |
| `shop/` | One ordinary program in seven languages: `compare.py` measures size, time, memory and build time |
| `mistakes/` | Three common mistakes in the same languages |
| `new/` | 15 small tasks in Kurz and Python |
| `tasks/` | Kurz solutions to 20 of the tasks in `draft/tasks/`; 13 of those are also in JavaScript, TypeScript, Java, Go, Nim and C |
| `real/` | Everyday programs by the author of Kurz, in Kurz and Python; `check.py` tests them |
| `ai/` | Lets an AI that only has the short guide write programs: `test.py` counts its mistakes and tokens, `sizes.py` compares the programs. `unseen.py` has the tasks; `tasks.py` and `fresh.py` are older ones that helped to improve Kurz |
| `speed/` | The programs behind the speed table in the documentation: `compare.py` measures them |
| `draft/` | The first study, made before Kurz had a compiler, with the solutions in the other languages |

## Run them

```
pip install tiktoken fastapi sqlmodel uvicorn flask
python benchmark/check.py
python benchmark/app/compare.py
python benchmark/shop/compare.py
python benchmark/store/compare.py
python benchmark/speed/compare.py
python benchmark/ai/test.py haiku kurz llms.txt     (needs Claude Code, and uses your account)
python benchmark/ai/test.py haiku python
python benchmark/ai/sizes.py haiku                  (after both)
```

All results are from 23 December 2026, with Kurz as it was that day, except the times and memory of the one program in seven languages, which are older.

## Tokens in programs that an AI wrote

The fairest comparison we have: 30 tasks, written after the last change to Kurz and its guide and before any AI had tried them. Claude Haiku (three times), Sonnet and Opus (once each) solved them in both languages, so the author of Kurz wrote none of the programs. `ai/unseen.py` has the tasks and [examples/ai_unseen](../examples/ai_unseen) Sonnet's programs in Kurz. Each program gives the right answers; comments are not counted, and tokens are those of OpenAI's o200k_base.

| Tokens saved by Kurz | Haiku | Sonnet | Opus |
|---|---|---|---|
| Room bookings, web and SQLite | 73% | 76% | 78% |
| Blog, web and SQLite | 56% | 62% | 62% |
| Budget report from CSV and JSON | 58% | 41% | 58% |
| Library fines with dates | 50% | 45% | 30% |
| Polls, web | 34% | 38% | 49% |
| Merging contacts in JSON | 42% | 47% | 30% |
| Customers and orders in SQLite | 35% | 33% | 46% |
| Weekly hours and pay | 33% | 34% | 32% |
| Survey results | 18% | 40% | 37% |
| Invoice | 21% | 21% | 20% |
| Football table | -2% | 25% | 11% |
| Visitor sessions | 10% | 8% | -6% |
| **Average of the 12 everyday programs** | **36%** | **39%** | **37%** |
| **Average of the 18 small tasks** | **-2%** | **-2%** | **-9%** |

Kurz saves a lot where its built-in features do the work: web, databases, JSON, CSV and dates. In small tasks that are only logic, such as edit distance or a linked list, it saves nothing; programs that an AI writes from the guide alone are even slightly longer there. The web apps in Python use Flask; with FastAPI they would be shorter (see [the web app](#the-web-app)).

## What an AI spends in practice

The same runs, with everything that they cost. The AI gets the short guide (for Kurz) and one task, without tools, and may correct its program up to three times from the messages it gets. Averages per task, in tokens, here with comments:

| Model, language and tasks | Right the first time | Last program | All programs written | Output with thinking | Read |
|---|---|---|---|---|---|
| Claude Haiku, Kurz, small | 38 of 54 | 197 | 265 | 2223 | 1812 |
| Claude Haiku, Kurz, everyday | 29 of 36 | 320 | 407 | 4374 | 1876 |
| Claude Haiku, Python, small | 53 of 54 | 234 | 241 | 1145 | 95 |
| Claude Haiku, Python, everyday | 36 of 36 | 562 | 562 | 2168 | 156 |
| Claude Sonnet, Kurz, small | 16 of 18 | 195 | 213 | 908 | 1804 |
| Claude Sonnet, Kurz, everyday | 11 of 12 | 294 | 322 | 1340 | 1874 |
| Claude Sonnet, Python, small | 18 of 18 | 227 | 227 | 488 | 95 |
| Claude Sonnet, Python, everyday | 11 of 12 | 547 | 577 | 1248 | 156 |
| Claude Opus, Kurz, small | 17 of 18 | 205 | 212 | 822 | 1802 |
| Claude Opus, Kurz, everyday | 9 of 12 | 323 | 413 | 1306 | 1881 |
| Claude Opus, Python, small | 18 of 18 | 215 | 215 | 365 | 95 |
| Claude Opus, Python, everyday | 12 of 12 | 608 | 608 | 1147 | 156 |

In total Haiku got 67 of 90 Kurz programs right the first time and 89 of 90 in Python, Sonnet 27 and 29 of 30, and Opus 26 and 30 of 30. After corrections every program worked, in both languages. So the AI makes more mistakes in Kurz, which it only knows from the guide, and it thinks longer.

Some mistakes were only an extra word in the output, in both languages. Those that show something about Kurz:

- `{minutes:02}` fills up with a space instead of a zero, without a message. Sonnet and Opus tried it.
- `follows[a][b] += 1` stops when `a` is new; all three models expected it to work.
- `round(x, 2)`, `+` for two lists, `.where(it.trim())`, `.last()` and `name(...):` instead of `name(...) =` were errors, which the message explained.
- A function cannot change a variable of the main program, and the message did not say so.
- An empty map that was made with `{}` and then passed to a model could forget that its keys are text, so `name in voters` gave the wrong answer.

All of these were fixed after these runs, the message about variables included, so the numbers are from before that.

### When does Kurz pay off?

Not for writing one program. In everyday programs Sonnet and Opus wrote 92 and 159 tokens more in total with Kurz, because the thinking costs more than the shorter program saves; Haiku wrote 2,206 more. The 1,704 tokens of the guide come on top.

The saving is in code that is read again. An everyday program in Kurz is 221 to 273 tokens shorter, so the guide is earned back after reading about seven of them. These are counts of tokens, not prices: output usually costs several times more than input, which makes the thinking weigh more.

## Tokens in programs by the author

The author of Kurz wrote these small programs in every language, and Kurz was improved with them, so they flatter it: compare the first line with the small tasks above. They are the only ones that also exist in other languages than Python.

| Tasks | Compared with | Tokens saved |
|---|---|---|
| 15 tasks | Python | 18% |
| 20 tasks | Python | 16% |
| 13 of those 20 | JavaScript | 32% |
| | Nim | 33% |
| | TypeScript | 37% |
| | Java | 49% |
| | Go | 52% |
| | C | 59% |

## One program in seven languages

| Language | Tokens | Kurz saves | Time | Memory |
|---|---|---|---|---|
| Kurz | 526 |  | 0.28 s | 8 MB |
| C | 1048 | 50% | 0.21 s | 5 MB |
| Go | 703 | 25% | 0.26 s | 6 MB |
| Nim | 637 | 17% | 0.30 s | 5 MB |
| Java | 808 | 35% | 0.63 s | 119 MB |
| TypeScript | 702 | 25% | 0.75 s | 55 MB |
| Python | 571 | 8% | 9.13 s | 15 MB |

Python takes 14.03 s as written, and 9.13 s with its main code in a function. Kurz's program file is 16 KB; C's is 74 KB, Go's 2533 KB and Nim's 204 KB.

## A bigger web app

| | Kurz | Python | Kurz saves |
|---|---|---|---|
| Server | 875 | 1269 | 31% |
| With the web page | 1327 | 1721 | 23% |
| With the page and the short Kurz guide | 3017 | 1721 | -75% |

## The web app

| App | Tokens | Kurz saves | Requests per second | Memory |
|---|---|---|---|---|
| Kurz | 252 | | 1665 | 18 MB |
| Python, FastAPI and SQLModel | 439 | 43% | 423 | 83 MB |
| Python, Flask and sqlite3 | 555 | 55% | 121 | 54 MB |

One visitor asked 3000 times for the totals on one Windows computer; each number is the middle of three rounds. Flask ran on its built-in server, which is meant for development.

## Speed

Seconds, the fastest of seven runs (three for Python), with the most memory used:

| Program | Kurz | C | JavaScript | Python |
|---|---|---|---|---|
| primes | 0.43 s, 6 MB | 0.48 s, 4 MB | 0.55 s, 38 MB | 13.29 s, 11 MB |
| calls | 0.22 s, 6 MB | 0.17 s, 4 MB | 0.71 s, 38 MB | 10.72 s, 11 MB |
| matrix | 0.08 s, 12 MB | 0.05 s, 6 MB | 0.22 s, 41 MB | 3.15 s, 18 MB |
| sort | 0.18 s, 53 MB | 0.21 s, 12 MB | 0.57 s, 92 MB | 1.17 s, 62 MB |
| maps | 0.38 s, 26 MB | 0.50 s, 10 MB | 0.87 s, 60 MB | 2.23 s, 17 MB |
| objects | 0.08 s, 26 MB | 0.27 s, 6 MB | 0.17 s, 56 MB | 1.59 s, 17 MB |
| text | 0.16 s, 56 MB | 0.09 s, 9 MB | 0.54 s, 165 MB | 0.50 s, 61 MB |

On average, counting each program equally, Kurz takes about as long as C (6% less), less than half as long as JavaScript and a fifteenth of Python's time.

## Limits

- The same author wrote the language, all the tasks and the programs in the other languages, apart from those by an AI.
- Sonnet and Opus did each task once, so a few programs more or fewer can be luck.
- The tasks are small, and three of the 12 everyday programs are web apps, which save the most.
- Everything was measured on one Windows computer.
