# Benchmarks

How Kurz compares with other languages in tokens, speed and memory. Every program runs, and gives the same answers in each language. Everything was measured on 24 December 2026.

The programs are in [fresh_ten](fresh_ten/README.md), which also says how to run them again. The other folders have programs from earlier studies, whose results are no longer shown.

## Ten programs in eight languages

An AI wrote the same ten programs in each language, in its usual style and with only what comes with it. It did not get the Kurz guide or any documentation, only the compiler and its messages. So the Kurz programs do not use its newest forms, such as tuples and models without types. Nim and Go are the languages closest to Kurz.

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

## Limits

- One AI wrote all the programs in every language, and it had also worked on Kurz itself.
- The programs run for a short time, so starting is a part of each time.
- The web, databases and dates, which are built into Kurz, are not in these programs.
- Everything was measured on one Windows computer with two cores.
