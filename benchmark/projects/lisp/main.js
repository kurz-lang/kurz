// A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
// Symbols are texts of JavaScript, the empty list is null
const fs = require("fs");

class Pair {
  constructor(first, rest) {
    this.first = first;
    this.rest = rest;
  }
}

class Lambda {
  constructor(names, body, scope) {
    this.names = names;
    this.body = body;
    this.scope = scope;
  }
}

class Scope {
  constructor(outer) {
    this.values = new Map();
    this.outer = outer;
  }

  get(name) {
    for (let scope = this; scope; scope = scope.outer) {
      const value = scope.values.get(name);
      if (value !== undefined) return value;
    }
    throw new Error(`${name} is not defined`);
  }
}

function items(list) {
  const result = [];
  for (; list; list = list.rest) result.push(list.first);
  return result;
}

const makeList = (...values) => values.reduceRight((rest, value) => new Pair(value, rest), null);

class Parser {
  constructor(source) {
    this.tokens = source.match(/[()]|[^\s()]+/g);
    this.pos = 0;
  }

  value() {
    const token = this.tokens[this.pos++];
    if (token === "(") {
      const values = [];
      while (this.tokens[this.pos] !== ")") values.push(this.value());
      this.pos++;
      return makeList(...values);
    }
    if (token === "true" || token === "false") return token === "true";
    return /^\d+$/.test(token) ? Number(token) : token;
  }
}

const BUILT_IN = {
  "+": (a, b) => a + b,
  "-": (a, b) => a - b,
  "*": (a, b) => a * b,
  "/": (a, b) => Math.floor(a / b),
  mod: (a, b) => a % b,
  "<": (a, b) => a < b,
  "=": (a, b) => a === b,
  not: (a) => !a,
  cons: (a, b) => new Pair(a, b),
  first: (a) => a.first,
  rest: (a) => a.rest,
  "empty?": (a) => a === null,
  list: makeList,
};

function evaluate(code, scope) {
  for (;;) { // a call in the last place goes round again instead of deeper
    if (typeof code === "string") return scope.get(code);
    if (!(code instanceof Pair)) return code;
    const { first: name, rest } = code;
    if (name === "quote") return rest.first;
    if (name === "if") {
      code = evaluate(rest.first, scope) ? rest.rest.first : rest.rest.rest.first;
      continue;
    }
    if (name === "define") {
      scope.values.set(rest.first, evaluate(rest.rest.first, scope));
      return null;
    }
    if (name === "lambda") return new Lambda(items(rest.first), rest.rest.first, scope);
    const called = evaluate(name, scope);
    const inputs = [];
    for (let x = rest; x; x = x.rest) inputs.push(evaluate(x.first, scope));
    if (!(called instanceof Lambda)) return called(...inputs);
    scope = new Scope(called.scope);
    called.names.forEach((name, i) => scope.values.set(name, inputs[i]));
    code = called.body;
  }
}

function show(value) {
  if (value === null || value instanceof Pair) return `(${items(value).map(show).join(" ")})`;
  return String(value);
}

const parser = new Parser(fs.readFileSync(process.argv[2], "utf8"));
const top = new Scope(null);
top.values = new Map(Object.entries(BUILT_IN));
while (parser.pos < parser.tokens.length) {
  const code = parser.value();
  const result = evaluate(code, top);
  if (code?.first !== "define") console.log(show(result));
}
