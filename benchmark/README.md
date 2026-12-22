# Benchmarks

How Kurz compares with other languages in tokens and speed. Every program runs, and gives the same answers in each language.

| Path | Contents |
|---|---|
| `app/` | A web app with a database: [examples/expenses.kurz](../examples/expenses.kurz) and the same app in Python, twice |
| `store/` | A bigger web app: [examples/store](../examples/store) and the same store with FastAPI |
| `shop/` | One ordinary program in seven languages: `compare.py` measures size, time, memory and build time |
| `mistakes/` | Three common mistakes in the same languages |
| `new/` | 15 tasks written after the language was settled, in Kurz and Python. h8, h11 and h13 showed that `.title()`, `.wrap()` and `%=` were missing; they were added and the tasks use them. Before h11 and h13 did, the 15 averaged 2%. h10, h13 and h14 now also use widths in `{}`, `+=` on text and open slices such as `s[2..]` |
| `tasks/` | Kurz solutions to 20 of the tasks in `draft/tasks/`; 13 of those are also in Python, JavaScript, TypeScript, Java, Go, Nim and C. Task 13 showed that records were missing; they were added and it uses one |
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
```

## Tokens

The average saving per task, with OpenAI's o200k_base tokenizer:

| Tasks | Compared with | Tokens saved |
|---|---|---|
| 15 new tasks | Python | 17% |
| 20 tasks used while designing the language | Python | 16% |
| 13 of those tasks | JavaScript | 31% |
| | Nim | 32% |
| | TypeScript | 36% |
| | Java | 48% |
| | Go | 51% |
| | C | 59% |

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
| With the page and the short Kurz guide | 2940 | 1721 | -71% |

## The web app

| App | Tokens | Kurz saves | Requests per second | Memory |
|---|---|---|---|---|
| Kurz | 253 | | 1959 | 17 MB |
| Python, FastAPI and SQLModel | 439 | 42% | 430 | 84 MB |
| Python, Flask and sqlite3 | 555 | 54% | 141 | 54 MB |

One visitor asked 3000 times for the totals on one Windows computer; each number is the middle of three rounds. Flask ran on its built-in server, which is meant for development.

## Limits

- The same author wrote the language, the tasks and all the solutions.
- The tasks are small, and there is only one web app. Programs that are mostly logic save little; in some, the saving is close to zero.
- Only the size of the source is measured, not the guide that an AI needs to read first.
