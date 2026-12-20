package main

import (
	"container/heap"
	"fmt"
	"maps"
	"slices"
)

type Graph map[string]map[string]int

type Step struct {
	distance int
	node     string
}

type Queue []Step

func (q Queue) Len() int           { return len(q) }
func (q Queue) Less(i, j int) bool { return q[i].distance < q[j].distance }
func (q Queue) Swap(i, j int)      { q[i], q[j] = q[j], q[i] }
func (q *Queue) Push(x any)        { *q = append(*q, x.(Step)) }
func (q *Queue) Pop() any {
	last := (*q)[len(*q)-1]
	*q = (*q)[:len(*q)-1]
	return last
}

func shortest(graph Graph, start string) map[string]int {
	distances := map[string]int{}
	queue := &Queue{{0, start}}
	for queue.Len() > 0 {
		step := heap.Pop(queue).(Step)
		if _, done := distances[step.node]; done {
			continue
		}
		distances[step.node] = step.distance
		for next, cost := range graph[step.node] {
			heap.Push(queue, Step{step.distance + cost, next})
		}
	}
	return distances
}

func main() {
	graph := Graph{"A": {"B": 4, "C": 1}, "B": {"D": 5}, "C": {"B": 2, "D": 8}, "D": {}}
	distances := shortest(graph, "A")
	for _, node := range slices.Sorted(maps.Keys(distances)) {
		fmt.Println(node, distances[node])
	}
}
