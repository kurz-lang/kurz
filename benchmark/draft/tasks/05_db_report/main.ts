import { DatabaseSync } from "node:sqlite";

const db = new DatabaseSync(":memory:");
db.exec(`
  CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT);
  CREATE TABLE orders (customer_id INTEGER REFERENCES customers(id), amount REAL);
  INSERT INTO customers (name) VALUES ('Ana'), ('Bo'), ('Cy'), ('Di');
  INSERT INTO orders VALUES (1, 100.5), (1, 20), (2, 75.25), (3, 200), (4, 10);
`);
const rows = db.prepare(`
  SELECT name, SUM(amount) AS total
  FROM customers JOIN orders ON customer_id = customers.id
  GROUP BY customers.id ORDER BY total DESC LIMIT 3
`).all() as { name: string; total: number }[];
for (const { name, total } of rows) console.log(`${name} ${total.toFixed(2)}`);
