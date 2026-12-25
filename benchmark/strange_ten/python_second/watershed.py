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
    result = []
    for row in range(SIZE):
        rows = heights[max(row - 1, 0):row + 2]
        new_row = []
        for column in range(SIZE):
            start = max(column - 1, 0)
            block = [height for line in rows for height in line[start:column + 2]]
            new_row.append(sum(block) // len(block))
        result.append(new_row)
    return result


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
    runs_to = {}
    queue = [(heights[cell], number, cell) for number, cell in enumerate(edge)]
    heapq.heapify(queue)
    while queue:
        level, _, cell = heapq.heappop(queue)
        for neighbour in neighbours(cell):
            if neighbour not in levels:
                new_level = max(heights[neighbour], level)
                heapq.heappush(queue, (new_level, len(levels), neighbour))
                levels[neighbour] = new_level
                runs_to[neighbour] = cell
    return levels, runs_to


def measure_rivers(cells, runs_to):
    areas = dict.fromkeys(cells, 1)
    lengths = dict.fromkeys(cells, 0)
    for cell, target in reversed(runs_to.items()):
        areas[target] += areas[cell]
        lengths[target] = max(lengths[target], lengths[cell] + 1)
    return areas, lengths


def find_lakes(depths):
    lakes = []
    seen = set()
    for cell, depth in depths.items():
        if depth == 0 or cell in seen:
            continue
        seen.add(cell)
        lake = [cell]
        for current in lake:
            for neighbour in neighbours(current):
                if depths[neighbour] > 0 and neighbour not in seen:
                    seen.add(neighbour)
                    lake.append(neighbour)
        lakes.append(Lake(cell, len(lake), sum(depths[member] for member in lake)))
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
    heights = {(r, c): height for r, row in enumerate(grid) for c, height in enumerate(row)}
    edge = [(r, c) for r, c in heights if r in (0, SIZE - 1) or c in (0, SIZE - 1)]

    levels, runs_to = flood(heights, edge)
    areas, lengths = measure_rivers(heights, runs_to)
    depths = {cell: levels[cell] - height for cell, height in heights.items()}
    lakes = find_lakes(depths)

    print(f"lowest {min(heights.values())} highest {max(heights.values())}")
    lake_cells = sum(lake.cells for lake in lakes)
    lake_water = sum(lake.water for lake in lakes)
    print(f"lakes: {len(lakes)} cells: {lake_cells} water: {lake_water}")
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
