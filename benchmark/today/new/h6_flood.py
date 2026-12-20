grid = ["..#..", ".##..", "#...#", "..##."]
seen = set()


def fill(x, y):
    if not (0 <= y < len(grid) and 0 <= x < len(grid[0])):
        return 0
    if grid[y][x] == "#" or (x, y) in seen:
        return 0
    seen.add((x, y))
    return 1 + fill(x + 1, y) + fill(x - 1, y) + fill(x, y + 1) + fill(x, y - 1)


sizes = [fill(x, y) for y in range(len(grid)) for x in range(len(grid[0]))]
print(sorted([size for size in sizes if size], reverse=True))
