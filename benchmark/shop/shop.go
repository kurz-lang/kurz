package main

import (
	"fmt"
	"maps"
	"slices"
)

type Product struct {
	Name    string
	Price   int
	Stock   int
	Sold    int
	Revenue int
}

type Customer struct {
	Name  string
	City  string
	Spent int
}

func newProduct(name string, price int) *Product {
	return &Product{Name: name, Price: price, Stock: 500}
}

// The next number in a fixed series that looks random
func nextNumber(seed int) int {
	return seed * 16807 % 2147483647
}

// Orders of 100.00 or more get 10% off. Prices are in cents.
func orderTotal(price, amount int) int {
	total := price * amount
	if total >= 10000 {
		total = total * 90 / 100
	}
	return total
}

func money(cents int) string {
	return fmt.Sprintf("%.2f", float64(cents)/100)
}

func makeCustomers(count int) []*Customer {
	cities := []string{"Lahore", "Oslo", "Lima", "Cairo"}
	customers := []*Customer{}
	for i := range count {
		customers = append(customers, &Customer{Name: fmt.Sprintf("Customer %d", i), City: cities[i%len(cities)]})
	}
	return customers
}

func main() {
	products := []*Product{
		newProduct("Lamp", 2599),
		newProduct("Chair", 4950),
		newProduct("Desk", 12900),
		newProduct("Mug", 799),
		newProduct("Clock", 1825),
	}
	customers := makeCustomers(1000)
	cityTotals := map[string]int{}
	refused := 0
	seed := 42

	for range 5000000 {
		seed = nextNumber(seed)
		customer := customers[seed%len(customers)]
		seed = nextNumber(seed)
		product := products[seed%len(products)]
		seed = nextNumber(seed)
		amount := seed%5 + 1

		if product.Stock < amount {
			refused++
			product.Stock += 500
		} else {
			total := orderTotal(product.Price, amount)
			product.Stock -= amount
			product.Sold += amount
			product.Revenue += total
			customer.Spent += total
			cityTotals[customer.City] += total
		}
	}

	fmt.Println("Products")
	slices.SortFunc(products, func(a, b *Product) int { return b.Revenue - a.Revenue })
	for _, product := range products {
		fmt.Printf("%s: %d sold, %s\n", product.Name, product.Sold, money(product.Revenue))
	}

	fmt.Println("Cities")
	for _, city := range slices.Sorted(maps.Keys(cityTotals)) {
		fmt.Printf("%s: %s\n", city, money(cityTotals[city]))
	}

	fmt.Println("Best customers")
	slices.SortStableFunc(customers, func(a, b *Customer) int { return b.Spent - a.Spent })
	for _, customer := range customers[:3] {
		fmt.Printf("%s from %s: %s\n", customer.Name, customer.City, money(customer.Spent))
	}

	fmt.Printf("Refused orders: %d\n", refused)
}
