package main

import (
	"container/heap"
	"fmt"
)

const (
	size  = 700
	cells = size * size
)

type Item struct{ dist, cell int }

type Heap []Item

func (h Heap) Len() int { return len(h) }
func (h Heap) Less(i, j int) bool {
	if h[i].dist != h[j].dist {
		return h[i].dist < h[j].dist
	}
	return h[i].cell < h[j].cell
}
func (h Heap) Swap(i, j int) { h[i], h[j] = h[j], h[i] }
func (h *Heap) Push(x any)   { *h = append(*h, x.(Item)) }
func (h *Heap) Pop() any {
	last := len(*h) - 1
	item := (*h)[last]
	*h = (*h)[:last]
	return item
}

func makeCosts() []int {
	seed := 42
	costs := make([]int, cells)
	for i := range costs {
		seed = (seed*3877 + 29573) % 139968
		costs[i] = 1 + seed%9
	}
	return costs
}

func neighbours(cell int) []int {
	row, col := cell/size, cell%size
	found := make([]int, 0, 4)
	if row > 0 {
		found = append(found, cell-size)
	}
	if row < size-1 {
		found = append(found, cell+size)
	}
	if col > 0 {
		found = append(found, cell-1)
	}
	if col < size-1 {
		found = append(found, cell+1)
	}
	return found
}

func findRoad(costs []int) (distance, previous []int, settled int) {
	distance = make([]int, cells)
	previous = make([]int, cells)
	for i := range cells {
		distance[i] = -1
		previous[i] = -1
	}
	distance[0] = costs[0]
	queue := &Heap{{costs[0], 0}}
	for queue.Len() > 0 {
		item := heap.Pop(queue).(Item)
		if item.dist > distance[item.cell] {
			continue
		}
		settled++
		if item.cell == cells-1 {
			break
		}
		for _, other := range neighbours(item.cell) {
			next := item.dist + costs[other]
			if distance[other] == -1 || next < distance[other] {
				distance[other] = next
				previous[other] = item.cell
				heap.Push(queue, Item{next, other})
			}
		}
	}
	return distance, previous, settled
}

func main() {
	distance, previous, settled := findRoad(makeCosts())
	length, turns, lastMove := 0, 0, 0
	for cell := cells - 1; cell != -1; cell = previous[cell] {
		length++
		if previous[cell] != -1 {
			move := cell - previous[cell]
			if lastMove != 0 && move != lastMove {
				turns++
			}
			lastMove = move
		}
	}
	fmt.Println("cost", distance[cells-1])
	fmt.Println("cells", length)
	fmt.Println("turns", turns)
	fmt.Println("settled", settled)
}
