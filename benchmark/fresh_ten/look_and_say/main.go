package main

import (
	"fmt"
	"strconv"
	"strings"
)

func nextTerm(term string) string {
	var out strings.Builder
	for i := 0; i < len(term); {
		j := i
		for j < len(term) && term[j] == term[i] {
			j++
		}
		out.WriteString(strconv.Itoa(j - i))
		out.WriteByte(term[i])
		i = j
	}
	return out.String()
}

func main() {
	term := "1"
	for range 49 {
		term = nextTerm(term)
	}
	fmt.Println("length", len(term))
	for _, digit := range []string{"1", "2", "3"} {
		fmt.Println(digit, strings.Count(term, digit))
	}
}
