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
| Kurz | 8890 |  | 800 | 0.93 s | 9 MB | 2.1 s | 28 KB |
| Python | 8682 | −2% | 824 | 10.00 s | 14 MB | – | – |
| JavaScript | 10116 | 12% | 908 | 2.82 s | 48 MB | – | – |
| Lua | 11240 | 21% | 1041 | 5.83 s | 6 MB | – | – |
| LuaJIT | 11240 | 21% | 1041 | 2.17 s | 8 MB | – | – |
| Ruby | 8821 | −1% | 851 | 13.68 s | 20 MB | – | – |
| Perl | 10900 | 18% | 939 | 13.22 s | 12 MB | – | – |
| C | 16257 | 45% | 1426 | 0.65 s | 6 MB | 1.1 s | 16 KB |
| Rust | 12749 | 30% | 1246 | 1.02 s | 6 MB | 2.4 s | 867 KB |

Tokens, lines and time are for all ten together, and memory is the middle one of the ten. Tokens are counted without comments, with OpenAI's o200k_base. Lua and LuaJIT run the same programs.

Kurz is about as fast as Rust here, and about as short as Python: it takes 2% more tokens than Python and 1% more than Ruby. The Rust programs were not tuned; small changes to three of them saved about 0.1 seconds, which makes it a tie. Without the time to start, Kurz takes about twice as long as C.

### Time in milliseconds

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 176 | 569 | 397 | 472 | 274 | 860 | 624 | 126 | 88 |
| Template engine | 109 | 567 | 330 | 358 | 134 | 1205 | 700 | 120 | 100 |
| Chess engine | 79 | 1809 | 241 | 1004 | 201 | 1508 | 2116 | 47 | 54 |
| Sudoku solver | 92 | 1039 | 450 | 878 | 553 | 1984 | 1936 | 62 | 123 |
| Text comparison | 72 | 433 | 209 | 213 | 98 | 894 | 705 | 45 | 61 |
| Spell checker | 117 | 2051 | 264 | 1376 | 368 | 1852 | 2621 | 58 | 121 |
| Lisp interpreter | 110 | 967 | 233 | 550 | 214 | 1327 | 1872 | 58 | 282 |
| Order book | 49 | 712 | 260 | 255 | 134 | 939 | 690 | 44 | 60 |
| Big numbers | 69 | 848 | 198 | 348 | 101 | 1198 | 813 | 48 | 69 |
| Neural network | 58 | 1005 | 241 | 373 | 94 | 1910 | 1144 | 42 | 64 |
| **Together** | **931** | **9999** | **2825** | **5829** | **2171** | **13678** | **13223** | **650** | **1021** |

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
| Log analyzer | 19 | 16 | 61 | 7 | 9 | 21 | 28 | 6 | 9 |
| Template engine | 9 | 14 | 48 | 6 | 7 | 21 | 12 | 5 | 6 |
| Chess engine | 8 | 13 | 46 | 6 | 7 | 18 | 12 | 5 | 6 |
| Sudoku solver | 8 | 13 | 46 | 5 | 9 | 19 | 11 | 5 | 6 |
| Text comparison | 14 | 28 | 74 | 28 | 28 | 33 | 68 | 12 | 13 |
| Spell checker | 11 | 18 | 59 | 17 | 16 | 29 | 22 | 8 | 10 |
| Lisp interpreter | 8 | 14 | 47 | 6 | 7 | 19 | 12 | 12 | 6 |
| Order book | 8 | 26 | 54 | 15 | 16 | 33 | 33 | 6 | 7 |
| Big numbers | 9 | 13 | 45 | 6 | 7 | 20 | 12 | 5 | 6 |
| Neural network | 8 | 13 | 46 | 6 | 7 | 18 | 11 | 5 | 6 |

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
| calendar_plan | 639 | 651 | 22 | 189 | 4.4 | 15.1 |
| expenses | 647 | 763 | 22 | 214 | 4.4 | 14.9 |
| markdown | 743 | 678 | 76 | 194 | 6.9 | 13.0 |
| maze | 675 | 667 | 114 | 635 | 14.7 | 27.0 |
| regex | 810 | 889 | 28 | 180 | 6.1 | 15.2 |
| stack_machine | 1178 | 1295 | 70 | 2473 | 4.3 | 15.3 |
| **together** | 4692 | 4943 | 333 | 3885 | | |

Kurz takes 5% fewer tokens together, but more in two programs. Three of the six Kurz programs were right the first time. `calendar_plan` and `stack_machine` each found a fault in the compiler, which is corrected; `maze` and `stack_machine` had a mistake by the AI (positions in `.map`, a `match` inside brackets), and the short guide now mentions both. The guide's 1,250 tokens are not counted, and the savings do not earn them back. The same AI improved Kurz and wrote these programs, so it knew more than the guide says.

With several kinds of value, the Lisp interpreter of the ten programs above can be written in 845 tokens instead of 1004 (Python: 796), and the template engine in 1204 instead of 1233 (Python: 1061), at the same speed. The tables above still show the original programs.

## Speed in seven kinds of work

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

Measured on 24 December 2026. On average, counting each program except `sort` equally, Kurz takes 12% less time than C, 2.6 times less than JavaScript and 19 times less than Python. `sort` is left out because it is not an equal comparison: Kurz has a special way to sort whole numbers, while C uses its general `qsort`.

## Limits

- One AI wrote all ten programs in every language, and it had also worked on Kurz itself.
- The programs are 60 to 180 lines long in most languages and run for a short time, so starting is over a third of Kurz's total.
- Ruby came without its faster engine (JIT), and Perl was the version that comes with Git.
- Big numbers are worked out by hand in every language, even where they are built in. The Lisp interpreter in C never frees memory.
- The web, databases, JSON and dates, which are built into Kurz, are not in these programs.
- Everything was measured on one Windows computer with two cores.
