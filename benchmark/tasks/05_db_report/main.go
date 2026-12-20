package main

import (
	"database/sql"
	"fmt"
	"log"

	_ "modernc.org/sqlite"
)

func main() {
	db, err := sql.Open("sqlite", ":memory:")
	if err != nil {
		log.Fatal(err)
	}
	db.SetMaxOpenConns(1)
	_, err = db.Exec(`
		CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT);
		CREATE TABLE orders (customer_id INTEGER REFERENCES customers(id), amount REAL);
		INSERT INTO customers (name) VALUES ('Ana'), ('Bo'), ('Cy'), ('Di');
		INSERT INTO orders VALUES (1, 100.5), (1, 20), (2, 75.25), (3, 200), (4, 10);
	`)
	if err != nil {
		log.Fatal(err)
	}
	rows, err := db.Query(`
		SELECT name, SUM(amount) AS total
		FROM customers JOIN orders ON customer_id = customers.id
		GROUP BY customers.id ORDER BY total DESC LIMIT 3
	`)
	if err != nil {
		log.Fatal(err)
	}
	defer rows.Close()
	for rows.Next() {
		var name string
		var total float64
		if err := rows.Scan(&name, &total); err != nil {
			log.Fatal(err)
		}
		fmt.Printf("%s %.2f\n", name, total)
	}
}
