package main

import "fmt"

const size = 6

type Cell struct{ x, y int }

func step(cells map[Cell]bool) map[Cell]bool {
	counts := map[Cell]int{}
	for cell := range cells {
		for dx := -1; dx <= 1; dx++ {
			for dy := -1; dy <= 1; dy++ {
				counts[Cell{(cell.x + dx + size) % size, (cell.y + dy + size) % size}]++
			}
		}
	}
	next := map[Cell]bool{}
	for cell, count := range counts {
		if count == 3 || count == 4 && cells[cell] {
			next[cell] = true
		}
	}
	return next
}

func main() {
	cells := map[Cell]bool{{1, 0}: true, {2, 1}: true, {0, 2}: true, {1, 2}: true, {2, 2}: true}
	for range 4 {
		cells = step(cells)
	}
	for y := range size {
		for x := range size {
			if cells[Cell{x, y}] {
				fmt.Print("#")
			} else {
				fmt.Print(".")
			}
		}
		fmt.Println()
	}
}
