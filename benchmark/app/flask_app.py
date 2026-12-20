import sqlite3
from collections import defaultdict

from flask import Flask, abort, request

app = Flask(__name__)


def connect():
    connection = sqlite3.connect("expenses.db")
    connection.row_factory = sqlite3.Row
    return connection


def to_dict(row):
    return {**row, "paid": bool(row["paid"])}


def find_expense(connection, expense_id):
    row = connection.execute("SELECT * FROM expenses WHERE id = ?", (expense_id,)).fetchone()
    if row is None:
        abort(404, "there is no such expense")
    return to_dict(row)


with connect() as connection:
    connection.execute(
        """CREATE TABLE IF NOT EXISTS expenses (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            person TEXT NOT NULL,
            item TEXT NOT NULL,
            amount REAL NOT NULL,
            paid INTEGER NOT NULL DEFAULT 0
        )"""
    )


@app.get("/expenses")
def list_expenses():
    with connect() as connection:
        return [to_dict(row) for row in connection.execute("SELECT * FROM expenses")]


@app.post("/expenses")
def add_expense():
    data = request.get_json()
    person, item, amount = data.get("person"), data.get("item"), data.get("amount")
    if not isinstance(person, str) or not isinstance(item, str) or not isinstance(amount, (int, float)):
        abort(400, "person, item and amount are needed")
    if amount <= 0:
        abort(422, "the amount must be above zero")
    with connect() as connection:
        cursor = connection.execute(
            "INSERT INTO expenses (person, item, amount) VALUES (?, ?, ?)", (person, item, amount)
        )
        return find_expense(connection, cursor.lastrowid)


@app.post("/expenses/<int:expense_id>/pay")
def pay_expense(expense_id):
    with connect() as connection:
        connection.execute("UPDATE expenses SET paid = 1 WHERE id = ?", (expense_id,))
        return find_expense(connection, expense_id)


@app.delete("/expenses/<int:expense_id>")
def remove_expense(expense_id):
    with connect() as connection:
        find_expense(connection, expense_id)
        connection.execute("DELETE FROM expenses WHERE id = ?", (expense_id,))
    return "", 204


@app.get("/totals")
def unpaid_totals():
    totals = defaultdict(float)
    with connect() as connection:
        for row in connection.execute("SELECT person, amount FROM expenses WHERE paid = 0"):
            totals[row["person"]] += row["amount"]
    return totals


if __name__ == "__main__":
    app.run(port=8000)
