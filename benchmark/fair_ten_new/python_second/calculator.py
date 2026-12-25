import operator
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
TOKEN_PATTERN = re.compile(r"\s*(?:(?P<number>\d+)|(?P<name>[A-Za-z_]\w*)|(?P<sign>\S))")
OPERATORS = {
    "+": operator.add,
    "-": operator.sub,
    "*": operator.mul,
    "/": operator.floordiv,
}
SIGNS = {*OPERATORS, "(", ")", "="}


class RandomGenerator:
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

    def evaluate(self, names):
        return self.value


@dataclass
class Name:
    name: str

    def evaluate(self, names):
        if self.name not in names:
            raise FormulaError(f"unknown name {self.name}")
        return names[self.name]


@dataclass
class Negation:
    operand: object

    def evaluate(self, names):
        return -self.operand.evaluate(names)


@dataclass
class BinaryOperation:
    sign: str
    left: object
    right: object

    def evaluate(self, names):
        left = self.left.evaluate(names)
        right = self.right.evaluate(names)
        if self.sign == "/" and right == 0:
            raise FormulaError("division by zero")
        return OPERATORS[self.sign](left, right)


def tokenize(line):
    tokens = []
    for match in TOKEN_PATTERN.finditer(line):
        token = Token(match.lastgroup, match[match.lastgroup])
        if token.kind == "sign" and token.text not in SIGNS:
            raise FormulaError(f"unknown sign {token.text}")
        tokens.append(token)
    return tokens


class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.position = 0

    def parse(self):
        tree = self.parse_sum()
        if self.position < len(self.tokens):
            raise FormulaError(f"unexpected {self.tokens[self.position].text}")
        return tree

    def next_is(self, *signs):
        return self.position < len(self.tokens) and self.tokens[self.position].text in signs

    def take(self):
        if self.position == len(self.tokens):
            raise FormulaError("unexpected end")
        token = self.tokens[self.position]
        self.position += 1
        return token

    def parse_sum(self):
        return self.parse_operations(("+", "-"), self.parse_product)

    def parse_product(self):
        return self.parse_operations(("*", "/"), self.parse_value)

    def parse_operations(self, signs, parse_operand):
        tree = parse_operand()
        while self.next_is(*signs):
            sign = self.take().text
            tree = BinaryOperation(sign, tree, parse_operand())
        return tree

    def parse_value(self):
        token = self.take()
        if token.kind == "number":
            return Number(int(token.text))
        if token.kind == "name":
            return Name(token.text)
        if token.text == "-":
            return Negation(self.parse_value())
        if token.text == "(":
            tree = self.parse_sum()
            if not self.next_is(")"):
                raise FormulaError("expected )")
            self.take()
            return tree
        raise FormulaError(f"unexpected {token.text}")


def calculate(line, names):
    tokens = tokenize(line)
    target = None
    if len(tokens) >= 2 and tokens[0].kind == "name" and tokens[1].text == "=":
        target = tokens[0].text
        tokens = tokens[2:]
    value = Parser(tokens).parse().evaluate(names)
    if target is not None:
        names[target] = value
    return value


def make_long_formula(length):
    random = RandomGenerator()
    parts = [str(random.next(100))]
    for _ in range(length - 1):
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

    formula = make_long_formula(400)
    for _ in range(400):
        value = calculate(formula, names)
    print(value)


if __name__ == "__main__":
    main()
