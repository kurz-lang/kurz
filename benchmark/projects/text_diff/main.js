// Compares two texts line by line and shows the changes like diff -u
const fs = require("fs");

const CONTEXT = 3;

// table[i][j] is the length of the longest common part of old from i and new from j
function commonLengths(a, b) {
  const table = Array.from({ length: a.length + 1 }, () => Array(b.length + 1).fill(0));
  for (let i = a.length - 1; i >= 0; i--) {
    const [row, below] = [table[i], table[i + 1]];
    for (let j = b.length - 1; j >= 0; j--) {
      row[j] = a[i] === b[j] ? below[j + 1] + 1 : Math.max(below[j], row[j + 1]);
    }
  }
  return table;
}

// A list of { sign, line }
function compare(old, fresh) {
  const numbers = new Map();
  const numberOf = (line) => {
    if (!numbers.has(line)) numbers.set(line, numbers.size);
    return numbers.get(line);
  };
  const [a, b] = [old.map(numberOf), fresh.map(numberOf)];
  const table = commonLengths(a, b);
  const changes = [];
  let [i, j] = [0, 0];
  while (i < a.length || j < b.length) {
    if (i < a.length && j < b.length && a[i] === b[j]) {
      changes.push({ sign: " ", line: old[i++] });
      j++;
    } else if (j === b.length || (i < a.length && table[i + 1][j] >= table[i][j + 1])) {
      changes.push({ sign: "-", line: old[i++] });
    } else {
      changes.push({ sign: "+", line: fresh[j++] });
    }
  }
  return changes;
}

const count = (changes, sign) => changes.filter((change) => change.sign === sign).length;

// Prints each group of changes with the lines around it
function show(changes) {
  const changed = [...changes.keys()].filter((i) => changes[i].sign !== " ");
  let [groups, oldLine, newLine, at, next] = [0, 1, 1, 0, 0];
  while (next < changed.length) {
    const start = Math.max(changed[next] - CONTEXT, 0);
    while (next + 1 < changed.length && changed[next + 1] - changed[next] <= 2 * CONTEXT) next++;
    const end = Math.min(changed[next] + CONTEXT + 1, changes.length);
    next++;
    oldLine += start - at;
    newLine += start - at;
    const part = changes.slice(start, end);
    const [oldCount, newCount] = [part.length - count(part, "+"), part.length - count(part, "-")];
    console.log(`@@ -${oldLine},${oldCount} +${newLine},${newCount} @@`);
    for (const { sign, line } of part) console.log(sign + line);
    oldLine += oldCount;
    newLine += newCount;
    at = end;
    groups++;
  }
  return groups;
}

const lines = fs.readFileSync(process.argv[2], "utf8").replace(/\n$/, "").split("\n");
const middle = lines.indexOf("=====");
const changes = compare(lines.slice(0, middle), lines.slice(middle + 1));
const groups = show(changes);
const [added, removed] = [count(changes, "+"), count(changes, "-")];
console.log(`${groups} groups, ${added} lines added, ${removed} removed, ${changes.length - added - removed} the same`);
