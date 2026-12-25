import heapq
from dataclasses import dataclass

SIZE = 220
SMOOTHINGS = 3


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass
class Lake:
    first_cell: tuple[int, int]
    cells: int
    water: int


def smooth(heights):
    def average_around(row, column):
        values = [
            value
            for line in heights[max(row - 1, 0) : row + 2]
            for value in line[max(column - 1, 0) : column + 2]
        ]
        return sum(values) // len(values)

    return [[average_around(row, column) for column in range(SIZE)] for row in range(SIZE)]


def neighbours(cell):
    row, column = cell
    if row > 0:
        yield row - 1, column
    if row < SIZE - 1:
        yield row + 1, column
    if column > 0:
        yield row, column - 1
    if column < SIZE - 1:
        yield row, column + 1


def flood(heights, edge):
    levels = {cell: heights[cell] for cell in edge}
    queue = [(heights[cell], order, cell) for order, cell in enumerate(edge)]
    heapq.heapify(queue)
    runs_to = {}
    taken = []
    while queue:
        level, _, cell = heapq.heappop(queue)
        taken.append(cell)
        for neighbour in neighbours(cell):
            if neighbour not in levels:
                levels[neighbour] = max(heights[neighbour], level)
                runs_to[neighbour] = cell
                heapq.heappush(queue, (levels[neighbour], len(levels), neighbour))
    return levels, runs_to, taken


def measure_rivers(runs_to, taken):
    areas = dict.fromkeys(taken, 1)
    lengths = dict.fromkeys(taken, 0)
    for cell in reversed(taken):
        if cell in runs_to:
            target = runs_to[cell]
            areas[target] += areas[cell]
            lengths[target] = max(lengths[target], lengths[cell] + 1)
    return areas, lengths


def find_lakes(depths):
    lakes = []
    seen = set()
    for first_cell, depth in depths.items():
        if depth == 0 or first_cell in seen:
            continue
        seen.add(first_cell)
        lake = Lake(first_cell, 0, 0)
        stack = [first_cell]
        while stack:
            cell = stack.pop()
            lake.cells += 1
            lake.water += depths[cell]
            for neighbour in neighbours(cell):
                if depths[neighbour] > 0 and neighbour not in seen:
                    seen.add(neighbour)
                    stack.append(neighbour)
        lakes.append(lake)
    return lakes


def symbol(depth, area):
    if depth > 0:
        return "~"
    if area >= 100:
        return "#"
    if area >= 10:
        return "+"
    return "."


def main():
    random = Random()
    grid = [[random.next(10000) for _ in range(SIZE)] for _ in range(SIZE)]
    for _ in range(SMOOTHINGS):
        grid = smooth(grid)
    heights = {
        (row, column): height
        for row, line in enumerate(grid)
        for column, height in enumerate(line)
    }
    last = SIZE - 1
    edge = [cell for cell in heights if cell[0] in (0, last) or cell[1] in (0, last)]

    levels, runs_to, taken = flood(heights, edge)
    areas, lengths = measure_rivers(runs_to, taken)
    depths = {cell: levels[cell] - height for cell, height in heights.items()}
    lakes = find_lakes(depths)

    print(f"lowest {min(heights.values())} highest {max(heights.values())}")
    cells = sum(lake.cells for lake in lakes)
    water = sum(lake.water for lake in lakes)
    print(f"lakes: {len(lakes)} cells: {cells} water: {water}")
    for lake in sorted(lakes, key=lambda lake: -lake.water)[:4]:
        row, column = lake.first_cell
        print(f"lake at {row} {column}: {lake.cells} cells, water {lake.water}")
    for cell in sorted(edge, key=lambda cell: -areas[cell])[:4]:
        row, column = cell
        print(f"river to {row} {column}: area {areas[cell]}, length {lengths[cell]}")
    for row in range(70, 90):
        print("".join(symbol(depths[row, column], areas[row, column]) for column in range(70, 120)))


if __name__ == "__main__":
    main()
