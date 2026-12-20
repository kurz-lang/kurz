package main

import (
	"cmp"
	"encoding/csv"
	"fmt"
	"log"
	"maps"
	"os"
	"slices"
	"strconv"
)

func main() {
	file, err := os.Open("sales.csv")
	if err != nil {
		log.Fatal(err)
	}
	defer file.Close()
	rows, err := csv.NewReader(file).ReadAll()
	if err != nil {
		log.Fatal(err)
	}
	totals := map[string]float64{}
	for _, row := range rows[1:] {
		units, err := strconv.ParseFloat(row[2], 64)
		if err != nil {
			log.Fatal(err)
		}
		price, err := strconv.ParseFloat(row[3], 64)
		if err != nil {
			log.Fatal(err)
		}
		totals[row[0]] += units * price
	}
	regions := slices.SortedFunc(maps.Keys(totals), func(a, b string) int {
		return cmp.Compare(totals[b], totals[a])
	})
	for _, region := range regions {
		fmt.Printf("%s %.2f\n", region, totals[region])
	}
}
