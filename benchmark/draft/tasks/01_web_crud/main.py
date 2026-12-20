import sqlite3

import uvicorn
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

app = FastAPI()
db = sqlite3.connect("users.db", check_same_thread=False, autocommit=True)
db.row_factory = sqlite3.Row
db.execute("CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER NOT NULL)")


class User(BaseModel):
    name: str = Field(min_length=1)
    age: int = Field(ge=0, le=150)


@app.get("/users")
def list_users():
    return [dict(row) for row in db.execute("SELECT * FROM users")]


@app.post("/users", status_code=201)
def create_user(user: User):
    cursor = db.execute("INSERT INTO users (name, age) VALUES (?, ?)", (user.name, user.age))
    return {"id": cursor.lastrowid, **user.model_dump()}


@app.get("/users/{id}")
def get_user(id: int):
    row = db.execute("SELECT * FROM users WHERE id = ?", (id,)).fetchone()
    if row is None:
        raise HTTPException(404)
    return dict(row)


@app.delete("/users/{id}", status_code=204)
def delete_user(id: int):
    if db.execute("DELETE FROM users WHERE id = ?", (id,)).rowcount == 0:
        raise HTTPException(404)


uvicorn.run(app, port=8000)
