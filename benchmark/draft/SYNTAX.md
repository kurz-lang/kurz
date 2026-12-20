# AIPL draft syntax (v1)

This is a design draft. No compiler exists yet, so `.aipl` files cannot be run.

## Core

```
total(price, quantity) = price * quantity      # one-line function

describe(age) =                                # block function: last value is returned
    if age >= 18: "adult"
    else: "child"

print "Hello {name}", amount:.2f               # values are joined by spaces; :.2f formats a number
```

- Indentation marks blocks. `#` starts a comment.
- Types are inferred. Annotate with `name: Type` where needed; tools display public types.
- `=` creates or updates a variable, and its value can be returned or tested: `while line = next_line():`
- Lists are `[1, 2]`, tuples are `(1, 2)`, maps are `{a: 1}` with text keys. `{token}` means `{token: token}`.
- Maps keep insertion order. A missing key gives `none`, or 0 in `Counts()`.
- Lists count from 0. `1..5` includes 5; `1..<5` does not; `0..50 by 5` steps.
- `for x in xs:`, `for i, x in xs:`, `for key, value in map:`, `for x in xs where test:`, `repeat 3:`, `while test:`
- Looping over a queue takes items out until it is empty.
- `a if test else b` picks a value. `a or b` uses `b` when `a` is `none` or false.
- `x => x * 2` is a function value. Inside a call, `.age` is short for `x => x.age`, and `it` is the whole item.
- `return` leaves early. A call used as a statement may drop its parentheses: `cache.put "a", 1`

## Models

```
model User(name: Text not empty, age: Integer 0..150, email: Text has "@", admin = false)

model Account(balance: Decimal = 0):
    deposit(amount) = balance += amount        # methods see fields directly
```

Creating a model checks its rules: `>= 0`, `0..150`, `not empty`, `has "@"`, `length >= 8`.
Standard messages are "name is required", "age must be at least 0" and "email must contain @".
Models convert to and from JSON and database rows.

## Errors

```
fail "not enough stock"
try risky() else print "error:", error         # without else, a failed try gives none
```

## Tests and edits

```
test total(5, 3) == 15
update total(price, quantity) = price * quantity * 1.2
```

## Standard library

- Lists: `map where each sum count group sort join take last min max any all average dot columns`
- `last(3)` gives each item with up to two before it. `next()` and `next_if(a, b)` take from the front.
- Maps: `keys values sort remove remove_first`, and `top(n)` for the largest values first, ties by key
- Text: `lines words lower find_all match`
- Files: `read read_json write_json read_csv files`. `read_json(path, [Model])` gives `valid` items and
  `errors` with row numbers. `saved(path, [Model])` is a list that is stored after every change.
- `command name(inputs) = ...` defines a command-line command; usage messages are automatic.
- `use web`: `get post delete serve fetch`, responses `created not_found conflict unauthorized no_content`
- `use database`: `database(path, Models)`, then `db.users`, `db.users[id]`, `db.add(user)`
- `use crypto`: `sha256 hash_password check_password random_token`
- `use game`: `grid(text)`, `cells.map((cell, x, y) => ...)`, `cells.around(x, y, wrap)`
