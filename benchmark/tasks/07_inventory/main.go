package main

import (
	"fmt"
	"maps"
	"slices"
)

type Inventory map[string]int

func (inv Inventory) Add(item string, amount int) {
	inv[item] += amount
}

func (inv Inventory) Remove(item string, amount int) error {
	have, ok := inv[item]
	if !ok {
		return fmt.Errorf("unknown item: %s", item)
	}
	if have < amount {
		return fmt.Errorf("not enough %s: have %d, need %d", item, have, amount)
	}
	inv[item] = have - amount
	return nil
}

func main() {
	shop := Inventory{}
	shop.Add("apple", 5)
	shop.Add("pear", 2)
	removals := []struct {
		item   string
		amount int
	}{{"apple", 3}, {"pear", 5}, {"kiwi", 1}}
	for _, r := range removals {
		if err := shop.Remove(r.item, r.amount); err != nil {
			fmt.Println("error:", err)
		}
	}
	for _, item := range slices.Sorted(maps.Keys(shop)) {
		fmt.Println(item, shop[item])
	}
}
