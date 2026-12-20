package main

import (
	"bufio"
	"fmt"
	"log"
	"maps"
	"os"
	"regexp"
	"slices"
)

func main() {
	file, err := os.Open("app.log")
	if err != nil {
		log.Fatal(err)
	}
	defer file.Close()
	pattern := regexp.MustCompile(`^\S+ (\d\d):\d\d:\d\d (\w+) `)
	levels, hours := map[string]int{}, map[string]int{}
	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		match := pattern.FindStringSubmatch(scanner.Text())
		if match == nil {
			continue
		}
		levels[match[2]]++
		if match[2] == "ERROR" {
			hours[match[1]]++
		}
	}
	if err := scanner.Err(); err != nil {
		log.Fatal(err)
	}
	for _, level := range slices.Sorted(maps.Keys(levels)) {
		fmt.Println(level, levels[level])
	}
	for _, hour := range slices.Sorted(maps.Keys(hours)) {
		fmt.Printf("%s:00 %d\n", hour, hours[hour])
	}
}
