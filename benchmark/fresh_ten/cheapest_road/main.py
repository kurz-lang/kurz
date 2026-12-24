import heapq

SIZE = 700
CELLS = SIZE * SIZE

def make_costs():
    seed = 42
    costs = []
    for _ in range(CELLS):
        seed = (seed * 3877 + 29573) % 139968
        costs.append(1 + seed % 9)
    return costs

def neighbours(cell):
    row, col = divmod(cell, SIZE)
    if row > 0:
        yield cell - SIZE
    if row < SIZE - 1:
        yield cell + SIZE
    if col > 0:
        yield cell - 1
    if col < SIZE - 1:
        yield cell + 1

def find_road(costs):
    distance = [-1] * CELLS
    previous = [-1] * CELLS
    distance[0] = costs[0]
    heap = [(costs[0], 0)]
    settled = 0
    while heap:
        dist, cell = heapq.heappop(heap)
        if dist > distance[cell]:
            continue
        settled += 1
        if cell == CELLS - 1:
            break
        for other in neighbours(cell):
            new = dist + costs[other]
            if distance[other] == -1 or new < distance[other]:
                distance[other] = new
                previous[other] = cell
                heapq.heappush(heap, (new, other))
    return distance, previous, settled

distance, previous, settled = find_road(make_costs())
length = 0
turns = 0
last_move = 0
cell = CELLS - 1
while cell != -1:
    length += 1
    move = cell - previous[cell]
    if previous[cell] != -1:
        if last_move not in (0, move):
            turns += 1
        last_move = move
    cell = previous[cell]
print("cost", distance[CELLS - 1])
print("cells", length)
print("turns", turns)
print("settled", settled)
