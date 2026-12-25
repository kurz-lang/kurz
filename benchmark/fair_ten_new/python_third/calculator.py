import re
from dataclasses import dataclass

LINES = [
    "a = 3 + 4 * 2",
    "b = (a - 1) / 3",
    "a * b - -2",
    "7 / (a - 11)",
    "c + 1",
    "2 * (3 + 4",
    "-(-a) * -(2 + b)",
    "100 - 10 - 5",
    "100 / 7 / 2",
    "d = a * a * a - b",
    "d - 1000 * (b + 1",
    "5 5",
    "* 3",
    "e = d / -7",
    "e",
    "4 $ 4",
]
TOKEN = re.compile(r"\s*(?:(?P<number>\d+)|(?P<name>[A-Za-z_]\w*)|(?P<sign>\S))")
SIGNS = "+-*/()="


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class FormulaError(Exception):
    pass


@dataclass
class Token:
    kind: str
    text: str


@dataclass
class Number:
    value: int


@dataclass
class Name:
    name: str


@dataclass
class Negate:
    operand: Node


@dataclass
class Binary:
    sign: str
    left: Node
    right: Node


type Node = Number | Name | Negate | Binary


def tokenize(line):
    tokens = []
    for match in TOKEN.finditer(line):
        token = Token(match.lastgroup, match[match.lastgroup])
        if token.kind == "sign" and token.text not in SIGNS:
            raise FormulaError(f"unknown sign {token.text}")
        tokens.append(token)
    return tokens


class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.position = 0

    def peek(self):
        if self.position < len(self.tokens):
            return self.tokens[self.position].text
        return None

    def take(self):
        if self.position == len(self.tokens):
            raise FormulaError("unexpected end")
        token = self.tokens[self.position]
        self.position += 1
        return token

    def parse(self):
        tree = self.sum()
        if self.peek() is not None:
            raise FormulaError(f"unexpected {self.peek()}")
        return tree

    def sum(self):
        return self.binary(("+", "-"), self.product)

    def product(self):
        return self.binary(("*", "/"), self.value)

    def binary(self, signs, parse_operand):
        tree = parse_operand()
        while self.peek() in signs:
            sign = self.take().text
            tree = Binary(sign, tree, parse_operand())
        return tree

    def value(self):
        match self.take():
            case Token("number", text):
                return Number(int(text))
            case Token("name", text):
                return Name(text)
            case Token("sign", "-"):
                return Negate(self.value())
            case Token("sign", "("):
                tree = self.sum()
                if self.peek() != ")":
                    raise FormulaError("expected )")
                self.take()
                return tree
            case token:
                raise FormulaError(f"unexpected {token.text}")


def evaluate(tree, names):
    match tree:
        case Number(value):
            return value
        case Name(name):
            if name not in names:
                raise FormulaError(f"unknown name {name}")
            return names[name]
        case Negate(operand):
            return -evaluate(operand, names)
        case Binary(sign, left_tree, right_tree):
            left = evaluate(left_tree, names)
            right = evaluate(right_tree, names)
            match sign:
                case "+":
                    return left + right
                case "-":
                    return left - right
                case "*":
                    return left * right
                case "/":
                    if right == 0:
                        raise FormulaError("division by zero")
                    return left // right


def calculate(line, names):
    tokens = tokenize(line)
    match tokens:
        case [Token("name", target), Token("sign", "="), *formula]:
            names[target] = evaluate(Parser(formula).parse(), names)
            return names[target]
        case _:
            return evaluate(Parser(tokens).parse(), names)


def make_long_formula():
    random = Random()
    parts = [str(random.next(100))]
    for _ in range(399):
        parts.append("+-*"[random.next(3)])
        parts.append(str(random.next(100)))
    return " ".join(parts)


def main():
    names = {}
    for line in LINES:
        try:
            result = calculate(line, names)
        except FormulaError as error:
            result = error
        print(f"{line} -> {result}")

    formula = make_long_formula()
    for _ in range(400):
        value = calculate(formula, names)
    print(value)


if __name__ == "__main__":
    main()
