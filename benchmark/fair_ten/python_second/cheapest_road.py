import heapq
import math
from itertools import pairwise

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


def find_road(costs, start, goal):
    distances = [math.inf] * len(costs)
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

    road = []
    cell = goal
    while cell is not None:
        road.append(cell)
        cell = previous[cell]
    road.reverse()
    return distances[goal], road, settled


def count_turns(road):
    directions = [after - before for before, after in pairwise(road)]
    return sum(first != second for first, second in pairwise(directions))


def main():
    costs = make_costs(SIZE * SIZE)
    cost, road, settled = find_road(costs, 0, SIZE * SIZE - 1)
    print("cost", cost)
    print("cells", len(road))
    print("turns", count_turns(road))
    print("settled", settled)


if __name__ == "__main__":
    main()
