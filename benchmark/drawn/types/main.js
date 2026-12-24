class Mistake extends Error {}

const SOURCE = `fn add(a: int, b: int): int = a + b
fn is_big(n: int): bool = n > 100
fn pick(yes: bool, a: text, b: text): text = if yes then a else b
let total = add(3, 4 * 5) - 1
let name = pick(is_big(total), "big", "small")
let bad = total + name
let worse = add(1)
let list = [1, 2, total]
let first = list[0] + 1
let mixed = [1, "two"]
let odd = if total then 1 else 2
let both = if is_big(3) and not (total == 4) then list else [5]
let label = "n" + "m"
fn twice(n: int): text = n * 2
let lost = missing + 1
let same = [is_big(1)] == [true]
let deep = [[1], [2, 3]][1][0] * 2
let end = )`.split("\n");
const LEVELS = [["or"], ["and"], ["==", "<", ">", "<=", ">="], ["+", "-"], ["*", "/"]];

class Parser {
  pos = 0;

  constructor(line) {
    this.tokens = [...line.match(/\d+|\w+|"[^"]*"|[=<>]=|\S/g), ""];
  }

  get next() {
    return this.tokens[this.pos];
  }

  take() {
    return this.tokens[this.pos++];
  }

  expect(wanted) {
    const found = this.take();
    if (found !== wanted) throw new Mistake(`expected ${wanted}, found ${found || "the end"}`);
  }

  type() {
    const name = this.take();
    if (name === "[") {
      const inner = this.type();
      this.expect("]");
      return `[${inner}]`;
    }
    if (!["int", "bool", "text"].includes(name)) throw new Mistake(`unknown type ${name}`);
    return name;
  }

  expression() {
    if (this.next !== "if") return this.binary(0);
    this.take();
    const test = this.expression();
    this.expect("then");
    const yes = this.expression();
    this.expect("else");
    return { kind: "if", test, yes, no: this.expression() };
  }

  binary(level) {
    if (level === LEVELS.length) return this.after(this.value());
    let left = this.binary(level + 1);
    while (LEVELS[level].includes(this.next)) {
      const sign = this.take();
      left = { kind: "binary", sign, left, right: this.binary(level + 1) };
    }
    return left;
  }

  many(end) {
    const parts = [];
    while (this.next !== end) {
      if (parts.length) this.expect(",");
      parts.push(this.expression());
    }
    this.take();
    return parts;
  }

  after(value) {
    while (this.next === "[") {
      this.take();
      value = { kind: "index", value, at: this.expression() };
      this.expect("]");
    }
    return value;
  }

  value() {
    const token = this.take();
    if (/^\d/.test(token)) return { kind: "known", type: "int" };
    if (token.startsWith('"')) return { kind: "known", type: "text" };
    if (token === "true" || token === "false") return { kind: "known", type: "bool" };
    if (token === "not") return { kind: "not", inner: this.after(this.value()) };
    if (token === "[") return { kind: "list", items: this.many("]") };
    if (token === "(") {
      const inner = this.expression();
      this.expect(")");
      return inner;
    }
    if (!/^[a-z]\w*$/.test(token)) throw new Mistake(`expected a value, found ${token || "the end"}`);
    if (this.next !== "(") return { kind: "name", name: token };
    this.take();
    return { kind: "call", name: token, inputs: this.many(")") };
  }
}

class Checker {
  names = {};
  functions = {};

  want(node, wanted, place, names) {
    const found = this.typeOf(node, names);
    if (found !== wanted) throw new Mistake(`${place} must be ${wanted}, not ${found}`);
  }

  typeOf(node, names) {
    switch (node.kind) {
      case "known":
        return node.type;
      case "name":
        if (!(node.name in names)) throw new Mistake(`unknown name ${node.name}`);
        return names[node.name];
      case "not":
        this.want(node.inner, "bool", "what follows not", names);
        return "bool";
      case "list": {
        if (!node.items.length) throw new Mistake("an empty list has no type");
        const type = this.typeOf(node.items[0], names);
        for (const item of node.items.slice(1)) this.want(item, type, "every item", names);
        return `[${type}]`;
      }
      case "index": {
        const type = this.typeOf(node.value, names);
        if (type[0] !== "[") throw new Mistake(`${type} has no items`);
        this.want(node.at, "int", "a position", names);
        return type.slice(1, -1);
      }
      case "if": {
        this.want(node.test, "bool", "the test", names);
        const type = this.typeOf(node.yes, names);
        this.want(node.no, type, "the else part", names);
        return type;
      }
      case "call": {
        const { name, inputs } = node;
        if (!(name in this.functions)) throw new Mistake(`unknown function ${name}`);
        const { wanted, result } = this.functions[name];
        if (inputs.length !== wanted.length) throw new Mistake(`${name} needs ${wanted.length} inputs, not ${inputs.length}`);
        inputs.forEach((input, i) => this.want(input, wanted[i], `input ${i + 1} of ${name}`, names));
        return result;
      }
      case "binary": {
        const { sign, left, right } = node;
        const type = this.typeOf(left, names);
        if (sign === "and" || sign === "or") {
          if (type !== "bool") throw new Mistake(`${sign} needs bool, not ${type}`);
        } else if (sign !== "==" && type !== "int" && !(sign === "+" && type === "text")) {
          throw new Mistake(`${sign} does not work with ${type}`);
        }
        this.want(right, type, `the right side of ${sign}`, names);
        return "+-*/".includes(sign) ? type : "bool";
      }
    }
  }

  line(source) {
    const parser = new Parser(source);
    const isLet = parser.take() === "let";
    const name = parser.take();
    if (isLet) {
      parser.expect("=");
      const type = this.typeOf(parser.expression(), this.names);
      this.names[name] = type;
      return `${name}: ${type}`;
    }
    parser.expect("(");
    const inputs = {};
    let first = true;
    while (parser.next !== ")") {
      if (!first) parser.expect(",");
      first = false;
      const input = parser.take();
      parser.expect(":");
      inputs[input] = parser.type();
    }
    parser.take();
    parser.expect(":");
    const result = parser.type();
    parser.expect("=");
    const wanted = Object.values(inputs);
    this.functions[name] = { wanted, result };
    this.want(parser.expression(), result, `the result of ${name}`, { ...this.names, ...inputs });
    return `${name}: (${wanted.join(", ")}) to ${result}`;
  }
}

let checker = new Checker();
SOURCE.forEach((line, i) => {
  try {
    console.log(checker.line(line));
  } catch (problem) {
    if (!(problem instanceof Mistake)) throw problem;
    console.log(`line ${i + 1}: ${problem.message}`);
  }
});
let lines = 0, mistakes = 0;
for (let n = 0; n < 1500; n++) {
  checker = new Checker();
  for (const line of SOURCE) {
    lines++;
    try {
      checker.line(line);
    } catch (problem) {
      if (!(problem instanceof Mistake)) throw problem;
      mistakes++;
    }
  }
}
console.log(`${lines} lines, ${mistakes} mistakes`);
