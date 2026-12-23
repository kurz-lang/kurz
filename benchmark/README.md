# Benchmarks

How Kurz compares with other languages in tokens and speed. Every program runs, and gives the same answers in each language.

| Path | Contents |
|---|---|
| `app/` | A web app with a database: [examples/expenses.kurz](../examples/expenses.kurz) and the same app in Python, twice |
| `store/` | A bigger web app: [examples/store](../examples/store) and the same store with FastAPI |
| `shop/` | One ordinary program in seven languages: `compare.py` measures size, time, memory and build time |
| `mistakes/` | Three common mistakes in the same languages |
| `new/` | 15 tasks written after the language was settled, in Kurz and Python. h8, h11 and h13 showed that `.title()`, `.wrap()` and `%=` were missing; they were added and the tasks use them. Before h11 and h13 did, the 15 averaged 2%. h10, h13 and h14 now also use widths in `{}`, `+=` on text and open slices such as `s[2..]`, and h1 and h4 `print(*items)` and `text.map` |
| `tasks/` | Kurz solutions to 20 of the tasks in `draft/tasks/`; 13 of those are also in Python, JavaScript, TypeScript, Java, Go, Nim and C. Task 13 showed that records were missing; they were added and it uses one. 12, 15, 16, 20, 24, 26 and 29 were rewritten with later additions |
| `real/` | Everyday programs in Kurz and Python |
| `ai/` | 20 tasks for an AI that only has the short guide: `test.py` counts its mistakes and tokens |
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
```

## Tokens

The average saving per task, with OpenAI's o200k_base tokenizer:

| Tasks | Compared with | Tokens saved |
|---|---|---|
| 15 new tasks | Python | 18% |
| 20 tasks used while designing the language | Python | 16% |
| 13 of those tasks | JavaScript | 32% |
| | Nim | 33% |
| | TypeScript | 37% |
| | Java | 49% |
| | Go | 52% |
| | C | 59% |

## Everyday programs

`real/` has programs of the kind people ask an AI for, in Kurz and in Python as it is usually written. `check.py` runs each in a fresh folder and checks that both show the same; `real/links_check.py` sends the same requests to both link shorteners. The expense tracker and the shop below count too. Comment lines are not counted.

| Program | Kurz | Python | Kurz saves |
|---|---|---|---|
| links: link shortener, web and SQLite (Flask) | 216 | 457 | 53% |
| expenses: web and SQLite (Flask) | 253 | 555 | 54% |
| logs: web server log summary | 183 | 271 | 32% |
| sales: report from CSV | 171 | 225 | 24% |
| members: renewals with dates | 187 | 227 | 18% |
| todo: command line, JSON file | 176 | 215 | 18% |
| shop: simulation, all logic | 494 | 539 | 8% |
| Average | | | 29.7% |

With FastAPI instead of Flask, expenses saves 42%. Writing them showed that `read(path, other)` and dates in JSON were missing; both were added and the programs use them.

## What an AI spends in practice

`ai/test.py` gives a model the short guide and one of 20 tasks, without tools, and lets it correct its program up to three times from the messages it gets. Averages per task, in tokens:

| Model and language | Right the first time | Solved | Last program | All programs written | Output with thinking | Read |
|---|---|---|---|---|---|---|
| Claude Haiku, Kurz | 54 of 60 | 60 | 164 | 183 | 1849 | 1755 |
| Claude Haiku, Python | 57 of 60 | 60 | 241 | 248 | 909 | 90 |
| Claude Sonnet, Kurz | 20 of 20 | 20 | 155 | 155 | 668 | 1751 |
| Claude Sonnet, Python | 19 of 20 | 20 | 249 | 253 | 490 | 92 |

The first guide got 31 of 40 right with Haiku. Its mistakes led to changes in Kurz, its messages and the guide, so the tasks are no longer unseen; the next section has new ones. Three tasks were also reworded, for both languages. The code is shorter even with the corrections, but the guide and the longer thinking make a single small program cost more in total.

### Fresh tasks

The tasks above helped to improve Kurz, so they flatter it. `ai/fresh.py` has 20 others, written before any AI had tried them (`test.py ... --fresh`):

| Model and language | Right the first time | Solved | Last program | All programs written | Output with thinking | Read |
|---|---|---|---|---|---|---|
| Claude Haiku, Kurz, before any change | 38 of 60 | 59 | 169 | 239 | 2160 | 1806 |
| Claude Haiku, Kurz, after the fixes | 41 of 60 | 60 | 170 | 227 | 2120 | 1804 |
| Claude Haiku, Python | 54 of 60 | 60 | 251 | 281 | 984 | 88 |
| Claude Sonnet, Kurz, after the fixes | 20 of 20 | 20 | 154 | 154 | 723 | 1788 |
| Claude Sonnet, Python | 20 of 20 | 20 | 250 | 250 | 475 | 86 |

So a small model makes clearly more mistakes in Kurz than in Python, which it knows from training; a stronger one does not. The first run led to fixes in Kurz: a name can be used again after a loop, a `sort` whose result is not used is an error, and some messages are clearer. Two tasks were unclear about what to print, for both languages, and were left as they are. After these runs the guide got three more words, about `sort`, which were not measured.

### When does Kurz pay off?

Not yet for writing alone. With its thinking, Sonnet wrote 723 tokens per small task in Kurz and 475 in Python, so the guide is never earned back by writing: each new program costs about 250 tokens more, although the program itself is 96 tokens shorter. The saving is in code that is read again: every time an AI reads existing code, Kurz is 30% shorter in the everyday programs. The 1,700 tokens of the guide are saved once an AI reads about 5,700 tokens of Python, about 480 lines, as Kurz instead; the extra thinking comes on top. These are counts of tokens, not prices: output usually costs several times more than input, which makes the thinking weigh more.

## One program in seven languages

| Language | Tokens | Kurz saves | Time | Memory |
|---|---|---|---|---|
| Kurz | 531 |  | 0.28 s | 8 MB |
| C | 1048 | 49% | 0.21 s | 5 MB |
| Go | 703 | 24% | 0.26 s | 6 MB |
| Nim | 637 | 17% | 0.30 s | 5 MB |
| Java | 808 | 34% | 0.63 s | 119 MB |
| TypeScript | 702 | 24% | 0.75 s | 55 MB |
| Python | 571 | 7% | 9.13 s | 15 MB |

Python takes 14.03 s as written, and 9.13 s with its main code in a function. Kurz's program file is 16 KB; C's is 74 KB, Go's 2533 KB and Nim's 204 KB.

## A bigger web app

| | Kurz | Python | Kurz saves |
|---|---|---|---|
| Server | 875 | 1269 | 31% |
| With the web page | 1327 | 1721 | 23% |
| With the page and the short Kurz guide | 2973 | 1721 | -73% |

## The web app

| App | Tokens | Kurz saves | Requests per second | Memory |
|---|---|---|---|---|
| Kurz | 253 | | 1959 | 17 MB |
| Python, FastAPI and SQLModel | 439 | 42% | 430 | 84 MB |
| Python, Flask and sqlite3 | 555 | 54% | 141 | 54 MB |

One visitor asked 3000 times for the totals on one Windows computer; each number is the middle of three rounds. Flask ran on its built-in server, which is meant for development.

## Limits

- The same author wrote the language, the tasks and all the solutions.
- The tasks are small, and there are only seven everyday programs, two of them web apps. Programs that are mostly logic save little; in some, the saving is close to zero.
- Only the size of the source is measured, not the guide that an AI needs to read first.
