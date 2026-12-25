from heapq import heapify, heappop, heappush
from itertools import count

SIZE = 220
SMOOTHINGS = 3


class Random:
    def __init__(self):
        self.seed = 42

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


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


def is_edge(cell):
    return any(position in (0, SIZE - 1) for position in cell)


def smooth(heights):
    result = {}
    for row, column in heights:
        block = [
            heights[r, c]
            for r in range(max(row - 1, 0), min(row + 2, SIZE))
            for c in range(max(column - 1, 0), min(column + 2, SIZE))
        ]
        result[row, column] = sum(block) // len(block)
    return result


def flood(heights):
    order = count()
    levels = {cell: height for cell, height in heights.items() if is_edge(cell)}
    queue = [(level, next(order), cell) for cell, level in levels.items()]
    heapify(queue)
    runs_to = {}
    visited = []
    while queue:
        level, _, cell = heappop(queue)
        visited.append(cell)
        for neighbour in neighbours(cell):
            if neighbour not in levels:
                levels[neighbour] = max(heights[neighbour], level)
                runs_to[neighbour] = cell
                heappush(queue, (levels[neighbour], next(order), neighbour))
    return levels, runs_to, visited


def measure_rivers(runs_to, visited):
    areas = dict.fromkeys(visited, 1)
    lengths = dict.fromkeys(visited, 0)
    for cell in reversed(visited):
        if cell in runs_to:
            target = runs_to[cell]
            areas[target] += areas[cell]
            lengths[target] = max(lengths[target], lengths[cell] + 1)
    return areas, lengths


def find_lakes(depths):
    lakes = []
    seen = set()
    for start, depth in depths.items():
        if depth == 0 or start in seen:
            continue
        seen.add(start)
        lake = [start]
        for cell in lake:
            for neighbour in neighbours(cell):
                if depths[neighbour] > 0 and neighbour not in seen:
                    seen.add(neighbour)
                    lake.append(neighbour)
        lakes.append((start, len(lake), sum(depths[cell] for cell in lake)))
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
    heights = {
        (row, column): random.next(10000)
        for row in range(SIZE)
        for column in range(SIZE)
    }
    for _ in range(SMOOTHINGS):
        heights = smooth(heights)
    print(f"lowest {min(heights.values())} highest {max(heights.values())}")

    levels, runs_to, visited = flood(heights)
    depths = {cell: levels[cell] - height for cell, height in heights.items()}
    lakes = find_lakes(depths)
    lake_cells = sum(cells for _, cells, _ in lakes)
    lake_water = sum(water for _, _, water in lakes)
    print(f"lakes: {len(lakes)} cells: {lake_cells} water: {lake_water}")
    for (row, column), cells, water in sorted(lakes, key=lambda lake: -lake[2])[:4]:
        print(f"lake at {row} {column}: {cells} cells, water {water}")

    areas, lengths = measure_rivers(runs_to, visited)
    edge = filter(is_edge, heights)
    for cell in sorted(edge, key=lambda cell: -areas[cell])[:4]:
        row, column = cell
        print(f"river to {row} {column}: area {areas[cell]}, length {lengths[cell]}")

    for row in range(70, 90):
        cells = [(row, column) for column in range(70, 120)]
        print("".join(symbol(depths[cell], areas[cell]) for cell in cells))


if __name__ == "__main__":
    main()
