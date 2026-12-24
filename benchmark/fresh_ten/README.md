# Ten fresh programs in eight languages

Ten programs that were not in this repository before, from 15 to about 160 lines in Kurz, each in Kurz, C, Rust, Go, Nim, JavaScript, Python and Lua.
Every language has the same algorithm, input and output, in its normal style, and may use its own standard library.
Kurz was written without its documentation, only from the compiler's messages. All 80 programs print the same as `expected.txt`.

Measured on 2026-12-24 on Windows 11, plugged in. Best of 5 runs, start of the program included; for the other languages the best of two
such measurements on that day (Python and Lua: 4 runs in all).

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

Memory is the middle one of the ten. More tables are in [the overview](../README.md#ten-programs-in-eight-languages).

GCC 16.2 -O2, Rust 1.100.1 -O, Go 1.27.5, Nim 2.4.4 -d:release, Node 24.18.1, Python 3.14.6, Lua 5.4.9 (not LuaJIT).
Mojo is missing: it has no Windows version.

Found on the way: `out += "a"` copied the whole text each time, so 120,000 letters took 5 seconds. Kurz now writes behind the text
where it can, which takes 0.03 seconds. `look_and_say` and `huffman` use `parts.add(...)` with `parts.join("")`, like Python and Lua here.

`python measure.py BIN_FOLDER LUA_EXE OUT.json 5 2` runs the built programs, named `task.kurz.exe`, `task.c.exe`, `task.rs.exe` and so on;
`python report.py OUT.json` shows the tables, and `python count.py` counts tokens.
