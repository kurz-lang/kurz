type Graph = Record<string, Record<string, number>>;

function shortest(graph: Graph, start: string): Record<string, number> {
  const distances: Record<string, number> = {};
  const queue: [number, string][] = [[0, start]];
  while (queue.length) {
    queue.sort((a, b) => b[0] - a[0]);
    const [distance, node] = queue.pop()!;
    if (node in distances) continue;
    distances[node] = distance;
    for (const [next, cost] of Object.entries(graph[node])) queue.push([distance + cost, next]);
  }
  return distances;
}

const graph: Graph = { A: { B: 4, C: 1 }, B: { D: 5 }, C: { B: 2, D: 8 }, D: {} };
const distances = shortest(graph, "A");
for (const node of Object.keys(distances).sort()) console.log(node, distances[node]);
