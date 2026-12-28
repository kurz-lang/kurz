# Plan: low-level details in `{}`

Status: a plan. Nothing here is built, and every name can still change.

**The rule:** without `{}`, Kurz manages everything, as today. With `{}`, Kurz does exactly what stands in it.

```
age: int{8} = 5                          # kept in 8 bits
samples: [int{16}] = []                  # 2 bytes for each number instead of 8

model Pixel{packed}:                     # 3 bytes, no space between the fields
    red: int{8, unsigned}
    green: int{8, unsigned}
    blue: int{8, unsigned}

p: int{pointer} = reserve(10)            # raw memory for 10 ints
p[0] = 42
free(p)
```

## Rules for all of it

1. `{}` stands directly after a type or a model's name, nowhere else. Both places are errors today, so no old program changes.
2. It only describes. Actions are functions: `reserve`, `free`. A program's own function with such a name wins.
3. Only the words below are allowed. An unknown word or a wrong combination is an error, never ignored.
4. A program without `{}` must give the same LLVM code as before. This is tested, so normal programs cannot get slower.

## The words

| Step | Word | Goes with | Meaning |
|---|---|---|---|
| 1 | `8` `16` `32` | int | kept in that many bits |
| 1 | `unsigned` | a size | from 0, without minus: `int{8, unsigned}` is 0 to 255 |
| 1 | `32` | float | kept in 32 bits, less exact |
| 2 | `packed` | model | fields in the order written, without gaps |
| 2 | `c` | model | fields placed as C does, for C libraries and the system |
| 3 | `pointer` | numbers, bool, packed and c models | an address; `p[i]` reads and writes, `p + 1` is the next item, `nothing` is no address |
| 4 | `fixed 100` | a list of numbers | always 100 items, no reserving |
| 4 | `volatile` | pointer | every read and write really happens, for hardware |
| 4 | `atomic` | int, bool | safe to change from several threads |
| 5 | pointers to functions, system functions without a C file, `manual` | | each needs its own plan first |

Not planned: programs without the runtime. Texts, lists and maps need it.

## How it behaves

- **Sizes:** reading gives a normal int or float, and all calculations stay as they are. Only storing checks the size: 200 in an `int{8}` stops the program with "the number is too large", as Kurz does today. To cut a number off on purpose: `x & 0xFF`. A single variable saves no memory; lists and packed models do.
- **Packed and c models** hold only numbers, bools, pointers and other such models. A text, list or normal model in them is an error, because Kurz has to look after those itself.
- **Pointers are not checked.** A wrong one can crash the program or damage its data. So a function that takes or gives back a pointer must write `{pointer}`, and `kurz check` lists the places that use them. Kurz never frees what `reserve` gave.
- **No address of a normal variable, text, map or model.** Kurz may move or free them.

## Steps

Each step is a branch of its own, with tests on Windows, Linux, Mac and in the browser, and a report of speed, memory and drawbacks. Each is useful alone, so we can stop after any of them.

- **Step 1 is good if** a list of `int{8}` takes about an eighth of the memory and is not slower than a normal list in the test programs.
- **Step 3 is good if** pointer loops are within 10% of the same loops in C.
- **After step 3, the test:** the linker (C today) written in Kurz has to give the same files, byte for byte, without slower builds.

## To decide before the step begins

1. **Step 2:** normal models are shared. Is a packed model that is taken out of a list shared too, or a copy? Proposal: a copy, while `pixels[0].red = 5` changes the list. This is the only place where a model behaves differently.
2. **Step 3:** may a pointer point into a list of numbers? Proposal: yes, `address(items)`, valid only until the list changes its length or is gone.
3. **Step 1:** C blocks already say `[byte]` for `uint8_t *`. Proposal: keep it there only, and do not add a second name for `int{8, unsigned}`.

## Drawbacks

- The language gets bigger: more to learn, document and keep working on every system.
- `{8}` is harmless and `{pointer}` is not, but they look alike.
- `{}` is also used for maps and for values in texts.
