ROWS = 100
COLUMNS = 120
GENERATIONS = 150
REPORT_INTERVAL = 50


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def next_generation(grid):
    new_grid = []
    for row, cells in enumerate(grid):
        above = grid[row - 1]
        below = grid[(row + 1) % ROWS]
        column_sums = [sum(column) for column in zip(above, cells, below)]
        new_row = []
        for column, alive in enumerate(cells):
            neighbours = (
                column_sums[column - 1]
                + column_sums[column]
                + column_sums[(column + 1) % COLUMNS]
                - alive
            )
            new_row.append(int(neighbours == 3 or (alive and neighbours == 2)))
        new_grid.append(new_row)
    return new_grid


def count_alive(grid):
    return sum(map(sum, grid))


def main():
    random = RandomGenerator()
    grid = [[int(random.next(3) == 0) for _ in range(COLUMNS)] for _ in range(ROWS)]
    print(count_alive(grid))
    for generation in range(1, GENERATIONS + 1):
        grid = next_generation(grid)
        if generation % REPORT_INTERVAL == 0:
            print(count_alive(grid))
    for row in grid[:5]:
        print("".join("#" if alive else "." for alive in row[:40]))


if __name__ == "__main__":
    main()
