package main

import "fmt"

func multiply(a, b [][]int) [][]int {
	result := make([][]int, len(a))
	for i, row := range a {
		result[i] = make([]int, len(b[0]))
		for j := range result[i] {
			for k, x := range row {
				result[i][j] += x * b[k][j]
			}
		}
	}
	return result
}

func main() {
	for _, row := range multiply([][]int{{1, 2, 3}, {4, 5, 6}}, [][]int{{7, 8}, {9, 10}, {11, 12}}) {
		fmt.Println(row[0], row[1])
	}
}
