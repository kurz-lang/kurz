const WORDS = `cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx`.split(/\s+/);

// The words that differ in one letter, for each word
function neighbours(words) {
  const groups = new Map();
  for (const word of words) {
    for (let i = 0; i < word.length; i++) {
      const key = word.slice(0, i) + "_" + word.slice(i + 1);
      if (!groups.has(key)) groups.set(key, []);
      groups.get(key).push(word);
    }
  }
  const near = new Map(words.map((word) => [word, []]));
  for (const group of groups.values()) {
    for (const a of group) near.get(a).push(...group.filter((b) => b !== a));
  }
  for (const others of near.values()) others.sort();
  return near;
}

// Every word that can be reached, with the word before it
function explore(near, start) {
  const before = new Map([[start, ""]]);
  const queue = [start];
  for (const word of queue) {
    for (const other of near.get(word)) {
      if (!before.has(other)) {
        before.set(other, word);
        queue.push(other);
      }
    }
  }
  return before;
}

function ladder(before, word) {
  const path = [];
  for (; word; word = before.get(word)) path.push(word);
  return path.reverse();
}

function show(near, start, end) {
  const before = explore(near, start);
  if (before.has(end)) {
    const path = ladder(before, end);
    console.log(`${start} to ${end} in ${path.length - 1}: ${path.join(" ")}`);
  } else {
    console.log(`${start} to ${end}: no way`);
  }
}

let state = 3;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

let near = neighbours(WORDS);
for (const [start, end] of [["cold", "warm"], ["lead", "gold"], ["wise", "fool"], ["zebu", "onyx"]]) show(near, start, end);
const seen = new Set();
const sizes = [];
for (const word of WORDS) {
  if (!seen.has(word)) {
    const group = explore(near, word);
    for (const other of group.keys()) seen.add(other);
    sizes.push(group.size);
  }
}
console.log("groups:", ...sizes.sort((a, b) => b - a));

const makeWord = () => Array.from({ length: 5 }, () => "aeiolnrst"[below(9)]).join("");
const made = [...new Set(Array.from({ length: 6000 }, makeWord))];
near = neighbours(made);
const links = [...near.values()].reduce((sum, others) => sum + others.length, 0);
console.log(`${made.length} made words, ${links / 2} pairs`);
let longest = [];
for (const start of made.slice(0, 40)) {
  const before = explore(near, start);
  const path = ladder(before, [...before.keys()].at(-1));
  if (path.length > longest.length) longest = path;
}
console.log(`longest: ${longest.join(" ")}`);
