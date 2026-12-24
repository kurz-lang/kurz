# Benchmarks

How Kurz compares with other languages in tokens, speed and memory. Every program runs, and gives the same answers in each language. Everything was measured on 24 December 2026.

| Path | Contents |
|---|---|
| `projects/` | Ten programs in eight languages: `compare.py` checks them and measures time, memory and tokens |
| `six/` | Six newer programs in Kurz and Python: `compare.py` checks and measures them |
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
| Kurz | 8890 |  | 800 | 0.53 s | 8 MB | 2.1 s | 28 KB |
| Python | 8682 | −2% | 824 | 6.97 s | 13 MB | – | – |
| JavaScript | 10116 | 12% | 908 | 2.00 s | 47 MB | – | – |
| Lua | 11240 | 21% | 1041 | 4.06 s | 5 MB | – | – |
| LuaJIT | 11240 | 21% | 1041 | 1.56 s | 7 MB | – | – |
| Ruby | 8821 | −1% | 851 | 10.80 s | 19 MB | – | – |
| Perl | 10900 | 18% | 939 | 9.59 s | 11 MB | – | – |
| C | 16257 | 45% | 1426 | 0.40 s | 5 MB | 1.1 s | 16 KB |
| Rust | 12749 | 30% | 1246 | 0.63 s | 6 MB | 2.4 s | 867 KB |

Tokens, lines and time are for all ten together, and memory is the middle one of the ten. Tokens are counted without comments, with OpenAI's o200k_base. Lua and LuaJIT run the same programs.

Kurz is about as fast as Rust here, and about as short as Python: it takes 2% more tokens than Python and 1% more than Ruby. The Rust programs were not tuned; small changes to three of them saved about 0.1 seconds, which makes it a tie. Without the time to start, Kurz takes about 1.5 times as long as C.

### Time in milliseconds

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 63 | 377 | 287 | 336 | 199 | 715 | 468 | 81 | 59 |
| Template engine | 57 | 410 | 260 | 215 | 98 | 1034 | 499 | 76 | 68 |
| Chess engine | 55 | 1150 | 193 | 727 | 116 | 1144 | 1584 | 26 | 35 |
| Sudoku solver | 61 | 858 | 211 | 737 | 467 | 1593 | 1424 | 45 | 116 |
| Text comparison | 34 | 340 | 157 | 157 | 60 | 633 | 494 | 28 | 34 |
| Spell checker | 89 | 1323 | 207 | 798 | 248 | 1502 | 1633 | 36 | 78 |
| Lisp interpreter | 71 | 676 | 181 | 374 | 157 | 1074 | 1482 | 33 | 149 |
| Order book | 29 | 460 | 165 | 149 | 81 | 722 | 530 | 22 | 28 |
| Big numbers | 37 | 639 | 155 | 226 | 69 | 932 | 559 | 27 | 32 |
| Neural network | 33 | 733 | 184 | 344 | 63 | 1445 | 914 | 23 | 32 |
| **Together** | **528** | **6966** | **2000** | **4064** | **1558** | **10796** | **9586** | **395** | **631** |

### Tokens

| Program | Kurz | Python | JavaScript | Lua | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Log analyzer | 599 | 648 | 910 | 973 | 651 | 794 | 1584 | 1002 |
| Template engine | 1233 | 1061 | 1178 | 1376 | 1100 | 1222 | 2737 | 1852 |
| Chess engine | 1548 | 1491 | 1689 | 1908 | 1511 | 1826 | 1933 | 1986 |
| Sudoku solver | 567 | 588 | 737 | 764 | 572 | 841 | 841 | 849 |
| Text comparison | 666 | 693 | 766 | 877 | 684 | 919 | 1316 | 915 |
| Spell checker | 634 | 637 | 846 | 1008 | 673 | 803 | 1447 | 968 |
| Lisp interpreter | 1004 | 796 | 836 | 951 | 741 | 1054 | 2133 | 1452 |
| Order book | 988 | 1074 | 1242 | 1240 | 1214 | 1302 | 1453 | 1349 |
| Big numbers | 902 | 873 | 1043 | 1114 | 828 | 1144 | 1644 | 1215 |
| Neural network | 749 | 821 | 869 | 1029 | 847 | 995 | 1169 | 1161 |
| **Together** | **8890** | **8682** | **10116** | **11240** | **8821** | **10900** | **16257** | **12749** |

### Most memory used, in MB

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 12 | 15 | 59 | 6 | 8 | 19 | 27 | 5 | 8 |
| Template engine | 8 | 13 | 47 | 5 | 6 | 20 | 11 | 5 | 6 |
| Chess engine | 7 | 12 | 45 | 5 | 6 | 17 | 10 | 4 | 5 |
| Sudoku solver | 7 | 12 | 45 | 5 | 8 | 18 | 10 | 4 | 5 |
| Text comparison | 13 | 27 | 73 | 27 | 27 | 32 | 67 | 11 | 12 |
| Spell checker | 10 | 17 | 58 | 16 | 16 | 27 | 21 | 7 | 10 |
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

Written after Kurz got models with several kinds of value, for tasks that Kurz was not made shorter for. Only the faults that they found were corrected.

| Program | Tokens: Kurz | Python | Milliseconds: Kurz | Python | MB: Kurz | Python |
|---|---|---|---|---|---|---|
| calendar_plan | 639 | 651 | 15 | 119 | 4.3 | 15.1 |
| expenses | 647 | 763 | 15 | 115 | 4.5 | 15.0 |
| markdown | 743 | 678 | 30 | 129 | 7.0 | 13.2 |
| maze | 675 | 667 | 59 | 366 | 14.7 | 27.2 |
| regex | 810 | 889 | 18 | 127 | 6.1 | 15.2 |
| stack_machine | 1178 | 1295 | 45 | 1498 | 4.3 | 15.3 |
| **together** | 4692 | 4943 | 183 | 2354 | | |

Kurz takes 5% fewer tokens together, but more in two programs. Three of the six Kurz programs were right the first time. `calendar_plan` and `stack_machine` each found a fault in the compiler, which is corrected; `maze` and `stack_machine` had a mistake by the AI (positions in `.map`, a `match` inside brackets), and the short guide now mentions both. The guide's 1,250 tokens are not counted, and the savings do not earn them back. The same AI improved Kurz and wrote these programs, so it knew more than the guide says.

With several kinds of value, the Lisp interpreter of the ten programs above can be written in 845 tokens instead of 1004 (Python: 796), and the template engine in 1204 instead of 1233 (Python: 1061), at the same speed. The tables above still show the original programs.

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
