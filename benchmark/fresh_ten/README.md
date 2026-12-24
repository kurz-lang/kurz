# Ten fresh programs in eight languages

Ten programs that were not in this repository before, from 15 to about 160 lines in Kurz, each in Kurz, C, Rust, Go, Nim, JavaScript, Python and Lua.
Every language has the same algorithm, input and output, in its normal style, and may use its own standard library.
Kurz was written without its documentation, only from the compiler's messages. All 80 programs print the same as `expected.txt`.

Measured on 2026-12-24 on Windows 11, **on battery**, so the times are higher than on mains; compare them with each other only.
Best of 5 runs (Python and Lua: 2), start of the program included.

| All ten together | Kurz | C | Rust | Go | Nim | JavaScript | Python | Lua |
|---|---|---|---|---|---|---|---|---|
| Tokens (o200k) | 5,536 | 9,194 | 7,105 | 6,692 | 5,437 | 6,077 | 5,113 | 7,033 |
| Time, seconds | 1.92 | 1.67 | 2.47 | 1.78 | 2.05 | 4.94 | 31.4 | 18.2 |
| Time against C, geometric mean | 1.79 | 1.00 | 1.74 | 1.66 | 1.83 | 4.37 | 23.6 | 17.5 |
| Most memory, MB, added up | 183 | 114 | 133 | 194 | 224 | 856 | 274 | 289 |

GCC 16.2 -O2, Rust 1.100.1 -O, Go 1.27.5, Nim 2.4.4 -d:release, Node 24.18.1, Python 3.14.6, Lua 5.4.9 (not LuaJIT).
Mojo is missing: it has no Windows version.

Found on the way: `out += "a"` copies the whole text each time, so long texts take quadratic time: 120,000 letters took 5 seconds,
and `parts.add(...)` with `parts.join("")` 0.2 seconds. `look_and_say` and `huffman` use the second form, like Python and Lua here.

`python measure.py BIN_FOLDER LUA_EXE OUT.json 5 2` runs the built programs, named `task.kurz.exe`, `task.c.exe`, `task.rs.exe` and so on;
`python report.py OUT.json` shows the tables, and `python count.py` counts tokens.
