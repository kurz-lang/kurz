import re
import sys

sys.setrecursionlimit(10000)


class Mistake(Exception):
    pass


SOURCE = """fn add(a: int, b: int): int = a + b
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
let end = )"""


class Parser:
    def __init__(self, line):
        self.tokens = re.findall(r'\d+|\w+|"[^"]*"|[=<>]=|\S', line) + [""]
        self.pos = 0

    def take(self):
        self.pos += 1
        return self.tokens[self.pos - 1]

    def expect(self, wanted):
        found = self.take()
        if found != wanted:
            raise Mistake(f"expected {wanted}, found {found or 'the end'}")

    def type(self):
        if self.tokens[self.pos] == "[":
            self.take()
            inner = self.type()
            self.expect("]")
            return f"[{inner}]"
        name = self.take()
        if name not in ("int", "bool", "text"):
            raise Mistake(f"unknown type {name}")
        return name

    def expression(self):
        if self.tokens[self.pos] == "if":
            self.take()
            test = self.expression()
            self.expect("then")
            yes = self.expression()
            self.expect("else")
            return ("if", test, yes, self.expression())
        return self.binary(0)

    LEVELS = [("or",), ("and",), ("==", "<", ">", "<=", ">="), ("+", "-"), ("*", "/")]

    def binary(self, level):
        if level == len(self.LEVELS):
            return self.after(self.value())
        left = self.binary(level + 1)
        while self.tokens[self.pos] in self.LEVELS[level]:
            sign = self.take()
            left = ("binary", sign, left, self.binary(level + 1))
        return left

    def many(self, end):
        parts = []
        while self.tokens[self.pos] != end:
            if parts:
                self.expect(",")
            parts.append(self.expression())
        self.take()
        return parts

    def after(self, value):
        while self.tokens[self.pos] == "[":
            self.take()
            value = ("index", value, self.expression())
            self.expect("]")
        return value

    def value(self):
        token = self.take()
        if token.isdigit():
            return ("known", "int")
        if token[:1] == '"':
            return ("known", "text")
        if token in ("true", "false"):
            return ("known", "bool")
        if token == "not":
            return ("not", self.after(self.value()))
        if token == "[":
            return ("list", self.many("]"))
        if token == "(":
            inner = self.expression()
            self.expect(")")
            return inner
        if not re.fullmatch(r"[a-z]\w*", token):
            raise Mistake(f"expected a value, found {token or 'the end'}")
        if self.tokens[self.pos] == "(":
            self.take()
            return ("call", token, self.many(")"))
        return ("name", token)


class Checker:
    def __init__(self):
        self.names = {}
        self.functions = {}

    def want(self, node, wanted, place, names):
        found = self.type_of(node, names)
        if found != wanted:
            raise Mistake(f"{place} must be {wanted}, not {found}")

    def type_of(self, node, names):
        match node:
            case ("known", type):
                return type
            case ("name", name):
                if name not in names:
                    raise Mistake(f"unknown name {name}")
                return names[name]
            case ("not", inner):
                self.want(inner, "bool", "what follows not", names)
                return "bool"
            case ("list", items):
                if not items:
                    raise Mistake("an empty list has no type")
                type = self.type_of(items[0], names)
                for item in items[1:]:
                    self.want(item, type, "every item", names)
                return f"[{type}]"
            case ("index", value, at):
                type = self.type_of(value, names)
                if type[0] != "[":
                    raise Mistake(f"{type} has no items")
                self.want(at, "int", "a position", names)
                return type[1:-1]
            case ("if", test, yes, no):
                self.want(test, "bool", "the test", names)
                type = self.type_of(yes, names)
                self.want(no, type, "the else part", names)
                return type
            case ("call", name, inputs):
                if name not in self.functions:
                    raise Mistake(f"unknown function {name}")
                wanted, result = self.functions[name]
                if len(inputs) != len(wanted):
                    raise Mistake(f"{name} needs {len(wanted)} inputs, not {len(inputs)}")
                for i, (node, type) in enumerate(zip(inputs, wanted)):
                    self.want(node, type, f"input {i + 1} of {name}", names)
                return result
            case ("binary", sign, left, right):
                type = self.type_of(left, names)
                if sign in ("and", "or"):
                    if type != "bool":
                        raise Mistake(f"{sign} needs bool, not {type}")
                elif sign != "==" and type != "int" and not (sign == "+" and type == "text"):
                    raise Mistake(f"{sign} does not work with {type}")
                self.want(right, type, f"the right side of {sign}", names)
                return type if sign in "+-*/" else "bool"

    def line(self, source):
        parser = Parser(source)
        if parser.take() == "let":
            name = parser.take()
            parser.expect("=")
            node = parser.expression()
            self.names[name] = type = self.type_of(node, self.names)
            return f"{name}: {type}"
        name = parser.take()
        parser.expect("(")
        inputs = {}
        while parser.tokens[parser.pos] != ")":
            if inputs:
                parser.expect(",")
            input = parser.take()
            parser.expect(":")
            inputs[input] = parser.type()
        parser.take()
        parser.expect(":")
        result = parser.type()
        parser.expect("=")
        self.functions[name] = (list(inputs.values()), result)
        self.want(parser.expression(), result, f"the result of {name}", self.names | inputs)
        return f"{name}: ({', '.join(inputs.values())}) to {result}"


checker = Checker()
for i, line in enumerate(SOURCE.split("\n")):
    try:
        print(checker.line(line))
    except Mistake as problem:
        print(f"line {i + 1}: {problem}")
lines, mistakes = 0, 0
for _ in range(1500):
    checker = Checker()
    for line in SOURCE.split("\n"):
        lines += 1
        try:
            checker.line(line)
        except Mistake:
            mistakes += 1
print(f"{lines} lines, {mistakes} mistakes")
