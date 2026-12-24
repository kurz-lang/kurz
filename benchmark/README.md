# Benchmarks

How Kurz compares with other languages in tokens, speed and memory. Every program runs, and gives the same answers in each language. Everything was measured on 24 December 2026.

| Path | Contents |
|---|---|
| `projects/` | Ten programs in eight languages: `compare.py` checks them and measures time, memory and tokens |
| `drawn/` | Ten more in the same languages, with tasks that were drawn at random: `projects/compare.py --drawn` measures them |
| `fresh_ten/` | Ten more in Kurz, C, Rust, Go, Nim, JavaScript, Python and Lua, written without the guide: `measure.py` measures them |
| `six/` | Six newer programs in Kurz and Python: `compare.py` checks and measures them |
| `everyday/` | Six short programs in Kurz and Python, written after the newest forms were added |
| `speed/` | Seven small programs for one kind of work each, in Kurz, C, JavaScript and Python: `compare.py` measures them |
| `mistakes/` | Three common mistakes in the same languages |

The other folders have programs from earlier studies, whose results are no longer shown.

## Run them

```
pip install tiktoken
python benchmark/projects/compare.py
python benchmark/projects/compare.py --drawn
python benchmark/six/compare.py
python benchmark/speed/compare.py
```

## Ten programs in eight languages

| Language | Tokens | Kurz saves | Lines | Time | Memory | Build | Program file |
|---|---|---|---|---|---|---|---|
| Kurz | 7862 |  | 704 | 0.56 s | 8 MB | 2.1 s | 28 KB |
| Python | 8581 | 8% | 810 | 7.37 s | 14 MB | – | – |
| JavaScript | 9986 | 21% | 896 | 2.20 s | 47 MB | – | – |
| Lua | 11240 | 30% | 1041 | 4.25 s | 5 MB | – | – |
| LuaJIT | 11240 | 30% | 1041 | 1.58 s | 7 MB | – | – |
| Ruby | 8766 | 10% | 845 | 11.19 s | 19 MB | – | – |
| Perl | 10873 | 28% | 937 | 9.91 s | 11 MB | – | – |
| C | 16257 | 52% | 1426 | 0.40 s | 5 MB | 1.1 s | 16 KB |
| Rust | 12749 | 38% | 1246 | 0.65 s | 6 MB | 2.4 s | 867 KB |

Tokens, lines and time are for all ten together, and memory is the middle one of the ten. Tokens are counted without comments, with OpenAI's o200k_base. Lua and LuaJIT run the same programs.

Kurz is about as fast as Rust here, and the shortest of the eight: it takes 8% fewer tokens than Python and 10% fewer than Ruby. The Kurz programs use its newest forms (tuples, patterns and models without types), which were added after these programs had been measured; the others could already use theirs, and got the same improvements where they had not. The Rust programs were not tuned; small changes to three of them saved about 0.1 seconds, which makes it a tie. Without the time to start, Kurz takes about 1.5 times as long as C.

### Time in milliseconds

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 64 | 423 | 359 | 379 | 199 | 699 | 594 | 81 | 61 |
| Template engine | 57 | 451 | 250 | 283 | 96 | 1033 | 441 | 85 | 77 |
| Chess engine | 62 | 1129 | 219 | 787 | 122 | 1261 | 1658 | 29 | 35 |
| Sudoku solver | 61 | 892 | 243 | 737 | 464 | 1638 | 1527 | 42 | 93 |
| Text comparison | 34 | 320 | 171 | 151 | 60 | 620 | 441 | 26 | 30 |
| Spell checker | 104 | 1416 | 238 | 755 | 268 | 1546 | 1657 | 37 | 72 |
| Lisp interpreter | 74 | 798 | 186 | 443 | 167 | 1157 | 1530 | 31 | 171 |
| Order book | 29 | 537 | 187 | 157 | 72 | 838 | 586 | 22 | 34 |
| Big numbers | 41 | 653 | 162 | 222 | 68 | 964 | 555 | 26 | 33 |
| Neural network | 34 | 753 | 182 | 339 | 68 | 1430 | 927 | 23 | 37 |
| **Together** | **559** | **7372** | **2199** | **4253** | **1583** | **11185** | **9915** | **403** | **645** |

### Tokens

| Program | Kurz | Python | JavaScript | Lua | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Log analyzer | 539 | 648 | 910 | 973 | 651 | 794 | 1584 | 1002 |
| Template engine | 942 | 961 | 1048 | 1376 | 1045 | 1195 | 2737 | 1852 |
| Chess engine | 1406 | 1491 | 1689 | 1908 | 1511 | 1826 | 1933 | 1986 |
| Sudoku solver | 538 | 588 | 737 | 764 | 572 | 841 | 841 | 849 |
| Text comparison | 620 | 693 | 766 | 877 | 684 | 919 | 1316 | 915 |
| Spell checker | 574 | 637 | 846 | 1008 | 673 | 803 | 1447 | 968 |
| Lisp interpreter | 799 | 795 | 836 | 951 | 741 | 1054 | 2133 | 1452 |
| Order book | 899 | 1074 | 1242 | 1240 | 1214 | 1302 | 1453 | 1349 |
| Big numbers | 845 | 873 | 1043 | 1114 | 828 | 1144 | 1644 | 1215 |
| Neural network | 700 | 821 | 869 | 1029 | 847 | 995 | 1169 | 1161 |
| **Together** | **7862** | **8581** | **9986** | **11240** | **8766** | **10873** | **16257** | **12749** |

### Most memory used, in MB

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Log analyzer | 12 | 15 | 59 | 6 | 8 | 19 | 27 | 5 | 8 |
| Template engine | 8 | 14 | 48 | 5 | 6 | 20 | 11 | 5 | 6 |
| Chess engine | 7 | 12 | 45 | 5 | 6 | 17 | 10 | 4 | 5 |
| Sudoku solver | 7 | 12 | 45 | 5 | 9 | 18 | 10 | 4 | 5 |
| Text comparison | 13 | 27 | 73 | 27 | 27 | 32 | 67 | 11 | 12 |
| Spell checker | 10 | 19 | 58 | 16 | 16 | 28 | 21 | 7 | 8 |
| Lisp interpreter | 8 | 14 | 46 | 5 | 6 | 18 | 11 | 11 | 5 |
| Order book | 7 | 25 | 53 | 15 | 16 | 32 | 32 | 5 | 7 |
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

## Ten more, drawn at random

To see whether Kurz does well only in programs that led to its newest forms, ten tasks were drawn at random from thirty ideas, with rules written before any code: no task is swapped, Kurz is not changed for them, and every result is shown.

| Language | Tokens | Kurz saves | Time | Memory | Right the first time |
|---|---|---|---|---|---|
| Kurz | 9014 |  | 0.93 s | 9 MB | 5 of 10 |
| Python | 9539 | 6% | 7.07 s | 17 MB | – |
| JavaScript | 10883 | 17% | 8.53 s | 54 MB | 10 of 10 |
| Lua | 12731 | 29% | 6.13 s | 12 MB | 8 of 10 |
| LuaJIT | 12731 | 29% | 3.07 s | 12 MB | 9 of 10 |
| Ruby | 9173 | 2% | 13.77 s | 29 MB | 10 of 10 |
| Perl | 12122 | 26% | 13.78 s | 17 MB | 8 of 10 |
| C | 17736 | 49% | 0.65 s | 6 MB | 10 of 10 |
| Rust | 14135 | 36% | 1.12 s | 7 MB | 10 of 10 |

Tokens and time are for all ten together, and memory is the middle one.

Kurz is still the shortest, but by less than in the first ten: 5.5% fewer tokens than Python and 1.7% fewer than Ruby. It is shorter than Python in eight of the ten. It loses where another language has the work built in: Python and Ruby come with fractions and a CSV reader, while Kurz has to write them. It ran 7.6 times as fast as Python, about as fast as Rust, and took 1.4 times as long as C.

### Tokens of each

| Program | Kurz | Python | JavaScript | Lua | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Bank ledger | 674 | 810 | 881 | 981 | 753 | 986 | 1277 | 1121 |
| Elevators in a building | 695 | 823 | 864 | 1010 | 764 | 1031 | 1229 | 1043 |
| Word ladder | 607 | 659 | 769 | 916 | 657 | 802 | 1768 | 1064 |
| Payslips and tax | 777 | 912 | 972 | 1047 | 841 | 1052 | 1375 | 1209 |
| School timetable | 734 | 833 | 869 | 1078 | 755 | 905 | 1420 | 1117 |
| INI and CSV reader | 1057 | 937 | 1149 | 1395 | 1006 | 1218 | 2296 | 1562 |
| Command line parser | 1067 | 1149 | 1335 | 1445 | 1123 | 1393 | 2129 | 1550 |
| Matrices with fractions | 979 | 741 | 1060 | 1372 | 784 | 1365 | 1766 | 1570 |
| Type checker | 1588 | 1757 | 1899 | 2263 | 1641 | 2244 | 2975 | 2674 |
| Stock report | 836 | 918 | 1085 | 1224 | 849 | 1126 | 1501 | 1225 |
| **Together** | **9014** | **9539** | **10883** | **12731** | **9173** | **12122** | **17736** | **14135** |

### Time of each, in milliseconds

| Program | Kurz | Python | JavaScript | Lua | LuaJIT | Ruby | Perl | C | Rust |
|---|---|---|---|---|---|---|---|---|---|
| Bank ledger | 116 | 1013 | 2304 | 764 | 389 | 1978 | 1161 | 157 | 170 |
| Elevators in a building | 58 | 654 | 259 | 467 | 212 | 1013 | 1105 | 32 | 52 |
| Word ladder | 105 | 302 | 296 | 331 | 186 | 894 | 985 | 41 | 134 |
| Payslips and tax | 66 | 666 | 351 | 501 | 304 | 1020 | 1025 | 70 | 69 |
| School timetable | 71 | 281 | 186 | 256 | 129 | 801 | 770 | 19 | 72 |
| INI and CSV reader | 164 | 649 | 480 | 683 | 330 | 1935 | 1253 | 92 | 176 |
| Command line parser | 163 | 1131 | 3636 | 1574 | 863 | 3080 | 2888 | 81 | 287 |
| Matrices with fractions | 52 | 791 | 199 | 466 | 209 | 754 | 982 | 37 | 42 |
| Type checker | 93 | 655 | 637 | 673 | 397 | 1310 | 2737 | 94 | 76 |
| Stock report | 41 | 924 | 177 | 415 | 55 | 987 | 873 | 27 | 38 |
| **Together** | **930** | **7066** | **8525** | **6130** | **3074** | **13772** | **13779** | **648** | **1116** |

Five Kurz programs were wrong at first. Three ended a function with `a, b`, which needs `return a, b`; the others had mistakes with tuples in a loop, the type of an empty list, `it` inside `it`, and a name used twice. Two Lua programs (one of them only in Lua itself) and two Perl programs also needed a correction. Python is not counted, because its programs were written first.

The first plan for the timetable was too hard to solve in a few minutes, so it got fewer lessons before any other language than Python was written.

`python benchmark/projects/compare.py --drawn` runs them again, and `drawn/draw.py` shows the thirty ideas and the draw.

## Ten more, without the guide

Written later on 24 December 2026 in a test with a different rule: the AI did not get the Kurz guide or any documentation, only the compiler and its messages. So the Kurz programs do not use its newest forms, such as tuples and models without types. Nim and Go are here for the first time, as the languages closest to Kurz.

| Language | Tokens | Kurz saves | Time | Memory | Right the first time |
|---|---|---|---|---|---|
| Kurz | 5536 |  | 2.38 s | 14 MB | 5 of 10 |
| Python | 5113 | −8% | 35.22 s | 25 MB | – |
| JavaScript | 6077 | 9% | 6.24 s | 66 MB | 10 of 10 |
| Lua | 7033 | 21% | 22.48 s | 20 MB | 10 of 10 |
| Nim | 5437 | −2% | 2.57 s | 11 MB | 10 of 10 |
| Go | 6692 | 17% | 2.14 s | 17 MB | 10 of 10 |
| C | 9194 | 40% | 1.98 s | 7 MB | 9 of 10 |
| Rust | 7105 | 22% | 2.91 s | 8 MB | 10 of 10 |

Tokens and time are for all ten together, and memory is the middle one.

**Kurz is not the shortest here:** it takes 8% more tokens than Python and 2% more than Nim, but 9% fewer than JavaScript, 17% fewer than Go, 22% fewer than Rust and 40% fewer than C. Counting all ten programs equally, it is about as fast as Nim, Rust and Go, takes 1.8 times as long as C, and is 2.4 times as fast as JavaScript, 10 times as fast as Lua and 13 times as fast as Python.

### Tokens of each program

| Program | Kurz | Python | JavaScript | Lua | Nim | Go | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Collatz numbers | 103 | 115 | 126 | 128 | 118 | 132 | 145 | 132 |
| Look and say | 120 | 114 | 135 | 172 | 118 | 162 | 247 | 179 |
| Mandelbrot set | 201 | 188 | 212 | 240 | 205 | 212 | 239 | 272 |
| Heat in a plate | 224 | 217 | 288 | 327 | 240 | 322 | 371 | 285 |
| Huffman coding | 580 | 483 | 612 | 678 | 521 | 756 | 1033 | 689 |
| JSON reader | 1020 | 1074 | 1011 | 1305 | 1142 | 1159 | 1815 | 1397 |
| Cheapest road | 686 | 444 | 760 | 810 | 461 | 739 | 919 | 595 |
| Autocomplete | 455 | 427 | 486 | 592 | 465 | 566 | 912 | 674 |
| Spreadsheet | 935 | 987 | 1088 | 1260 | 1043 | 1250 | 1705 | 1421 |
| Airport simulation | 1212 | 1064 | 1359 | 1521 | 1124 | 1394 | 1808 | 1461 |
| **Together** | **5536** | **5113** | **6077** | **7033** | **5437** | **6692** | **9194** | **7105** |

### Time of each program, in milliseconds

| Program | Kurz | Python | JavaScript | Lua | Nim | Go | C | Rust |
|---|---|---|---|---|---|---|---|---|
| Collatz numbers | 267 | 10152 | 824 | 4096 | 193 | 201 | 127 | 107 |
| Look and say | 176 | 1747 | 389 | 1393 | 124 | 70 | 25 | 230 |
| Mandelbrot set | 85 | 3536 | 187 | 735 | 85 | 97 | 81 | 88 |
| Heat in a plate | 123 | 6563 | 267 | 1795 | 105 | 92 | 48 | 105 |
| Huffman coding | 195 | 1536 | 797 | 1451 | 158 | 157 | 54 | 130 |
| JSON reader | 349 | 1936 | 676 | 3629 | 236 | 256 | 304 | 458 |
| Cheapest road | 141 | 1819 | 285 | 1710 | 166 | 233 | 85 | 137 |
| Autocomplete | 214 | 873 | 333 | 915 | 398 | 220 | 144 | 212 |
| Spreadsheet | 728 | 5901 | 2160 | 4805 | 924 | 588 | 1054 | 1347 |
| Airport simulation | 102 | 1155 | 318 | 1948 | 181 | 221 | 62 | 97 |
| **Together** | **2381** | **35219** | **6235** | **22478** | **2569** | **2135** | **1984** | **2910** |

Five Kurz programs did not work at first: three used the name `random`, which Kurz already has, one had the names of a loop the wrong way round, and one was far too slow. That one added to a long text with `+=`, which copies the whole text each time: 120,000 letters took about 5 seconds, and 0.2 seconds with a list and `join`. Kurz still does this. The C program used a function that Windows does not have. Python is not counted, because its programs were written first.

Each time is the fastest of five runs (two for Python and Lua), including the time to start; the languages took turns. Lua is the standard one, not LuaJIT. Kurz, Nim, Go and Rust check positions in lists, and Kurz and Nim also stop when a number gets too large, as built here; C does neither. Mojo is missing, because it has no version for Windows. The programs and the way to run them again are in [fresh_ten](fresh_ten/README.md).

## Six newer programs

Written after Kurz got models with several kinds of value, and changed to its newest forms later: they were among the programs that showed which forms were missing.

| Program | Tokens: Kurz | Python | Milliseconds: Kurz | Python | MB: Kurz | Python |
|---|---|---|---|---|---|---|
| calendar_plan | 605 | 651 | 16 | 128 | 4.3 | 15.1 |
| expenses | 622 | 763 | 16 | 137 | 4.4 | 14.9 |
| markdown | 672 | 678 | 34 | 152 | 6.8 | 13.0 |
| maze | 643 | 667 | 58 | 413 | 14.7 | 27.0 |
| regex | 766 | 889 | 18 | 141 | 6.1 | 15.2 |
| stack_machine | 1083 | 1295 | 49 | 1594 | 4.4 | 15.5 |
| **together** | 4391 | 4943 | 191 | 2565 | | |

Kurz takes 11% fewer tokens together. Three of the six Kurz programs were right the first time. `calendar_plan` and `stack_machine` each found a fault in the compiler, which is corrected; `maze` and `stack_machine` had a mistake by the AI (positions in `.map`, a `match` inside brackets), and the short guide now mentions both. The guide's 1,390 tokens are not counted, and the savings do not earn them back. The same AI improved Kurz and wrote these programs, so it knew more than the guide says.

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
| primes | 0.42 s, 4 MB | 0.47 s, 4 MB | 0.56 s, 38 MB | 13.29 s, 11 MB |
| calls | 0.21 s, 4 MB | 0.18 s, 4 MB | 0.72 s, 37 MB | 10.89 s, 11 MB |
| matrix | 0.08 s, 7 MB | 0.05 s, 6 MB | 0.22 s, 41 MB | 3.13 s, 18 MB |
| sort | 0.03 s, 15 MB | 0.21 s, 12 MB | 0.64 s, 93 MB | 1.30 s, 62 MB |
| maps | 0.38 s, 10 MB | 0.46 s, 10 MB | 1.06 s, 60 MB | 2.42 s, 17 MB |
| objects | 0.07 s, 10 MB | 0.27 s, 6 MB | 0.18 s, 56 MB | 1.72 s, 17 MB |
| text | 0.09 s, 18 MB | 0.09 s, 9 MB | 0.55 s, 165 MB | 0.61 s, 61 MB |

Measured on 24 December 2026. On average, counting each program except `sort` equally, Kurz takes 16% less time than C, 2.9 times less than JavaScript and 20 times less than Python. `sort` is left out because it is not an equal comparison: Kurz has a special way to sort whole numbers, while C uses its general `qsort`.

## Limits

- One AI wrote all the programs in every language, and it had also worked on Kurz itself.
- The programs are 60 to 180 lines long in most languages and run for a short time, so starting is about a third of Kurz's total.
- Ruby came without its faster engine (JIT), and Perl was the version that comes with Git.
- Big numbers are worked out by hand in every language, even where they are built in. The Lisp interpreter in C never frees memory.
- The web, databases, JSON and dates, which are built into Kurz, are not in these programs.
- Everything was measured on one Windows computer with two cores.
