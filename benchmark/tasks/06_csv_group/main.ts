import { readFileSync } from "node:fs";

const totals = new Map<string, number>();
for (const line of readFileSync("sales.csv", "utf8").trim().split(/\r?\n/).slice(1)) {
  const [region, , units, price] = line.split(",");
  totals.set(region, (totals.get(region) ?? 0) + Number(units) * Number(price));
}
for (const [region, total] of [...totals].sort((a, b) => b[1] - a[1])) {
  console.log(`${region} ${total.toFixed(2)}`);
}
