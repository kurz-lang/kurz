# Benchmarks

How Kurz compares with other languages in tokens, speed and memory. Every program runs, and gives the same answers in each language. Everything was measured on 24 and 25 December 2026.

The programs are in [fresh_ten](fresh_ten/README.md), [fair_ten](fair_ten/README.md), [fair_ten_new](fair_ten_new/README.md) and [sealed_ten](sealed_ten/README.md), which also say how to run them again. The other folders have programs from earlier studies, whose results are no longer shown.

## Ten programs in eight languages

An AI wrote the same ten programs in each language, in its usual style and with only what comes with it. It did not get the Kurz guide or any documentation, only the compiler and its messages. So the Kurz programs do not use its newest forms, such as tuples and models without types. Nim and Go are the languages closest to Kurz.

| Language | Tokens | Kurz saves | Time | Memory | Right the first time |
|---|---|---|---|---|---|
| Kurz | 5536 |  | 1.98 s | 14 MB | 5 of 10 |
| Python | 5113 | −8% | 35.21 s | 25 MB | – |
| JavaScript | 6077 | 9% | 5.58 s | 66 MB | 10 of 10 |
| Lua | 7033 | 21% | 21.47 s | 20 MB | 10 of 10 |
| Nim | 5437 | −2% | 2.35 s | 11 MB | 10 of 10 |
| Go | 6692 | 17% | 1.96 s | 17 MB | 10 of 10 |
| C | 9194 | 40% | 1.83 s | 7 MB | 9 of 10 |
| Rust | 7105 | 22% | 2.79 s | 8 MB | 10 of 10 |

Tokens and time are for all ten together, and memory is the middle one.

**Kurz is not the shortest here:** it takes 8% more tokens than Python and 2% more than Nim, but 9% fewer than JavaScript, 17% fewer than Go, 22% fewer than Rust and 40% fewer than C. Counting all ten programs equally, it is about as fast as Rust and Go, slightly faster than Nim, takes 1.7 times as long as C, and is 2.6 times as fast as JavaScript, 11 times as fast as Lua and 16 times as fast as Python.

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
| Collatz numbers | 236 | 10152 | 824 | 4096 | 193 | 201 | 127 | 107 |
| Look and say | 176 | 1747 | 356 | 1393 | 116 | 63 | 25 | 230 |
| Mandelbrot set | 80 | 3529 | 170 | 735 | 76 | 84 | 81 | 78 |
| Heat in a plate | 97 | 6563 | 241 | 1795 | 98 | 84 | 38 | 94 |
| Huffman coding | 154 | 1536 | 680 | 1425 | 133 | 139 | 50 | 112 |
| JSON reader | 265 | 1936 | 676 | 3268 | 236 | 256 | 296 | 458 |
| Cheapest road | 137 | 1819 | 285 | 1383 | 141 | 200 | 73 | 114 |
| Autocomplete | 144 | 873 | 304 | 915 | 290 | 188 | 100 | 186 |
| Spreadsheet | 597 | 5901 | 1763 | 4511 | 911 | 588 | 988 | 1347 |
| Airport simulation | 96 | 1155 | 285 | 1948 | 159 | 155 | 56 | 64 |
| **Together** | **1982** | **35212** | **5583** | **21471** | **2352** | **1958** | **1835** | **2790** |

Five Kurz programs did not work at first: three used the name `random`, which Kurz already has, one had the names of a loop the wrong way round, and one was far too slow. That one added to a long text with `+=`, which copied the whole text each time. Since then Kurz writes behind the text where it can, and 120,000 letters take 0.03 seconds instead of 5; the program is measured as it was, with a list and `join`. The C program used a function that Windows does not have. Python is not counted, because its programs were written first.

Each time is the fastest of five runs (two for Python and Lua), including the time to start; the languages took turns. The other languages were also measured earlier the same day, and their fastest run counts from both times. Lua is the standard one, not LuaJIT. Kurz, Nim, Go and Rust check positions in lists, and Kurz and Nim also stop when a number gets too large, as built here; C does neither. Mojo is missing, because it has no version for Windows. The programs and the way to run them again are in [fresh_ten](fresh_ten/README.md).

## Kurz and Python with the guide

Four new AI agents each wrote the same ten programs from a description: two in Kurz and two in Python. The Kurz agents got the short guide, [llms.txt](../llms.txt). All were asked for normal, clean code, and were not told that the length would be compared.

|  | Kurz, first agent | Kurz, second agent | Python, first agent | Python, second agent |
|---|---|---|---|---|
| Tokens of the ten programs | 4895 | 4755 | 6048 | 5787 |
| Right on the first check | 8 of 10 | 9 of 10 | 10 of 10 | 10 of 10 |
| Right in the end | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 |
| Everything the agent wrote, in tokens | 17,596 | 15,276 | 12,148 | 11,876 |
| Time of the ten programs | 1.81 s | 1.40 s | 32.57 s | 37.07 s |
| Memory, the middle one | 12 MB | 12 MB | 27 MB | 26 MB |

**The Kurz programs are 18% shorter on average.** Even the longer Kurz set is 15% shorter than the shorter Python set. All Python programs put their code in a `main` function, which is usual there; without it, that difference is still 12%. Python is shorter in look and say.

**But the Kurz agents wrote more in total,** 37% more on average. This counts everything: thinking, programs, corrections and the final report. They also had to read the guide, about 1,390 tokens, and made mistakes: four checks failed for the first agent and one for the second, while Python had none. Every one of these mistakes stopped with a message, and none gave a wrong answer. So Kurz saves tokens when code is read again or kept in a conversation, but not yet when an AI writes a small program once.

| Tokens | Kurz, first agent | Kurz, second agent | Python, first agent | Python, second agent |
|---|---|---|---|---|
| Collatz numbers | 124 | 83 | 136 | 141 |
| Look and say | 119 | 110 | 98 | 98 |
| Mandelbrot set | 188 | 184 | 207 | 207 |
| Heat in a plate | 199 | 220 | 257 | 237 |
| Huffman coding | 407 | 461 | 519 | 446 |
| JSON reader | 1022 | 1052 | 1330 | 1248 |
| Cheapest road | 403 | 388 | 494 | 473 |
| Autocomplete | 444 | 432 | 541 | 510 |
| Spreadsheet | 1029 | 914 | 1205 | 1191 |
| Airport simulation | 960 | 911 | 1261 | 1236 |
| **Together** | 4895 | 4755 | 6048 | 5787 |

Two agents for each language are few, and all four are the same AI. The one who described the tasks had also worked on Kurz. The programs, the tasks and every check are in [fair_ten](fair_ten/README.md).

### Ten new programs

The same test again, with six new agents and ten other programs. In between, Kurz was improved, mostly where the first agents had made mistakes.

|  | Kurz 1 | Kurz 2 | Kurz 3 | Python 1 | Python 2 | Python 3 |
|---|---|---|---|---|---|---|
| Tokens of the ten programs | 4436 | 4663 | 4524 | 5198 | 5359 | 5099 |
| Right on the first check | 10 of 10 | 9 of 10 | 8 of 10 | 10 of 10 | 10 of 10 | 10 of 10 |
| Everything the agent wrote, in tokens | 13,066 | 13,257 | 13,297 | 8,960 | 9,421 | 8,918 |
| Time of the ten programs | 0.53 s | 0.56 s | 0.54 s | 10.48 s | 10.24 s | 9.51 s |
| Memory, the middle one | 8 MB | 8 MB | 8 MB | 18 MB | 18 MB | 18 MB |

**The Kurz programs are 13% shorter on average.** The longest Kurz set is 9% shorter than the shortest Python set, or 4% without Python's `main` functions. Python is shorter in the game of life, the maze and the matrices.

**The Kurz agents made fewer mistakes than in the first test, but still wrote more in total:** 3 failed checks for 30 programs instead of 5 for 20, and 45% more tokens than the Python agents. Even the Kurz agent without any mistake wrote more than every Python agent, so most of the difference is thinking about a language that the AI has not learned, not corrections.

| Tokens | Kurz 1 | Kurz 2 | Kurz 3 | Python 1 | Python 2 | Python 3 |
|---|---|---|---|---|---|---|
| Prime numbers | 182 | 184 | 182 | 243 | 246 | 199 |
| Nine queens | 247 | 174 | 172 | 215 | 246 | 154 |
| Game of life | 399 | 381 | 359 | 354 | 363 | 349 |
| Word count | 307 | 310 | 313 | 350 | 345 | 351 |
| Bank | 545 | 667 | 635 | 746 | 705 | 705 |
| Calculator | 852 | 881 | 873 | 1107 | 1146 | 1107 |
| Maze | 600 | 654 | 625 | 583 | 605 | 581 |
| Sales report | 443 | 469 | 445 | 611 | 644 | 647 |
| Cache | 513 | 530 | 544 | 628 | 708 | 625 |
| Matrices | 348 | 413 | 376 | 361 | 351 | 381 |
| **Together** | 4436 | 4663 | 4524 | 5198 | 5359 | 5099 |

All 60 programs were right in the end. The computer was busy with other programs while the times were measured, so small differences in them mean nothing. The programs, the tasks and every check are in [fair_ten_new](fair_ten_new/README.md).

### Ten sealed tasks

Nine new agents wrote ten more programs: three agents each in Kurz, Python and Rust. An agent that did not know the languages had made up the tasks, and they stayed sealed until this version of Kurz was finished, so Kurz could not be prepared for them.

|  | Kurz 1 | Kurz 2 | Kurz 3 | Python 1 | Python 2 | Python 3 | Rust 1 | Rust 2 | Rust 3 |
|---|---|---|---|---|---|---|---|---|---|
| Tokens of the ten programs | 7000 | 7196 | 7181 | 9626 | 8858 | 8722 | 13,307 | 13,322 | 13,775 |
| Right on the first check | 8 of 10 | 10 of 10 | 9 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 |
| Everything the agent wrote, in tokens | 20,122 | 19,647 | 20,098 | 16,801 | 15,458 | 15,254 | 24,333 | 23,681 | 23,968 |
| Time of the ten programs | 0.87 s | 0.84 s | 0.79 s | 14.66 s | 15.45 s | 14.35 s | 0.74 s | 0.77 s | 0.57 s |
| Memory, the middle one | 8 MB | 8 MB | 8 MB | 15 MB | 14 MB | 14 MB | 5 MB | 5 MB | 5 MB |

**The Kurz programs are 21% shorter than the Python ones** and 47% shorter than the Rust ones. The longest Kurz set is 17% shorter than the shortest Python set. Without type hints and `main` functions in Python, the average difference is still 18%. Kurz is shorter in all ten programs.

**Kurz is slower than Rust here:** averaged over the ten programs, it takes 1.4 times as long and 1.4 times the memory. It is faster in lifts and spelling, about as fast in orders and merge sort, and three times as slow in the small computer. Against Python it is 17 times as fast and takes about half the memory.

**The Kurz agents still wrote more in total,** 26% more than the Python agents, after 37% and 45% in the tests before. They knew Kurz only from the short guide. Three of their 30 programs had a mistake at first, each time a form that Kurz did not have, and the compiler found all three.

Tokens, times and memory of each program, averaged over the three agents:

| Program | Tokens Kurz | Tokens Python | ms Kurz | ms Rust | ms Python | MB Kurz | MB Rust |
|---|---|---|---|---|---|---|---|
| Long numbers | 374 | 465 | 59 | 33 | 2370 | 8 | 5 |
| Spelling | 630 | 791 | 154 | 181 | 1824 | 8 | 5 |
| Small computer | 999 | 1201 | 76 | 24 | 1912 | 5 | 5 |
| Poker | 788 | 927 | 80 | 42 | 1366 | 7 | 5 |
| Orders in CSV | 718 | 1028 | 132 | 133 | 1862 | 21 | 14 |
| Build order | 723 | 963 | 79 | 62 | 941 | 10 | 7 |
| Planets | 805 | 1011 | 38 | 27 | 1064 | 5 | 5 |
| Merge sort | 509 | 691 | 83 | 78 | 1653 | 12 | 6 |
| Paragraphs | 764 | 858 | 91 | 46 | 660 | 9 | 5 |
| Lifts | 816 | 1133 | 38 | 46 | 1116 | 7 | 5 |

All 90 programs were right in the end. All agents are the same AI, and so is the one that wrote the tasks. Each time is the fastest of nine runs (two for Python), with starting included. The programs, the tasks and every check are in [sealed_ten](sealed_ten/README.md).

### Ten strange tasks

After more work on speed and memory, nine new agents wrote ten programs on stranger subjects, such as bell ringing, knitting patterns, dice that beat each other in a ring, and the pedigree of a herd. The tasks were again made by another agent and sealed until this version of Kurz was finished.

|  | Kurz 1 | Kurz 2 | Kurz 3 | Python 1 | Python 2 | Python 3 | Rust 1 | Rust 2 | Rust 3 |
|---|---|---|---|---|---|---|---|---|---|
| Tokens of the ten programs | 8124 | 8042 | 7899 | 9186 | 9120 | 9132 | 14,864 | 15,165 | 14,618 |
| Right on the first check | 8 of 10 | 9 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 | 10 of 10 |
| Everything the agent wrote, in tokens | 21,521 | 20,938 | 22,032 | 17,991 | 18,858 | 17,860 | 28,269 | 33,358 | 32,656 |
| Time of the ten programs | 0.96 s | 0.77 s | 0.80 s | 9.34 s | 6.51 s | 6.53 s | 0.51 s | 0.58 s | 0.55 s |
| Memory, the middle one | 8 MB | 8 MB | 8 MB | 16 MB | 17 MB | 20 MB | 6 MB | 6 MB | 6 MB |

**The Kurz programs are 12% shorter than the Python ones** and 46% shorter than the Rust ones. That is less than the 21% of the test before. Without `main` functions in Python the difference is 10%. Kurz is shorter in eight programs and slightly longer in two, sound shifts and bell ringing.

**Kurz takes 1.3 times as long as Rust,** averaged over the ten programs, and 1.2 times the memory. It is faster in swapping flats, about as fast in three others, and 2.9 times as slow in bell ringing, where the Kurz programs keep each row of bells as a text. Against Python it is 12 times as fast and takes 38% of the memory.

**The work on speed did not help these programs.** The same Kurz programs, built with the version of the test before, take the same time (four of the 30 are left out, because they use a form that is new). The memory is 18% lower. The programs that the work was measured on did become faster, so that gain did not carry over to new programs.

**The Kurz agents wrote 18% more in total** than the Python agents. Three of their 30 programs had a mistake at first, and the compiler found all three: twice a name that was used again for another kind of value, and once a range kept in a variable.

Tokens, times and memory of each program, averaged over the three agents:

| Program | Tokens Kurz | Tokens Python | ms Kurz | ms Rust | ms Python | MB Kurz | MB Rust |
|---|---|---|---|---|---|---|---|
| Odd dice | 490 | 501 | 25 | 22 | 530 | 5 | 5 |
| Sound shifts | 867 | 813 | 117 | 118 | 818 | 11 | 11 |
| Watershed | 875 | 1061 | 51 | 36 | 988 | 8 | 7 |
| Ballot count | 827 | 899 | 46 | 45 | 793 | 10 | 7 |
| Bell ringing | 548 | 539 | 383 | 133 | 1133 | 6 | 5 |
| Light through a lens | 783 | 836 | 25 | 18 | 419 | 5 | 5 |
| Knitting | 1226 | 1487 | 36 | 21 | 478 | 5 | 5 |
| Noisy line | 624 | 884 | 68 | 47 | 861 | 7 | 5 |
| Swapping flats | 810 | 970 | 40 | 63 | 629 | 9 | 8 |
| Pedigree | 972 | 1156 | 44 | 40 | 537 | 21 | 18 |

All 90 programs were right in the end. The Rust compiler was missing when the Rust agents first wanted to check, so they read their programs again and two of them changed a few lines before the first real check; this also makes the total of what they wrote larger. All agents are the same AI, and so is the one that wrote the tasks. Each time is the fastest of nine runs (two for Python), with starting included. The programs, the tasks and every check are in [strange_ten](strange_ten/README.md).

## Limits

- In the comparison of eight languages, one AI wrote all the programs, and it had also worked on Kurz itself.
- The programs run for a short time, so starting is a part of each time.
- The web, databases and dates, which are built into Kurz, are not in these programs.
- Everything was measured on one Windows computer with two cores.
