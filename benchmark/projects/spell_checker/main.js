// Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
const fs = require("fs");

const LIMIT = 2;
const byText = (a, b) => (a < b ? -1 : 1);
const letters = (word) => Array.from(word, (c) => c.charCodeAt(0) - 97);

class Trie {
  constructor() {
    this.next = Array(26).fill(0); // 26 places for each node; 0 is no node
    this.used = [0]; // how often the word that ends here is used
  }

  add(word, used) {
    let node = 0;
    for (const c of letters(word)) {
      const place = node * 26 + c;
      if (this.next[place] === 0) {
        this.next[place] = this.used.length;
        for (let i = 0; i < 26; i++) this.next.push(0);
        this.used.push(0);
      }
      node = this.next[place];
    }
    this.used[node] = used;
  }

  has(word) {
    let node = 0;
    for (const c of letters(word)) {
      node = this.next[node * 26 + c];
      if (node === 0) return false;
    }
    return this.used[node] > 0;
  }

  suggest(word) {
    const found = [];
    this.visit(0, "", letters(word), Array.from({ length: word.length + 1 }, (_, i) => i), found);
    found.sort((a, b) => a.distance - b.distance || b.used - a.used || byText(a.text, b.text));
    return found.slice(0, 3).map((x) => x.text);
  }

  // row has the distances between the text of this node and each start of the word
  visit(node, text, word, row, found) {
    const distance = row[word.length];
    if (this.used[node] > 0 && distance <= LIMIT) found.push({ distance, used: this.used[node], text });
    for (let letter = 0; letter < 26; letter++) {
      const child = this.next[node * 26 + letter];
      if (child === 0) continue;
      const below = [row[0] + 1];
      let nearest = below[0];
      for (let i = 0; i < word.length; i++) {
        const distance = Math.min(row[i + 1] + 1, below[i] + 1, row[i] + (word[i] === letter ? 0 : 1));
        below.push(distance);
        if (distance < nearest) nearest = distance;
      }
      if (nearest <= LIMIT) this.visit(child, text + String.fromCharCode(letter + 97), word, below, found);
    }
  }
}

const trie = new Trie();
const lines = fs.readFileSync(process.argv[2], "utf8").trimEnd().split("\n");
const middle = lines.indexOf("=====");
for (const line of lines.slice(0, middle)) {
  const [word, used] = line.split(" ");
  trie.add(word, Number(used));
}

const wrong = new Map();
let [total, allWrong] = [0, 0];
lines.slice(middle + 1).forEach((line, i) => {
  for (const word of line.split(" ")) {
    total++;
    if (trie.has(word)) continue;
    allWrong++;
    if (!wrong.has(word)) console.log(`line ${i + 1}: ${word} -> ${trie.suggest(word).join(", ") || "no idea"}`);
    wrong.set(word, (wrong.get(word) ?? 0) + 1);
  }
});
console.log(`${total} words, ${allWrong} wrong, ${wrong.size} different, ${trie.used.length} nodes`);
const often = [...wrong].sort((a, b) => b[1] - a[1] || byText(a[0], b[0]));
for (const [word, count] of often.slice(0, 5)) console.log(`  ${word} ${count}`);
