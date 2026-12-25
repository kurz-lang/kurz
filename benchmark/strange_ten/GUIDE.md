# Kurz

> A compiled language that looks like Python but is not: use only what is here. JSON, databases and web servers: llms-web.txt. Everything, also programs that fill the terminal: llms-full.txt

```kurz
model Item(name, price, count = 1):              # types are worked out; no functions: no colon
    total() = price * count                      # fields by name, no self

items := [Item("tea", 2.5, 4), Item("cake", 6)]
for i, item in items: print("{i + 1}. {item.name:<8}{item.total():>7.2f}")
print(items.where(it.price > 2 and it.count == 1).map(.name))    # it is each item; .name means x => x.name
best := items.max(.total())                      # gives the item
if best.total() > 20: print(best.name)
elif items: print("cheap")
counts := {}
for word in "a b a".split(): counts[word] += 1   # a new key starts at 0, or empty: groups[key].add(x)
for word, count in counts: print(word, count)

model Shape:                                     # one of several kinds; simple ones: model Light: Red, Green
    Circle(radius)
    Box(width, height)
    Empty

area(shape) =                                    # the last value is the result; return ends early
    match shape:
        Circle(r): PI * r * r
        Box(w, h): w * h
        Empty: 0.0

if Box(2, 3) is Box: print(area(Box(2, 3)))
```

- `x := 5` makes a variable, `x = 6` changes it, `TAX :: 0.2` is a constant. Write no types: they are worked out, also for inputs, results, recursion and empty lists (`found := []`), and never change. If you want one after all: `half(x: float): float = x / 2`; the others are int, bool, text, `[int]`, `{text: int}` and models.
- Text: only `"..."`, or `"""..."""` when it holds quotes, both also over several lines, with values inside: `"{a} {b:.2f} {n:02}"`, `\{` for a bracket. Parts: `s[2..]`, `s[..<3]`, `items[-1]`.
- `while`, `break`, `continue`, `and or not` are as in Python. `/` gives float, `//` rounds down. `1..10` includes 10, `1..<10` does not, `10..0 by -2`, `(1..5).map(it * it)`, a grid: `(1..9).map([0] * 9)`. With positions: `items.map((i, x) => i * x)`. `0 <= x < n` works.
- `size := if n > 9: "big" else: "small"`. Empty text, lists and maps are false. `match n:` also takes `1, 2:`, `3..9:`, `"a":` and `else:`, each on a line of its own, so not inside brackets.
- Functions change the main program's variables with `=`; `:=` makes their own. Lists, maps and models are shared (`.copy()`); `==` compares what they hold.
- `Item("tea", count = 3)`, `(a, b) => a + b`. Tuples: `return low, high` (always with `return`), `low, high := f(x)`, `pair[0]`, `for (a, b) in pairs:`, `for i, (a, b) in pairs:`, `for (a, b) in zip(xs, ys):`; they sort by the first value, then the next; with names: `(name = "Ana", age = 30)`. Only models can be missing: `model Item(name, next = nothing)`, with a type `next: Item = nothing`, then `if item.next: ...`. `tokens[pos++]` works inside `[ ]`.
- `try: ... catch problem: ...`, `x := try: int(s) catch: 0`, `fail("why")`, `check(test, "why")`, `exit(0)`. `test "adds": check(add(2, 3) == 5)` runs with `kurz test f.kurz`.

Built in:

- Text: `.length .has .starts_with .ends_with .find .replace .trim .lower .upper .split(",") .split() .before("=") .after("=") .lines() .characters() .reverse() .code() .is_digit() .is_letter() .is_space()`; patterns: `.find_all("\d+") .match("(\w+)=(\d+)")` (a list of the groups, empty if none) `.matches("\w+")` (all of it) `.replace_all(" +", " ")`; `for [key, value] in s.find_all("(\w+)=(\d+)")`; `int("4") float("2.5") text(4) char(65) "-" * 5`
- Lists: `.length .add .add_all .insert(i, x) .pop() .pop(i) .find .join(", ") .reverse() .copy() .map .where .any .all .sum .sort .min .max .average .top(3) .count(it > 2) .group(.city) .by(.id) .unique() .flat() .chunks(3)`, `.sort(-it.age, it.name)` gives a new list, `.sum(it.price * it.count)`, `.min(.age)`, `[0] * 8`, `.heap_push(x) .heap_pop()` (smallest first), `x in items`, `a + b`, `print(*items)`.
- Maps: `{name = "Ana", "full name" = "Ana K", (key) = "Bo"}`, `ages.Ana`, `ages[name]` (stops if missing), `.get(key, other) .remove(key) .keys() .values() .sort()`, `key in ages`. `seen.add(key)` makes a set. Keys are text, int or tuples (`cells[(row, column)] = 1`, `if (row, column) in cells:`), in the order added.
- `ask("Name? ") arguments() random(1, 6) min max sqrt power abs round(x, 2) floor ceil PI`, `read(path) write(path, text) append(path, text) file_exists(path)`, `now() today() parse_time("2026-12-21")` with `.year .add_days(30) .days_until(t) .date()`.

Not in Kurz: `def class import range() len() str() None '...' f"..."`, `[x for x in y]`, `{"key": 1}`.
