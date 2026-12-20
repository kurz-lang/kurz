package main

import "fmt"

func search(items []int, target int) int {
	low, high := 0, len(items)-1
	for low <= high {
		middle := (low + high) / 2
		if items[middle] == target {
			return middle
		}
		if items[middle] < target {
			low = middle + 1
		} else {
			high = middle - 1
		}
	}
	return -1
}

func main() {
	items := []int{1, 3, 5, 7, 9, 11}
	fmt.Println(search(items, 7))
	fmt.Println(search(items, 4))
}
