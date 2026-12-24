import re

GRID = """S..#....
.#.#.##.
.#...#..
.####.#.
......#E"""
rows = GRID.split("\n")


def find(letter):
    for y, row in enumerate(rows):
        if letter in row:
            return row.index(letter), y


def shortest(start, goal):
    seen = set()
    queue = [(start, "")]
    while queue:
        (x, y), path = queue.pop(0)
        if (x, y) == goal:
            return path
        for name, dx, dy in [("R", 1, 0), ("D", 0, 1), ("L", -1, 0), ("U", 0, -1)]:
            a, b = x + dx, y + dy
            if 0 <= b < len(rows) and 0 <= a < len(rows[0]) and rows[b][a] != "#" and (a, b) not in seen:
                seen.add((a, b))
                queue.append(((a, b), path + name))
    return ""


path = shortest(find("S"), find("E"))
print(path, len(path))
print(" ".join(f"{len(x)}{x[0]}" for x in re.findall(r"R+|D+|L+|U+", path)))
