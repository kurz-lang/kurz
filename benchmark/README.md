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
| `ai/` | Lets an AI that only has the short guide write programs: `test.py` counts its mistakes and tokens, `sizes.py` compares the programs. `later.py` has the tasks of the results below; `unseen.py`, `tasks.py` and `fresh.py` are older ones that helped to improve Kurz |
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
python benchmark/ai/test.py haiku kurz llms.txt --set later   (needs Claude Code, and uses your account)
python benchmark/ai/test.py haiku python --set later
python benchmark/ai/sizes.py haiku --set later        (after both)
```

All results are from 23 December 2026, with Kurz as it was that day.

## Tokens in programs that an AI wrote

The fairest comparison we have: 20 tasks, written before any AI had tried them and before the last improvements to Kurz and its guide, which came from mistakes in other tasks. Claude Haiku (three times), Sonnet and Opus (once each) solved them in both languages, so the author of Kurz wrote none of the programs. `ai/later.py` has the tasks and [examples/ai_later](../examples/ai_later) Sonnet's programs in Kurz. Only programs that give the right answers are counted, without comments, and tokens are those of OpenAI's o200k_base.

| Tokens saved by Kurz | Haiku | Sonnet | Opus |
|---|---|---|---|
| Library loans, web | 60% | 60% | 66% |
| Shopping list from recipes in JSON | 35% | 49% | 54% |
| Stock with SQLite | 37% | 36% | 52% |
| Memberships with dates | 28% | 43% | 44% |
| Tickets report from JSON | 25% | 45% | 42% |
| Bus timetable from CSV | 41% | 43% | 26% |
| Chat rooms, web | 28% | 30% | 37% |
| Meter readings from a log | 18% | 21% | 39% |
| **Average of the 8 everyday programs** | **34%** | **41%** | **45%** |
| **Average of the 12 small tasks** | **13%** | **29%** | **15%** |

Kurz saves most where its built-in features do the work: web, databases, JSON, CSV and dates. In small tasks it depends on the task: here it saves 13 to 29% on average, but in 30 other tasks that AI models tried before, small tasks that were only logic, such as edit distance or a linked list, came out 2 to 9% longer in Kurz. The web apps in Python use Flask; with FastAPI they would be shorter (see [the web app](#the-web-app)).

## What an AI spends in practice

The same runs, with everything that they cost. The AI gets the short guide (for Kurz) and one task, without tools, and may correct its program up to three times from the messages it gets. Averages per task, in tokens, here with comments:

| Model, language and tasks | Right the first time | Last program | All programs written | Output with thinking | Read |
|---|---|---|---|---|---|
| Claude Haiku, Kurz, small | 27 of 36 | 135 | 187 | 1507 | 1832 |
| Claude Haiku, Kurz, everyday | 10 of 24 | 258 | 570 | 4392 | 1945 |
| Claude Haiku, Python, small | 29 of 36 | 170 | 213 | 927 | 96 |
| Claude Haiku, Python, everyday | 19 of 24 | 454 | 537 | 2522 | 180 |
| Claude Sonnet, Kurz, small | 12 of 12 | 121 | 121 | 563 | 1813 |
| Claude Sonnet, Kurz, everyday | 6 of 8 | 247 | 447 | 1581 | 1898 |
| Claude Sonnet, Python, small | 12 of 12 | 201 | 201 | 413 | 83 |
| Claude Sonnet, Python, everyday | 8 of 8 | 452 | 452 | 1039 | 156 |
| Claude Opus, Kurz, small | 12 of 12 | 129 | 129 | 435 | 1813 |
| Claude Opus, Kurz, everyday | 6 of 8 | 262 | 333 | 1115 | 1906 |
| Claude Opus, Python, small | 12 of 12 | 178 | 178 | 323 | 83 |
| Claude Opus, Python, everyday | 8 of 8 | 569 | 569 | 1144 | 156 |

In total Haiku got 37 of 60 Kurz programs right the first time and 48 of 60 in Python; Sonnet and Opus got 18 of 20 in Kurz and all 20 in Python. After corrections Sonnet and Opus solved everything in both languages; Haiku failed three times in Kurz, always with one of the two web apps, and never in Python. So the AI makes more mistakes in Kurz, which it only knows from the guide, and mostly it thinks longer.

Many mistakes were only an extra word in the output, such as `total 24` instead of `24`, in both languages. Those that show something about Kurz:

- `request.room` for a route with `:room`; it is `request.values.room`. Haiku and Sonnet tried it.
- `request.id` is always a whole number. For an address such as `/members/ana` it is 0, without a message, so the program finds nothing. All three of Haiku's failures come from this, and it cost Sonnet two tries.
- A function that gives a value in some cases but not in others is an error; Haiku and Opus wrote one that changes the stock or refuses.
- `[true] * 100`, `{"gold": 240}` with a colon, `items.sort()` alone on a line and `1.. by -1` are errors, which the message explains or points to.

None of these are fixed yet.

### When does Kurz pay off?

Not for writing one program. In everyday programs the output with thinking was 1,870 tokens more with Kurz for Haiku and 542 more for Sonnet; for Opus it was about the same, 29 less. The 1,728 tokens of the guide come on top.

The saving is in code that is read again. An everyday program in Kurz is 171 to 273 tokens shorter, so the guide is earned back after reading 7 to 11 of them. These are counts of tokens, not prices: output usually costs several times more than input, which makes the thinking weigh more.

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
| Kurz | 526 |  | 0.35 s | 8 MB |
| C | 1048 | 50% | 0.28 s | 4 MB |
| Go | 703 | 25% | 0.37 s | 6 MB |
| Nim | 637 | 17% | 0.40 s | 4 MB |
| Java | 808 | 35% | 0.79 s | 118 MB |
| TypeScript | 702 | 25% | 0.84 s | 54 MB |
| Python | 571 | 8% | 13.02 s | 15 MB |

Python takes 18.47 s as written, and 13.02 s with its main code in a function. Kurz's program file is 16 KB; C's is 74 KB, Go's 2527 KB and Nim's 204 KB.

## A bigger web app

| | Kurz | Python | Kurz saves |
|---|---|---|---|
| Server | 875 | 1269 | 31% |
| With the web page | 1327 | 1721 | 23% |
| With the page and the short Kurz guide | 3055 | 1721 | -78% |

## The web app

| App | Tokens | Kurz saves | Requests per second | Memory |
|---|---|---|---|---|
| Kurz | 252 | | 1848 | 18 MB |
| Python, FastAPI and SQLModel | 439 | 43% | 429 | 83 MB |
| Python, Flask and sqlite3 | 555 | 55% | 130 | 55 MB |

One visitor asked 3000 times for the totals on one Windows computer; each number is the middle of three rounds. Flask ran on its built-in server, which is meant for development.

## Speed

Seconds, the fastest of seven runs (three for Python), with the most memory used:

| Program | Kurz | C | JavaScript | Python |
|---|---|---|---|---|
| primes | 0.45 s, 4 MB | 0.51 s, 4 MB | 0.61 s, 38 MB | 15.33 s, 11 MB |
| calls | 0.23 s, 4 MB | 0.19 s, 4 MB | 0.82 s, 38 MB | 11.93 s, 11 MB |
| matrix | 0.09 s, 7 MB | 0.06 s, 6 MB | 0.25 s, 41 MB | 3.81 s, 18 MB |
| sort | 0.03 s, 15 MB | 0.23 s, 12 MB | 0.66 s, 92 MB | 1.27 s, 62 MB |
| maps | 0.39 s, 10 MB | 0.60 s, 10 MB | 1.10 s, 60 MB | 2.56 s, 17 MB |
| objects | 0.09 s, 14 MB | 0.30 s, 6 MB | 0.21 s, 56 MB | 1.90 s, 17 MB |
| text | 0.16 s, 42 MB | 0.11 s, 9 MB | 0.60 s, 165 MB | 0.66 s, 61 MB |

Measured on 24 December 2026 with the newest Kurz; everything else on this page is from the version before it. On average, counting each program except `sort` equally, Kurz takes 12% less time than C, 2.6 times less than JavaScript and 19 times less than Python. `sort` is left out because it is not an equal comparison: Kurz has a special way to sort whole numbers, while C uses its general `qsort`.

## Limits

- The same author wrote the language, all the tasks and the programs in the other languages, apart from those by an AI.
- Sonnet and Opus did each task once, so a few programs more or fewer can be luck.
- The tasks are small, and two of the 8 everyday programs are web apps.
- Everything was measured on one Windows computer.
