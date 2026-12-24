import heapq


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 16807 % 2147483647
        return self.state % limit


def make_maze(size, numbers):
    """Walls are 0. Other places cost 1 to 9 to enter."""
    costs = [[0] * size for _ in range(size)]
    costs[1][1] = 1
    stack = [(1, 1)]
    while stack:
        y, x = stack[-1]
        options = []
        for dy, dx in ((-2, 0), (0, 2), (2, 0), (0, -2)):
            if 0 < y + dy < size and 0 < x + dx < size and not costs[y + dy][x + dx]:
                options.append((dy, dx))
        if not options:
            stack.pop()
            continue
        dy, dx = options[numbers.below(len(options))]
        costs[y + dy // 2][x + dx // 2] = numbers.below(9) + 1
        costs[y + dy][x + dx] = numbers.below(9) + 1
        stack.append((y + dy, x + dx))
    for _ in range(size * 2):  # more than one way
        y, x = numbers.below(size - 2) + 1, numbers.below(size - 2) + 1
        if not costs[y][x]:
            costs[y][x] = 5
    return costs


def shortest(costs, start, goal):
    distances = {start: 0}
    came_from = {}
    waiting = [(0, start)]
    while waiting:
        distance, place = heapq.heappop(waiting)
        if place == goal:
            break
        if distance > distances[place]:
            continue
        y, x = place
        for near in ((y - 1, x), (y, x + 1), (y + 1, x), (y, x - 1)):
            cost = costs[near[0]][near[1]]
            if cost and distance + cost < distances.get(near, 10**9):
                distances[near] = distance + cost
                came_from[near] = place
                heapq.heappush(waiting, (distance + cost, near))
    path = [goal]
    while path[-1] != start:
        path.append(came_from[path[-1]])
    return distances[goal], path


costs = make_maze(21, Random(5))
distance, path = shortest(costs, (1, 1), (19, 19))
for y, row in enumerate(costs):
    print("".join("*" if (y, x) in path else "." if cost else "#" for x, cost in enumerate(row)))
print(f"distance {distance}, {len(path)} steps")
costs = make_maze(401, Random(9))
distance, path = shortest(costs, (1, 1), (399, 399))
print(f"distance {distance}, {len(path)} steps")
