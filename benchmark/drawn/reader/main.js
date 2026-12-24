const SETTINGS = `
; what the columns of the file must hold
[report]
title = Orders of the week
group = city
sum = total

[column id]
type = int
min = 1

[column city]
type = text
required = yes

[column item]
type = text

[column total]
type = decimal
min = 0
max = 500
`;
const DATA = `id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25`;

function readSettings(text) {
  const settings = {};
  let section;
  for (const line of text.split("\n")) {
    if (line.startsWith("[")) section = settings[line.slice(1, -1)] = {};
    else if (line.includes("=") && !line.startsWith(";")) {
      const [name, value] = line.split("=").map((part) => part.trim());
      section[name] = value;
    }
  }
  return settings;
}

function readColumns(settings) {
  const columns = {};
  for (const [section, part] of Object.entries(settings)) {
    if (section.startsWith("column ")) {
      const name = section.slice(7);
      columns[name] = {
        name,
        type: part.type,
        required: part.required === "yes",
        low: part.min === undefined ? -Infinity : Number(part.min),
        high: part.max === undefined ? Infinity : Number(part.max),
      };
    }
  }
  return columns;
}

// The values of a line; a value in quotes can hold commas, and "" for a quote
function splitRow(line) {
  const values = [];
  let value = "", quoted = false;
  for (let i = 0; i < line.length; i++) {
    const c = line[i];
    if (c === '"') {
      if (quoted && line[i + 1] === '"') value += line[i++];
      else quoted = !quoted;
    } else if (c === "," && !quoted) {
      values.push(value);
      value = "";
    } else value += c;
  }
  values.push(value);
  return values;
}

// What is wrong with a value, or ""
function problemWith({ name, type, required, low, high }, value) {
  if (!value) return required ? `${name} is empty` : "";
  if (type === "text") return "";
  const whole = type === "int";
  const number = Number(value);
  if (whole ? !Number.isInteger(number) : Number.isNaN(number)) return `${name} is not ${whole ? "a whole number" : "a number"}: ${value}`;
  if (number < low) return `${name} is below ${low}: ${value}`;
  if (number > high) return `${name} is above ${high}: ${value}`;
  return "";
}

function check(text, columns) {
  const good = [], problems = [];
  const [names, ...rows] = text.split("\n").map(splitRow);
  rows.forEach((row, i) => {
    if (row.length !== names.length) {
      problems.push(`line ${i + 2}: ${row.length} values instead of ${names.length}`);
      return;
    }
    const found = names.map((name, j) => problemWith(columns[name], row[j])).filter(Boolean);
    if (found.length) problems.push(`line ${i + 2}: ${found.join("; ")}`);
    else good.push(Object.fromEntries(names.map((name, j) => [name, row[j]])));
  });
  return [good, problems];
}

function report(rows, { title, group, sum }) {
  console.log(title);
  console.log("-".repeat(title.length));
  const groups = Object.groupBy(rows, (row) => row[group]);
  for (const name of Object.keys(groups).sort()) {
    const total = groups[name].reduce((all, row) => all + Number(row[sum]), 0);
    console.log(name.padEnd(8) + String(groups[name].length).padStart(6) + total.toFixed(2).padStart(14));
  }
}

let state = 9;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

const settings = readSettings(SETTINGS);
const columns = readColumns(settings);
let [rows, problems] = check(DATA, columns);
report(rows, settings.report);
for (const problem of problems) console.log(problem);
console.log(`items: ${rows.map((row) => row.item).join(" / ")}`);

const lines = ["id,city,item,total"];
for (let i = 1; i <= 60000; i++) {
  const city = ["Oslo", "Lima", "Rome", "Bonn", ""][below(5)];
  lines.push(`${i},${city},"Thing ""${below(100)}"", new",${Math.floor(below(60000) / 100)}.25`);
}
[rows, problems] = check(lines.join("\n"), columns);
report(rows, settings.report);
console.log(`${rows.length} good rows, ${problems.length} problems, the last one: ${problems.at(-1)}`);
