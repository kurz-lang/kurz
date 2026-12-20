import { randomBytes, scryptSync, timingSafeEqual } from "node:crypto";
import { serve } from "@hono/node-server";
import { Hono } from "hono";
import { z } from "zod";

const Login = z.object({
  email: z.string().includes("@"),
  password: z.string().min(8),
});

const passwords = new Map<string, { salt: Buffer; hash: Buffer }>();
const sessions = new Map<string, string>();
const app = new Hono();

app.post("/register", async (c) => {
  const login = Login.safeParse(await c.req.json());
  if (!login.success) return c.json({ error: login.error.issues }, 422);
  const { email, password } = login.data;
  if (passwords.has(email)) return c.json({ error: "already registered" }, 409);
  const salt = randomBytes(16);
  passwords.set(email, { salt, hash: scryptSync(password, salt, 64) });
  return c.json({ email }, 201);
});

app.post("/login", async (c) => {
  const login = Login.safeParse(await c.req.json());
  if (!login.success) return c.json({ error: login.error.issues }, 422);
  const { email, password } = login.data;
  const saved = passwords.get(email);
  if (!saved || !timingSafeEqual(scryptSync(password, saved.salt, 64), saved.hash)) {
    return c.json({ error: "unauthorized" }, 401);
  }
  const token = randomBytes(32).toString("base64url");
  sessions.set(token, email);
  return c.json({ token });
});

app.get("/me", (c) => {
  const email = sessions.get(c.req.header("Authorization")?.replace("Bearer ", "") ?? "");
  return email ? c.json({ email }) : c.json({ error: "unauthorized" }, 401);
});

serve({ fetch: app.fetch, port: 8000 });
