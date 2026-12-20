import { readFileSync } from "node:fs";

const levels: Record<string, number> = {};
const hours: Record<string, number> = {};
for (const line of readFileSync("app.log", "utf8").split("\n")) {
  const match = line.match(/^\S+ (\d\d):\d\d:\d\d (\w+) /);
  if (!match) continue;
  const [, hour, level] = match;
  levels[level] = (levels[level] ?? 0) + 1;
  if (level === "ERROR") hours[hour] = (hours[hour] ?? 0) + 1;
}
for (const level of Object.keys(levels).sort()) console.log(level, levels[level]);
for (const hour of Object.keys(hours).sort()) console.log(`${hour}:00 ${hours[hour]}`);
