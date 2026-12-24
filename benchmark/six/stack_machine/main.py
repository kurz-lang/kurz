# Compiles a small language to instructions and runs them.
import re
from dataclasses import dataclass


@dataclass
class Number:
    value: int


@dataclass
class Variable:
    name: str


@dataclass
class Binary:
    sign: str
    left: object
    right: object


@dataclass
class Set:
    name: str
    value: object


@dataclass
class While:
    test: object
    body: list


@dataclass
class If:
    test: object
    body: list
    other: list


@dataclass
class Print:
    value: object


LEVELS = [["==", "<", ">"], ["+", "-"], ["*", "/", "%"]]


class Parser:
    def __init__(self, source):
        self.tokens = re.findall(r"\w+|==|[^\s\w]", source) + [""]
        self.pos = 0

    def next(self):
        self.pos += 1
        return self.tokens[self.pos - 1]

    def expect(self, token):
        found = self.next()
        if found != token:
            raise SyntaxError(f"expected {token}, not {found}")

    def expression(self, level=0):
        if level == len(LEVELS):
            token = self.next()
            if token == "(":
                inner = self.expression()
                self.expect(")")
                return inner
            return Number(int(token)) if token.isdigit() else Variable(token)
        left = self.expression(level + 1)
        while self.tokens[self.pos] in LEVELS[level]:
            left = Binary(self.next(), left, self.expression(level + 1))
        return left

    def block(self):
        self.expect("{")
        body = []
        while self.tokens[self.pos] != "}":
            body.append(self.statement())
        self.next()
        return body

    def statement(self):
        word = self.next()
        if word == "while":
            return While(self.expression(), self.block())
        if word == "if":
            test, body = self.expression(), self.block()
            other = []
            if self.tokens[self.pos] == "else":
                self.next()
                other = self.block()
            return If(test, body, other)
        if word == "print":
            node = Print(self.expression())
        else:
            self.expect("=")
            node = Set(word, self.expression())
        self.expect(";")
        return node


class Compiler:
    def __init__(self):
        self.code = []
        self.names = []

    def emit(self, name, value=0):
        self.code.append([name, value])
        return len(self.code) - 1

    def place(self, name):
        if name not in self.names:
            self.names.append(name)
        return self.names.index(name)

    def compile(self, node):
        match node:
            case Number(value):
                self.emit("push", value)
            case Variable(name):
                self.emit("load", self.place(name))
            case Binary(sign, left, right):
                self.compile(left)
                self.compile(right)
                self.emit(sign)
            case Set(name, value):
                self.compile(value)
                self.emit("store", self.place(name))
            case While(test, body):
                start = len(self.code)
                self.compile(test)
                leave = self.emit("jump_if_zero")
                self.block(body)
                self.emit("jump", start)
                self.code[leave][1] = len(self.code)
            case If(test, body, other):
                self.compile(test)
                skip = self.emit("jump_if_zero")
                self.block(body)
                leave = self.emit("jump")
                self.code[skip][1] = len(self.code)
                self.block(other)
                self.code[leave][1] = len(self.code)
            case Print(value):
                self.compile(value)
                self.emit("print")

    def block(self, body):
        for node in body:
            self.compile(node)


def run(code, size):
    stack = []
    values = [0] * size
    pos = steps = 0
    while pos < len(code):
        name, value = code[pos]
        pos += 1
        steps += 1
        if name == "push":
            stack.append(value)
        elif name == "load":
            stack.append(values[value])
        elif name == "store":
            values[value] = stack.pop()
        elif name == "jump":
            pos = value
        elif name == "jump_if_zero":
            if stack.pop() == 0:
                pos = value
        elif name == "print":
            print(stack.pop())
        else:
            b, a = stack.pop(), stack.pop()
            if name == "+":
                stack.append(a + b)
            elif name == "-":
                stack.append(a - b)
            elif name == "*":
                stack.append(a * b)
            elif name == "/":
                stack.append(a // b)
            elif name == "%":
                stack.append(a % b)
            elif name == "<":
                stack.append(int(a < b))
            elif name == ">":
                stack.append(int(a > b))
            else:
                stack.append(int(a == b))
    return steps


SOURCE = """
n = 1; longest = 0; best = 0;
while n < 3000 {
    x = n; steps = 0;
    while x > 1 {
        if x % 2 == 0 { x = x / 2; } else { x = 3 * x + 1; }
        steps = steps + 1;
    }
    if steps > longest { longest = steps; best = n; }
    n = n + 1;
}
print best; print longest; print (2 + 3) * 4 - 10 / 3;
"""
parser = Parser(SOURCE)
program = []
while parser.tokens[parser.pos]:
    program.append(parser.statement())
compiler = Compiler()
compiler.block(program)
for i, (name, value) in enumerate(compiler.code[:12]):
    print(f"{i:>3} {name:<13}{value}")
print(f"{len(compiler.code)} instructions, {run(compiler.code, len(compiler.names))} steps")
