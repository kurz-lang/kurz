ROWS = 100
COLUMNS = 120
GENERATIONS = 150


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def next_row(above, row, below):
    result = []
    for column, alive in enumerate(row):
        left = column - 1
        right = (column + 1) % COLUMNS
        neighbours = (
            above[left] + above[column] + above[right]
            + row[left] + row[right]
            + below[left] + below[column] + below[right]
        )
        result.append(neighbours == 3 or (alive and neighbours == 2))
    return result


def next_generation(grid):
    return [
        next_row(grid[row - 1], grid[row], grid[(row + 1) % ROWS])
        for row in range(ROWS)
    ]


def count_living(grid):
    return sum(map(sum, grid))


def main():
    random = Random()
    grid = [[random.next(3) == 0 for _ in range(COLUMNS)] for _ in range(ROWS)]
    print(count_living(grid))
    for generation in range(1, GENERATIONS + 1):
        grid = next_generation(grid)
        if generation % 50 == 0:
            print(count_living(grid))
    for row in grid[:5]:
        print("".join("#" if alive else "." for alive in row[:40]))


if __name__ == "__main__":
    main()
