from collections import deque

SIZE = 301
EXTRA_OPENINGS = 2000
START = (1, 1)
GOAL = (299, 299)
DIRECTIONS = [(-1, 0), (1, 0), (0, -1), (0, 1)]


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_maze(random):
    is_open = [[False] * SIZE for _ in range(SIZE)]
    is_open[START[0]][START[1]] = True
    stack = [START]
    while stack:
        row, column = stack[-1]
        choices = [
            (down, right)
            for down, right in DIRECTIONS
            if 0 < row + 2 * down < SIZE - 1
            and 0 < column + 2 * right < SIZE - 1
            and not is_open[row + 2 * down][column + 2 * right]
        ]
        if not choices:
            stack.pop()
            continue
        down, right = choices[random.next(len(choices))]
        is_open[row + down][column + right] = True
        is_open[row + 2 * down][column + 2 * right] = True
        stack.append((row + 2 * down, column + 2 * right))

    for _ in range(EXTRA_OPENINGS):
        row = random.next(299) + 1
        column = random.next(299) + 1
        is_open[row][column] = True
    return is_open


def find_distances(is_open, start):
    distances = {start: 0}
    queue = deque([start])
    while queue:
        row, column = cell = queue.popleft()
        for down, right in DIRECTIONS:
            neighbour = (row + down, column + right)
            if is_open[neighbour[0]][neighbour[1]] and neighbour not in distances:
                distances[neighbour] = distances[cell] + 1
                queue.append(neighbour)
    return distances


def main():
    is_open = make_maze(Random())
    distances = find_distances(is_open, START)
    greatest = max(distances.values())
    row, column = min(cell for cell, distance in distances.items() if distance == greatest)

    print(sum(map(sum, is_open)))
    print(distances[GOAL])
    print(len(distances))
    print(greatest, row, column)


if __name__ == "__main__":
    main()
