from collections import Counter

SIZE = 6


def step(cells):
    counts = Counter(
        ((x + dx) % SIZE, (y + dy) % SIZE) for x, y in cells for dx in (-1, 0, 1) for dy in (-1, 0, 1)
    )
    return {cell for cell, count in counts.items() if count == 3 or (count == 4 and cell in cells)}


cells = {(1, 0), (2, 1), (0, 2), (1, 2), (2, 2)}
for _ in range(4):
    cells = step(cells)
for y in range(SIZE):
    print("".join("#" if (x, y) in cells else "." for x in range(SIZE)))
