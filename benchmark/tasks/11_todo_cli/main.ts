import { existsSync, readFileSync, writeFileSync } from "node:fs";

type Todo = { text: string; done: boolean };

const path = "todos.json";
const todos: Todo[] = existsSync(path) ? JSON.parse(readFileSync(path, "utf8")) : [];
const [command, value] = process.argv.slice(2);
if (command === "add" && value) {
  todos.push({ text: value, done: false });
} else if (command === "done" && value) {
  todos[Number(value) - 1].done = true;
} else if (command === "list") {
  todos.forEach((todo, i) => console.log(`${i + 1} [${todo.done ? "x" : " "}] ${todo.text}`));
} else {
  console.error("usage: todo add TEXT | done NUMBER | list");
  process.exit(1);
}
writeFileSync(path, JSON.stringify(todos));
