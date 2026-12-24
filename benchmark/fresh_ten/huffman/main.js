class Node {
    constructor(count, order, letter, left, right) {
        this.count = count;
        this.order = order;
        this.letter = letter;
        this.left = left;
        this.right = right;
    }
}

function makeText(length) {
    let seed = 42;
    let text = "";
    for (let i = 0; i < length; i++) {
        seed = (seed * 3877 + 29573) % 139968;
        const a = seed % 26;
        seed = (seed * 3877 + 29573) % 139968;
        const b = seed % 26;
        text += String.fromCharCode(97 + Math.min(a, b));
    }
    return text;
}

function takeSmallest(nodes) {
    let best = 0;
    for (let i = 1; i < nodes.length; i++) {
        const a = nodes[i], b = nodes[best];
        if (a.count < b.count || (a.count === b.count && a.order < b.order)) best = i;
    }
    return nodes.splice(best, 1)[0];
}

function buildTree(counts, letters) {
    const nodes = letters.map((letter, i) => new Node(counts.get(letter), i, letter, null, null));
    let order = nodes.length;
    while (nodes.length > 1) {
        const left = takeSmallest(nodes);
        const right = takeSmallest(nodes);
        nodes.push(new Node(left.count + right.count, order++, "", left, right));
    }
    return nodes[0];
}

function fillCodes(node, code, codes) {
    if (node.letter) {
        codes.set(node.letter, code);
    } else {
        fillCodes(node.left, code + "0", codes);
        fillCodes(node.right, code + "1", codes);
    }
}

function decode(bits, root) {
    let text = "";
    let node = root;
    for (const bit of bits) {
        node = bit === "0" ? node.left : node.right;
        if (node.letter) {
            text += node.letter;
            node = root;
        }
    }
    return text;
}

const text = makeText(1000000);
const counts = new Map();
for (const letter of text) counts.set(letter, (counts.get(letter) ?? 0) + 1);
const letters = [...counts.keys()].sort();
const root = buildTree(counts, letters);
const codes = new Map();
fillCodes(root, "", codes);
let bits = "";
for (const letter of text) bits += codes.get(letter);
for (const letter of letters) console.log(letter, counts.get(letter), codes.get(letter));
console.log("bits", bits.length);
console.log("same", decode(bits, root) === text ? "yes" : "no");
