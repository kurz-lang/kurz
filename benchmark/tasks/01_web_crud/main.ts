import { DatabaseSync } from "node:sqlite";
import { serve } from "@hono/node-server";
import { Hono } from "hono";
import { z } from "zod";

const User = z.object({
  name: z.string().min(1),
  age: z.number().int().min(0).max(150),
});

const db = new DatabaseSync("users.db");
db.exec("CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER NOT NULL)");

const app = new Hono();

app.get("/users", (c) => c.json(db.prepare("SELECT * FROM users").all()));

app.post("/users", async (c) => {
  const user = User.safeParse(await c.req.json());
  if (!user.success) return c.json({ error: user.error.issues }, 422);
  const { name, age } = user.data;
  const result = db.prepare("INSERT INTO users (name, age) VALUES (?, ?)").run(name, age);
  return c.json({ id: result.lastInsertRowid, name, age }, 201);
});

app.get("/users/:id", (c) => {
  const user = db.prepare("SELECT * FROM users WHERE id = ?").get(c.req.param("id"));
  return user ? c.json(user) : c.notFound();
});

app.delete("/users/:id", (c) => {
  const result = db.prepare("DELETE FROM users WHERE id = ?").run(c.req.param("id"));
  return result.changes ? c.body(null, 204) : c.notFound();
});

serve({ fetch: app.fetch, port: 8000 });
