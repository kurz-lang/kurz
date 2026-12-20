import std/[algorithm, heapqueue, sequtils, tables]

type Graph = Table[string, Table[string, int]]

proc shortest(graph: Graph, start: string): Table[string, int] =
  var queue = [(0, start)].toHeapQueue
  while queue.len > 0:
    let (distance, node) = queue.pop()
    if node in result: continue
    result[node] = distance
    for next, cost in graph[node]: queue.push (distance + cost, next)

let graph = {
  "A": {"B": 4, "C": 1}.toTable,
  "B": {"D": 5}.toTable,
  "C": {"B": 2, "D": 8}.toTable,
  "D": initTable[string, int](),
}.toTable
for (node, distance) in toSeq(shortest(graph, "A").pairs).sorted:
  echo node, " ", distance
