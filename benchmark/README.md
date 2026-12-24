# Benchmarks

How Kurz compares with other languages in tokens, speed and memory. Every program runs, and gives the same answers in each language. Everything was measured on 24 December 2026.

| Path | Contents |
|---|---|
| `projects/` | Ten programs in eight languages: `compare.py` checks them and measures time, memory and tokens |
| `six/` | Six newer programs in Kurz and Python: `compare.py` checks and measures them |
| `everyday/` | Six short programs in Kurz and Python, written after the newest forms were added |
| `speed/` | Seven small programs for one kind of work each, in Kurz, C, JavaScript and Python: `compare.py` measures them |
| `mistakes/` | Three common mistakes in the same languages |

The other folders have programs from earlier studies, whose results are no longer shown.

## Run them

```
pip install tiktoken
python benchmark/projects/compare.py
python benchmark/six/compare.py
python benchmark/speed/compare.py
```

## Ten programs in eight languages

| Language | Tokens | Kurz saves | Lines | Time | Memory | Build | Program file |
|---|---|---|---|---|---|---|---|
| Kurz | 7862 |  | 704 | 0.53 s | 8 MB | 2.1 s | 28 KB |
| Python | 8581 | 8% | 810 | 7.16 s | 14 MB | – | – |
| JavaScript | 9986 | 21% | 896 | 1.95 s | 47 MB | – | – |
| Lua | 11240 | 30% | 1041 | 4.06 s | 5 MB | – | – |
| LuaJIT | 11240 | 30% | 1041 | 1.55 s | 7 MB | – | – |
| Ruby | 8766 | 10% | 845 | 10.72 s | 19 MB | – | – |
| Perl | 10873 | 28% | 937 | 9.51 s | 11 MB | – | – |
| C | 16257 | 52% | 1426 | 0.38 s | 5 MB | 1.1 s | 16 KB |
| Rust | 12749 | 38% | 1246 | 0.57 s | 6 MB | 2.4 s | 867 KB |

Tokens, lines and time are for all ten together, and memory is the middle one of the ten. Tokens are counted without comments, with OpenAI's o200k_base. Lua and LuaJIT run the same programs.

Kurz is about as fast as Rust here, and the shortest of the eight: it takes 8% fewer tokens than Python and 10% fewer than Ruby. The Kurz programs use its newest forms (tuples, patterns and models without types), which were added after these programs had been measured; the others could already use theirs, and got the same improvements where they had not. The Rust programs were not tuned; small changes to three of them saved about 0.1 seconds, which makes it a tie. Without the time to start, Kurz takes about 1.5 times as long as C.

### Time in milliseconds

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 62 | 379 | 306 | 329 | 203 | 674 | 465 | 74 | 53 |
| Template engine | 59 | 489 | 223 | 220 | 104 | 1018 | 488 | 79 | 64 |
| Chess engine | 55 | 1136 | 189 | 703 | 124 | 1142 | 1603 | 26 | 33 |
| Sudoku solver | 63 | 843 | 206 | 727 | 471 | 1569 | 1453 | 41 | 92 |
| Text comparison | 35 | 324 | 168 | 163 | 61 | 643 | 455 | 24 | 32 |
| Spell checker | 85 | 1380 | 207 | 797 | 239 | 1456 | 1622 | 36 | 74 |
| Lisp interpreter | 76 | 753 | 182 | 383 | 142 | 1071 | 1462 | 34 | 134 |
| Order book | 25 | 481 | 160 | 145 | 76 | 762 | 529 | 21 | 28 |
| Big numbers | 35 | 649 | 145 | 271 | 67 | 955 | 520 | 25 | 33 |
| Neural network | 30 | 725 | 165 | 322 | 65 | 1435 | 912 | 23 | 29 |
| **Together** | **525** | **7157** | **1953** | **4059** | **1552** | **10725** | **9509** | **382** | **573** |

### Tokens

| Program | Kurz | Python | JavaScript | Lua | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Log analyzer | 539 | 648 | 910 | 973 | 651 | 794 | 1584 | 1002 |
| Template engine | 942 | 961 | 1048 | 1376 | 1045 | 1195 | 2737 | 1852 |
| Chess engine | 1407 | 1491 | 1689 | 1908 | 1511 | 1826 | 1933 | 1986 |
| Sudoku solver | 538 | 588 | 737 | 764 | 572 | 841 | 841 | 849 |
| Text comparison | 624 | 693 | 766 | 877 | 684 | 919 | 1316 | 915 |
| Spell checker | 569 | 637 | 846 | 1008 | 673 | 803 | 1447 | 968 |
| Lisp interpreter | 799 | 795 | 836 | 951 | 741 | 1054 | 2133 | 1452 |
| Order book | 899 | 1074 | 1242 | 1240 | 1214 | 1302 | 1453 | 1349 |
| Big numbers | 845 | 873 | 1043 | 1114 | 828 | 1144 | 1644 | 1215 |
| Neural network | 700 | 821 | 869 | 1029 | 847 | 995 | 1169 | 1161 |
| **Together** | **7862** | **8581** | **9986** | **11240** | **8766** | **10873** | **16257** | **12749** |

### Most memory used, in MB

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 12 | 15 | 58 | 6 | 8 | 19 | 27 | 5 | 9 |
| Template engine | 8 | 14 | 47 | 5 | 6 | 20 | 11 | 5 | 6 |
| Chess engine | 7 | 12 | 45 | 5 | 6 | 17 | 10 | 4 | 5 |
| Sudoku solver | 7 | 12 | 45 | 5 | 9 | 18 | 10 | 4 | 5 |
| Text comparison | 13 | 27 | 73 | 27 | 27 | 32 | 67 | 11 | 12 |
| Spell checker | 10 | 17 | 58 | 16 | 16 | 28 | 21 | 7 | 10 |
| Lisp interpreter | 8 | 14 | 46 | 5 | 6 | 18 | 11 | 11 | 5 |
| Order book | 7 | 24 | 55 | 15 | 16 | 32 | 32 | 5 | 8 |
| Big numbers | 8 | 12 | 43 | 5 | 6 | 19 | 11 | 4 | 5 |
| Neural network | 7 | 12 | 45 | 5 | 6 | 17 | 10 | 4 | 5 |

## Right the first time

How many of the ten programs built and showed the right result on the first try of the AI that wrote them. After corrections all of them worked. Python is not in the list: its programs were written first, to find the right results.

| Language | Right the first time | What went wrong |
|---|---|---|
| JavaScript | 10 of 10 |  |
| Ruby | 10 of 10 |  |
| Perl | 10 of 10 |  |
| C | 10 of 10 |  |
| Lua | 9 of 10 | One wrong result, from `a and b or c` when b is false |
| Rust | 8 of 10 | Two mistakes about how long values live |
| Kurz | 5 of 10 | Four result types, which Kurz did not have yet, among other mistakes; in the Lisp interpreter also a value that can be `nothing` in a list |

## Six newer programs

Written after Kurz got models with several kinds of value, and changed to its newest forms later: they were among the programs that showed which forms were missing.

| Program | Tokens: Kurz | Python | Milliseconds: Kurz | Python | MB: Kurz | Python |
|---|---|---|---|---|---|---|
| calendar_plan | 599 | 651 | 14 | 122 | 4.3 | 15.2 |
| expenses | 622 | 763 | 14 | 113 | 4.5 | 14.9 |
| markdown | 672 | 678 | 26 | 131 | 6.8 | 13.0 |
| maze | 643 | 667 | 54 | 372 | 14.7 | 27.0 |
| regex | 766 | 889 | 16 | 124 | 6.1 | 15.2 |
| stack_machine | 1083 | 1295 | 45 | 1507 | 4.4 | 15.5 |
| **together** | 4385 | 4943 | 169 | 2369 | | |

Kurz takes 11% fewer tokens together. Three of the six Kurz programs were right the first time. `calendar_plan` and `stack_machine` each found a fault in the compiler, which is corrected; `maze` and `stack_machine` had a mistake by the AI (positions in `.map`, a `match` inside brackets), and the short guide now mentions both. The guide's 1,380 tokens are not counted, and the savings do not earn them back. The same AI improved Kurz and wrote these programs, so it knew more than the guide says.

## Six everyday programs

Written after tuples, patterns and models without types were added, so that those forms are not judged only by the programs that led to them. While writing them, two things were found missing and added: taking apart a tuple inside a tuple, and comparing tuples with `<`.

| Program | Tokens: Kurz | Python |
|---|---|---|
| calc | 349 | 429 |
| events | 291 | 348 |
| invoices | 399 | 507 |
| library | 398 | 524 |
| poker | 411 | 414 |
| robots | 276 | 284 |
| **together** | 2124 | 2506 |

They show the same results in both languages. Kurz saves the most with models, and nothing where a program is mostly lists and arithmetic.

## Speed in seven kinds of work

Seconds, the fastest of seven runs (three for Python), with the most memory used:

| Program | Kurz | C | JavaScript | Python |
|---|---|---|---|---|
| primes | 0.42 s, 4 MB | 0.47 s, 4 MB | 0.55 s, 38 MB | 12.97 s, 11 MB |
| calls | 0.21 s, 4 MB | 0.17 s, 4 MB | 0.72 s, 37 MB | 10.47 s, 11 MB |
| matrix | 0.08 s, 7 MB | 0.05 s, 6 MB | 0.21 s, 41 MB | 3.14 s, 18 MB |
| sort | 0.03 s, 15 MB | 0.20 s, 12 MB | 0.57 s, 92 MB | 1.16 s, 62 MB |
| maps | 0.30 s, 10 MB | 0.48 s, 10 MB | 0.93 s, 60 MB | 2.24 s, 17 MB |
| objects | 0.06 s, 10 MB | 0.26 s, 6 MB | 0.18 s, 56 MB | 1.55 s, 17 MB |
| text | 0.09 s, 18 MB | 0.10 s, 9 MB | 0.48 s, 165 MB | 0.51 s, 61 MB |

Measured on 24 December 2026. On average, counting each program except `sort` equally, Kurz takes 22% less time than C, 2.9 times less than JavaScript and 20 times less than Python. `sort` is left out because it is not an equal comparison: Kurz has a special way to sort whole numbers, while C uses its general `qsort`.

## Limits

- One AI wrote all ten programs in every language, and it had also worked on Kurz itself.
- The programs are 60 to 180 lines long in most languages and run for a short time, so starting is about a third of Kurz's total.
- Ruby came without its faster engine (JIT), and Perl was the version that comes with Git.
- Big numbers are worked out by hand in every language, even where they are built in. The Lisp interpreter in C never frees memory.
- The web, databases, JSON and dates, which are built into Kurz, are not in these programs.
- Everything was measured on one Windows computer with two cores.
