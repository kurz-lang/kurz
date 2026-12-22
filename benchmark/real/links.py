import sqlite3

from flask import Flask, abort, redirect, request

app = Flask(__name__)


def connect():
    connection = sqlite3.connect("links.db")
    connection.row_factory = sqlite3.Row
    return connection


with connect() as connection:
    connection.execute(
        """CREATE TABLE IF NOT EXISTS links (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL UNIQUE,
            url TEXT NOT NULL,
            visits INTEGER NOT NULL DEFAULT 0
        )"""
    )


def find(connection, code):
    row = connection.execute("SELECT * FROM links WHERE code = ?", (code,)).fetchone()
    if row is None:
        abort(404, "there is no such link")
    return row


@app.post("/links")
def add_link():
    data = request.get_json()
    code, url = data.get("code"), data.get("url")
    if not isinstance(code, str) or not isinstance(url, str):
        abort(400, "code and url are needed")
    if not url.startswith("https://"):
        abort(422, "the address must start with https://")
    with connect() as connection:
        try:
            cursor = connection.execute("INSERT INTO links (code, url) VALUES (?, ?)", (code, url))
        except sqlite3.IntegrityError:
            abort(409, "another link already has this code")
        return dict(find(connection, code))


@app.get("/links")
def list_links():
    with connect() as connection:
        return [dict(row) for row in connection.execute("SELECT * FROM links ORDER BY visits DESC")]


@app.get("/<code>")
def visit(code):
    with connect() as connection:
        link = find(connection, code)
        connection.execute("UPDATE links SET visits = visits + 1 WHERE id = ?", (link["id"],))
    return redirect(link["url"], 303)


@app.delete("/links/<code>")
def remove_link(code):
    with connect() as connection:
        link = find(connection, code)
        connection.execute("DELETE FROM links WHERE id = ?", (link["id"],))
    return "", 204


if __name__ == "__main__":
    app.run(port=8000)
