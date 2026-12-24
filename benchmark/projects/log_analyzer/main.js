// Report about a web server log: status codes, paths, addresses, hours, sessions
const fs = require("fs");

const SESSION_GAP = 1800;

function seconds(time) {
  const [day, hour, minute, second] = [8, 11, 14, 17].map((i) => Number(time.slice(i, i + 2)));
  return ((day * 24 + hour) * 60 + minute) * 60 + second;
}

const percentile = (ordered, percent) => ordered[Math.floor(((ordered.length - 1) * percent) / 100)];
const byName = (a, b) => (a[0] < b[0] ? -1 : 1);
const top = (counts, many) => [...counts].sort((a, b) => b[1] - a[1] || byName(a, b)).slice(0, many);
const add = (counts, key, amount) => counts.set(key, (counts.get(key) ?? 0) + amount);
const left = (value, width) => String(value).padEnd(width);
const right = (value, width) => String(value).padStart(width);

let [broken, sessions, longest] = [0, 0, 0];
const [statuses, sent, times, lastSeen, session] = [new Map(), new Map(), new Map(), new Map(), new Map()];
const hours = Array(24).fill(0);
for (const line of fs.readFileSync(process.argv[2], "utf8").trimEnd().split("\n")) {
  const parts = line.trim().split(/\s+/);
  if (parts.length !== 7) {
    broken++;
    continue;
  }
  const [time, ip, , address, status, size, took] = parts;
  add(statuses, status, 1);
  add(sent, ip, Number(size));
  hours[Number(time.slice(11, 13))]++;
  const path = address.split("?")[0];
  if (!times.has(path)) times.set(path, []);
  times.get(path).push(Number(took));
  const now = seconds(time);
  if (!lastSeen.has(ip) || now - lastSeen.get(ip) > SESSION_GAP) {
    sessions++;
    session.set(ip, 0);
  }
  lastSeen.set(ip, now);
  add(session, ip, 1);
  longest = Math.max(longest, session.get(ip));
}

const everything = [...times.values()].flat().sort((a, b) => a - b);
console.log(`${everything.length} requests, ${broken} broken lines`);
for (const [status, count] of [...statuses].sort(byName)) console.log(`  ${status} ${right(count, 7)}`);
console.log("time taken:", [50, 90, 99].map((p) => `${p}% ${percentile(everything, p)} ms`).join(", "));
console.log("most used paths");
for (const [path, count] of top([...times].map(([path, list]) => [path, list.length]), 10)) {
  const average = Math.floor(times.get(path).reduce((a, b) => a + b) / count);
  console.log(`  ${left(path, 18)}${right(count, 7)}${right(average, 6)} ms`);
}
console.log("slowest paths");
const slow = [...times].filter(([, list]) => list.length >= 100).map(([path, list]) => [path, percentile(list.sort((a, b) => a - b), 95)]);
for (const [path, took] of top(slow, 5)) console.log(`  ${left(path, 18)}${right(took, 7)} ms`);
console.log("most data");
for (const [ip, size] of top(sent, 5)) console.log(`  ${left(ip, 16)}${right(Math.floor(size / 1024), 8)} KB`);
console.log("hours");
const most = Math.max(...hours);
hours.forEach((count, hour) => {
  console.log(`  ${String(hour).padStart(2, "0")} ${"#".repeat(Math.floor((count * 40) / most))} ${count}`);
});
console.log(`${sessions} sessions, the longest has ${longest} requests`);
