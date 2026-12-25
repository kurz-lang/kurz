from collections import deque

SIZE = 301
EXTRA_OPENINGS = 2000
DIRECTIONS = ((-1, 0), (1, 0), (0, -1), (0, 1))


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_maze():
    random = RandomGenerator()
    is_open = [[False] * SIZE for _ in range(SIZE)]
    is_open[1][1] = True
    stack = [(1, 1)]
    while stack:
        row, column = stack[-1]
        choices = []
        for row_step, column_step in DIRECTIONS:
            new_row = row + 2 * row_step
            new_column = column + 2 * column_step
            if (
                0 < new_row < SIZE - 1
                and 0 < new_column < SIZE - 1
                and not is_open[new_row][new_column]
            ):
                choices.append((new_row, new_column))
        if not choices:
            stack.pop()
            continue
        new_row, new_column = choices[random.next(len(choices))]
        is_open[(row + new_row) // 2][(column + new_column) // 2] = True
        is_open[new_row][new_column] = True
        stack.append((new_row, new_column))

    for _ in range(EXTRA_OPENINGS):
        row = random.next(SIZE - 2) + 1
        column = random.next(SIZE - 2) + 1
        is_open[row][column] = True
    return is_open


def find_distances(is_open, start):
    distances = {start: 0}
    queue = deque([start])
    while queue:
        cell = queue.popleft()
        row, column = cell
        for row_step, column_step in DIRECTIONS:
            neighbour = (row + row_step, column + column_step)
            if is_open[neighbour[0]][neighbour[1]] and neighbour not in distances:
                distances[neighbour] = distances[cell] + 1
                queue.append(neighbour)
    return distances


def main():
    is_open = make_maze()
    distances = find_distances(is_open, (1, 1))
    greatest = max(distances.values())
    row, column = min(cell for cell, distance in distances.items() if distance == greatest)

    print(sum(map(sum, is_open)))
    print(distances[SIZE - 2, SIZE - 2])
    print(len(distances))
    print(greatest, row, column)


if __name__ == "__main__":
    main()
