package main

import "fmt"

const (
	width  = 600
	height = 400
	limit  = 200
)

func escapeTime(cx, cy float64) int {
	x, y := 0.0, 0.0
	for i := range limit {
		x2 := x * x
		y2 := y * y
		if x2+y2 > 4 {
			return i
		}
		y = 2*x*y + cy
		x = x2 - y2 + cx
	}
	return limit
}

func main() {
	inside := 0
	total := 0
	for row := range height {
		for col := range width {
			n := escapeTime(float64(col)*3/width-2, float64(row)*2/height-1)
			total += n
			if n == limit {
				inside++
			}
		}
	}
	fmt.Printf("inside %d, total %d\n", inside, total)
}
