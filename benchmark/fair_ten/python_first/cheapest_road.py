import heapq
from itertools import pairwise
from math import inf

SIZE = 700


def make_costs(count):
    seed = 42
    costs = []
    for _ in range(count):
        seed = (seed * 3877 + 29573) % 139968
        costs.append(1 + seed % 9)
    return costs


def neighbours(cell):
    row, column = divmod(cell, SIZE)
    if row > 0:
        yield cell - SIZE
    if row < SIZE - 1:
        yield cell + SIZE
    if column > 0:
        yield cell - 1
    if column < SIZE - 1:
        yield cell + 1


def find_distances(costs, start, goal):
    distances = [inf] * len(costs)
    previous = [None] * len(costs)
    distances[start] = costs[start]
    queue = [(costs[start], start)]
    settled = 0
    while queue:
        distance, cell = heapq.heappop(queue)
        if distance > distances[cell]:
            continue
        settled += 1
        if cell == goal:
            break
        for neighbour in neighbours(cell):
            new_distance = distance + costs[neighbour]
            if new_distance < distances[neighbour]:
                distances[neighbour] = new_distance
                previous[neighbour] = cell
                heapq.heappush(queue, (new_distance, neighbour))
    return distances[goal], previous, settled


def trace_path(previous, goal):
    path = []
    cell = goal
    while cell is not None:
        path.append(cell)
        cell = previous[cell]
    return path[::-1]


def count_turns(path):
    moves = [after - before for before, after in pairwise(path)]
    return sum(first != second for first, second in pairwise(moves))


def main():
    costs = make_costs(SIZE * SIZE)
    goal = len(costs) - 1
    cost, previous, settled = find_distances(costs, 0, goal)
    path = trace_path(previous, goal)
    print("cost", cost)
    print("cells", len(path))
    print("turns", count_turns(path))
    print("settled", settled)


if __name__ == "__main__":
    main()
