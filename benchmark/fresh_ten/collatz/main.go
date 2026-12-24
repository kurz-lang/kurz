package main

import "fmt"

func main() {
	best := 0
	bestStart := 0
	for start := 1; start <= 500000; start++ {
		n := start
		steps := 1
		for n != 1 {
			if n%2 == 0 {
				n /= 2
			} else {
				n = 3*n + 1
			}
			steps++
		}
		if steps > best {
			best = steps
			bestStart = start
		}
	}
	fmt.Println(bestStart, "has", best, "steps")
}
