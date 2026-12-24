package main

import "fmt"

const (
	size  = 200
	steps = 500
)

func step(plate, next [][]float64) {
	for r := 1; r < size-1; r++ {
		for c := 1; c < size-1; c++ {
			next[r][c] = (plate[r-1][c] + plate[r+1][c] + plate[r][c-1] + plate[r][c+1]) / 4
		}
	}
}

func makePlate() [][]float64 {
	plate := make([][]float64, size)
	for r := range plate {
		plate[r] = make([]float64, size)
	}
	for c := range plate[0] {
		plate[0][c] = 100
	}
	return plate
}

func main() {
	plate := makePlate()
	next := makePlate()
	for range steps {
		step(plate, next)
		plate, next = next, plate
	}
	total := 0.0
	for _, row := range plate {
		rowTotal := 0.0
		for _, value := range row {
			rowTotal += value
		}
		total += rowTotal
	}
	fmt.Printf("total %.3f\n", total)
	for _, r := range []int{1, 10, 50, 100} {
		fmt.Printf("row %d: %.4f\n", r, plate[r][size/2])
	}
}
