import heapq


def shortest(graph, start):
    distances = {}
    queue = [(0, start)]
    while queue:
        distance, node = heapq.heappop(queue)
        if node in distances:
            continue
        distances[node] = distance
        for next_node, cost in graph[node].items():
            heapq.heappush(queue, (distance + cost, next_node))
    return distances


graph = {"A": {"B": 4, "C": 1}, "B": {"D": 5}, "C": {"B": 2, "D": 8}, "D": {}}
for node, distance in sorted(shortest(graph, "A").items()):
    print(node, distance)
