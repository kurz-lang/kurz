#include <sqlite3.h>
#include <stdio.h>

int main(void) {
    sqlite3 *db;
    sqlite3_stmt *rows;
    const char *setup =
        "CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT);"
        "CREATE TABLE orders (customer_id INTEGER REFERENCES customers(id), amount REAL);"
        "INSERT INTO customers (name) VALUES ('Ana'), ('Bo'), ('Cy'), ('Di');"
        "INSERT INTO orders VALUES (1, 100.5), (1, 20), (2, 75.25), (3, 200), (4, 10);";
    const char *query =
        "SELECT name, SUM(amount) AS total "
        "FROM customers JOIN orders ON customer_id = customers.id "
        "GROUP BY customers.id ORDER BY total DESC LIMIT 3";
    if (sqlite3_open(":memory:", &db) != SQLITE_OK ||
        sqlite3_exec(db, setup, NULL, NULL, NULL) != SQLITE_OK ||
        sqlite3_prepare_v2(db, query, -1, &rows, NULL) != SQLITE_OK) {
        fprintf(stderr, "%s\n", sqlite3_errmsg(db));
        return 1;
    }
    while (sqlite3_step(rows) == SQLITE_ROW)
        printf("%s %.2f\n", (const char *)sqlite3_column_text(rows, 0), sqlite3_column_double(rows, 1));
    sqlite3_finalize(rows);
    sqlite3_close(db);
}
