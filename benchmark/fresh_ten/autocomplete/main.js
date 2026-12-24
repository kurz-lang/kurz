const SYLLABLES = "ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze".split(" ");

class Node {
    children = new Map();
    count = 0;
}

let seed = 42;
function random(limit) {
    seed = (seed * 3877 + 29573) % 139968;
    return Math.floor(seed * limit / 139968);
}

function makeWord() {
    const length = 2 + random(3);
    let word = "";
    for (let i = 0; i < length; i++) word += SYLLABLES[random(20)];
    return word;
}

function insert(root, word) {
    let node = root;
    for (const letter of word) {
        if (!node.children.has(letter)) node.children.set(letter, new Node());
        node = node.children.get(letter);
    }
    node.count++;
}

function collect(node, word, found) {
    if (node.count > 0) found.push({ word, count: node.count });
    for (const [letter, child] of node.children) collect(child, word + letter, found);
}

function complete(root, prefix) {
    let node = root;
    for (const letter of prefix) {
        node = node.children.get(letter);
        if (!node) return [];
    }
    const found = [];
    collect(node, prefix, found);
    return found.sort((a, b) => b.count - a.count || (a.word < b.word ? -1 : 1));
}

const root = new Node();
for (let i = 0; i < 100000; i++) insert(root, makeWord());
let matches = 0;
let bestTotal = 0;
for (let i = 0; i < 3000; i++) {
    const prefix = makeWord().slice(0, 4);
    const found = complete(root, prefix);
    const best = found.slice(0, 3);
    matches += found.length;
    for (const match of best) bestTotal += match.count;
    if (i < 5) console.log(`${prefix}: ${best.map(m => `${m.word} ${m.count}`).join(", ")}`);
}
console.log("matches", matches);
console.log("best", bestTotal);
