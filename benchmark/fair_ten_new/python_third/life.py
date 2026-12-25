ROWS = 100
COLUMNS = 120
GENERATIONS = 150


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def next_generation(grid):
    result = []
    for row, cells in enumerate(grid):
        above = grid[row - 1]
        below = grid[(row + 1) % ROWS]
        column_sums = [sum(column) for column in zip(above, cells, below)]
        new_cells = []
        for column, alive in enumerate(cells):
            neighbours = (
                column_sums[column - 1]
                + column_sums[column]
                + column_sums[(column + 1) % COLUMNS]
                - alive
            )
            new_cells.append(neighbours == 3 or (alive and neighbours == 2))
        result.append(new_cells)
    return result


def count_alive(grid):
    return sum(map(sum, grid))


def main():
    random = Random()
    grid = [[random.next(3) == 0 for _ in range(COLUMNS)] for _ in range(ROWS)]
    print(count_alive(grid))

    for generation in range(1, GENERATIONS + 1):
        grid = next_generation(grid)
        if generation % 50 == 0:
            print(count_alive(grid))

    for cells in grid[:5]:
        print("".join("#" if alive else "." for alive in cells[:40]))


if __name__ == "__main__":
    main()
