import { readFileSync } from "node:fs";

const counts = new Map<string, number>();
for (const word of readFileSync("text.txt", "utf8").toLowerCase().match(/[a-z]+/g) ?? []) {
  counts.set(word, (counts.get(word) ?? 0) + 1);
}
const top = [...counts].sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0])).slice(0, 5);
for (const [word, count] of top) console.log(word, count);
