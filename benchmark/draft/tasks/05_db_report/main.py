import sqlite3

db = sqlite3.connect(":memory:")
db.executescript("""
    CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT);
    CREATE TABLE orders (customer_id INTEGER REFERENCES customers(id), amount REAL);
    INSERT INTO customers (name) VALUES ('Ana'), ('Bo'), ('Cy'), ('Di');
    INSERT INTO orders VALUES (1, 100.5), (1, 20), (2, 75.25), (3, 200), (4, 10);
""")
rows = db.execute("""
    SELECT name, SUM(amount) AS total
    FROM customers JOIN orders ON customer_id = customers.id
    GROUP BY customers.id ORDER BY total DESC LIMIT 3
""")
for name, total in rows:
    print(f"{name} {total:.2f}")
