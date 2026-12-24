// A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
const fs = require("fs");

// A list of { kind, text }, where kind is text, value or tag
function splitParts(source) {
  const parts = [];
  let last = 0;
  for (const match of source.matchAll(/\{\{(.*?)\}\}|\{%(.*?)%\}/gs)) {
    if (match.index > last) parts.push({ kind: "text", text: source.slice(last, match.index) });
    const isValue = match[1] !== undefined;
    parts.push({ kind: isValue ? "value" : "tag", text: (isValue ? match[1] : match[2]).trim() });
    last = match.index + match[0].length;
  }
  if (last < source.length) parts.push({ kind: "text", text: source.slice(last) });
  return parts;
}

class Parser {
  constructor(source) {
    this.parts = splitParts(source);
    this.pos = 0;
  }

  // The nodes up to an else, an end, or the end of the template
  block() {
    const nodes = [];
    while (this.pos < this.parts.length) {
      const part = this.parts[this.pos];
      if (part.kind === "tag" && (part.text === "else" || part.text === "end")) break;
      this.pos++;
      if (part.kind === "text") {
        nodes.push(part);
      } else if (part.kind === "value") {
        const [path, ...filters] = part.text.split("|");
        nodes.push({ kind: "value", path: path.split("."), filters });
      } else {
        const words = part.text.split(/\s+/);
        const body = this.block();
        let other = [];
        if (this.parts[this.pos].text === "else") {
          this.pos++;
          other = this.block();
        }
        this.pos++;
        if (words[0] === "for") nodes.push({ kind: "for", name: words[1], path: words[3].split("."), body });
        else if (words[0] === "if") nodes.push({ kind: "if", path: words[1].split("."), body, other });
        else throw new Error(`unknown tag ${part.text}`);
      }
    }
    return nodes;
  }
}

function lookUp(path, scopes) {
  const scope = scopes.findLast((scope) => path[0] in scope);
  return path.reduce((value, name) => value?.[name], scope) ?? "";
}

const FILTERS = {
  upper: (text) => text.toUpperCase(),
  escape: (text) => text.replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;"),
  money: (cents) => `${Math.floor(cents / 100)}.${String(cents % 100).padStart(2, "0")}`,
};

function render(nodes, scopes, out) {
  for (const node of nodes) {
    if (node.kind === "text") {
      out.push(node.text);
    } else if (node.kind === "value") {
      out.push(node.filters.reduce((value, name) => FILTERS[name](value), lookUp(node.path, scopes)));
    } else if (node.kind === "for") {
      lookUp(node.path, scopes).forEach((item, i) => {
        render(node.body, [...scopes, { [node.name]: item, index: String(i + 1) }], out);
      });
    } else {
      const value = lookUp(node.path, scopes);
      render(value.length > 0 && value !== "0" ? node.body : node.other, scopes, out);
    }
  }
}

function fill(template, data) {
  const out = [];
  render(template, [data], out);
  return out.join("");
}

class Random {
  constructor(seed) {
    this.state = seed;
  }

  below(limit) {
    this.state = (this.state * 16807) % 2147483647;
    return this.state % limit;
  }
}

const NAMES = ["Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio"];
const TAGS = ["new", "sale", "eco", "gift"];
const list = (length, make) => Array.from({ length }, (_, i) => make(i));

function makeShop(random, sections, products) {
  const product = () => ({
    name: NAMES[random.below(NAMES.length)],
    price: String(random.below(9000) + 100),
    stock: String(random.below(5)),
    tags: list(random.below(3), () => TAGS[random.below(TAGS.length)]),
  });
  return {
    title: `Shop ${random.below(1000)}`,
    owner: "Ana",
    sections: list(sections, (i) => ({ name: `Part <${i}>`, products: list(random.below(products), product) })),
  };
}

const template = new Parser(fs.readFileSync(process.argv[2], "utf8")).block();
console.log(fill(template, makeShop(new Random(7), 3, 4)));
let [size, check] = [0, 0];
for (let seed = 1; seed <= 60; seed++) {
  const page = fill(template, makeShop(new Random(seed), 20, 30));
  size += page.length;
  for (const byte of Buffer.from(page)) check = (check * 31 + byte) % 1000000007;
}
console.log(`60 pages, ${size} letters, check ${check}`);
