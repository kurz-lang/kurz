# Kurz draft syntax (v0)

This is a design draft. No compiler exists yet, so `.kurz` files cannot be run.

## Core

```
total(price, quantity) = price * quantity      # one-line function

describe(age) =                                # block function: last value is returned
    if age >= 18: "adult"
    else: "child"

print "Hello {name}, you owe {amount:.2f}"     # interpolation and number formats
```

- Indentation marks blocks. `#` starts a comment.
- Types are inferred. Annotate with `name: Type` where needed; tools display public types.
- `=` creates or updates a variable, and its value can be returned.
- Lists are `[1, 2]`, tuples are `(1, 2)`, maps are `{a: 1}` with text keys. `{token}` means `{token: token}`.
- Maps keep insertion order. A missing key gives `none`.
- Lists count from 0. `1..5` includes 5; `1..<5` does not.
- `for x in xs:`, `for i, x in xs:`, `for key, value in map:`, `while test:`, `match value:`
- `x => x * 2` is a function value. Inside a call, `.age` is short for `x => x.age`, and `it` is the whole item.
- `return` leaves early. `a or b` uses `b` when `a` is `none` or false.
- A call used as a statement may drop its parentheses: `print x`.

## Models and state

```
model User:
    name: Text where .length > 0 else "name is required"
    age: Integer = 0
    birthday() = age += 1                      # methods see fields directly
```

Creating a model checks its rules. Models convert to and from JSON and database rows.

## Errors

```
fail "not enough stock"
try risky() else error: print "error: {error}"
```

## Tests and edits

```
test total(5, 3) == 15
update total(price, quantity) = price * quantity * 1.2
```

## Standard library used by the benchmark

- Lists: `where map sum sort group count take join last min any`, with `sort(key, desc)`
- Always available: files (`read`, `read_json`, `write_json`, `read_csv`, `files`), `args`, `print`
- Packs: `use web`, `use database`, `use crypto`
