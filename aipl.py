"""The AIPL compiler: turns .aipl source into LLVM code, then runs it or creates a native program.

    python aipl.py run game.aipl       run straight from memory, without creating a program file
    python aipl.py build game.aipl     create game.exe (or game)
    python aipl.py llvm game.aipl      show the generated LLVM code
"""

import ctypes
import hashlib
import importlib.metadata
import os
import platform
import re
import signal
import struct
import subprocess
import sys
import tempfile
import threading
from pathlib import Path
from typing import NamedTuple

KEYWORDS = set("if else for in while return and or not model use try fail".split())
LATER = {"model": "models", "use": "libraries", "try": "try"}
TYPES = ("Integer", "Decimal", "Boolean", "Text")
LLVM_TYPES = {"Integer": "i64", "Decimal": "double", "Boolean": "i1", "Text": "ptr", "Nothing": "void"}
STACK = 255 * 1024 * 1024  # bytes: room for functions that call themselves many times
BUILTINS = {"print", "ask", "ask_number", "random", "check"}
UNKNOWN = "?"  # not worked out yet: only seen before the last pass
NEVER = "!"  # fail(...) never gives a value


class AiplError(Exception):
    def __init__(self, line, message):
        super().__init__(message)
        self.line = line


# ---------------------------------------------------------------- words (lexer)

class Token(NamedTuple):
    kind: str  # number, decimal, text, name, symbol (keywords too), newline, indent, dedent, end
    value: str
    line: int


TOKEN = re.compile(r"""
    (?P<space>[ ]+|\#.*)
  | (?P<decimal>\d+\.\d+)
  | (?P<number>\d+)
  | (?P<name>[^\W\d]\w*)
  | (?P<symbol>\.\.<|\.\.|//|==|!=|<=|>=|\+=|-=|\*=|/=|=>|[-+*/%<>=():,.\[\]{}])
""", re.VERBOSE)


def read_text(source, start, line):
    """Return the position after the closing quote. Quotes inside {...} belong to the inner expression."""
    i, depth = start + 1, 0
    while i < len(source) and source[i] != "\n":
        c = source[i]
        if c == "\\" and depth == 0:
            i += 1
        elif c == "{":
            depth += 1
        elif c == "}" and depth:
            depth -= 1
        elif c == '"':
            if depth == 0:
                return i + 1
            i = read_text(source, i, line) - 1
        i += 1
    raise AiplError(line, 'this text has no closing "')


def tokenize(source, first_line=1, nested=False):
    tokens, indents, brackets, i, line = [], [0], 0, 0, first_line
    at_start = not nested
    while i < len(source):
        if at_start:
            width = re.compile(r"[ \t]*").match(source, i).group()
            i += len(width)
            if i >= len(source) or source[i] in "\n#":
                while i < len(source) and source[i] != "\n":
                    i += 1
                i += 1
                line += 1
                continue
            if "\t" in width:
                raise AiplError(line, "use spaces, not tabs, at the start of a line")
            if len(width) > indents[-1]:
                indents.append(len(width))
                tokens.append(Token("indent", "", line))
            while len(width) < indents[-1]:
                indents.pop()
                tokens.append(Token("dedent", "", line))
            if len(width) != indents[-1]:
                raise AiplError(line, "this line does not line up with any block above it")
            at_start = False
        if source[i] == "\n":
            if not brackets:
                tokens.append(Token("newline", "", line))
                at_start = True
            i += 1
            line += 1
            continue
        if source[i] == '"':
            end = read_text(source, i, line)
            tokens.append(Token("text", source[i + 1:end - 1], line))
            i = end
            continue
        match = TOKEN.match(source, i)
        if not match:
            raise AiplError(line, f"unexpected character {source[i]!r}")
        i = match.end()
        kind, value = match.lastgroup, match.group()
        if kind == "space":
            continue
        if value in KEYWORDS:
            kind = "symbol"
        brackets += (value in "([{") - (value in ")]}") if kind == "symbol" and len(value) == 1 else 0
        tokens.append(Token(kind, value, line))
    if not nested:
        if tokens and tokens[-1].kind != "newline":
            tokens.append(Token("newline", "", line))
        tokens += [Token("dedent", "", line)] * (len(indents) - 1)
    tokens.append(Token("end", "", line))
    return tokens


# ---------------------------------------------------------------- structure (parser)
# Every node is a tuple: (kind, line, ...)

class Function(NamedTuple):
    name: str
    line: int
    params: list  # (name, type or None)
    body: list


class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.i = 0
        self.functions = {}

    @property
    def now(self):
        return self.tokens[self.i]

    def at(self, *symbols):
        return self.now.kind == "symbol" and self.now.value in symbols

    def advance(self):
        self.i += 1
        return self.tokens[self.i - 1]

    def accept(self, *symbols):
        return self.advance() if self.at(*symbols) else None

    def describe(self):
        return {"newline": "the end of the line", "end": "the end", "indent": "an indented line",
                "dedent": "the end of the block", "text": "text"}.get(self.now.kind, f'"{self.now.value}"')

    def expect(self, symbol, where):
        if not self.at(symbol):
            raise AiplError(self.now.line, f'expected "{symbol}" {where}, but found {self.describe()}')
        return self.advance()

    def name(self, what):
        if self.now.kind != "name":
            raise AiplError(self.now.line, f"expected {what}, but found {self.describe()}")
        return self.advance().value

    def program(self):
        body = []
        while self.now.kind != "end":
            if self.starts_function():
                self.function()
                self.end_statement()
            else:
                body += self.statement_line()
        return body, self.functions

    def starts_function(self):
        if self.now.kind != "name" or self.tokens[self.i + 1].value != "(":
            return False
        depth, i = 0, self.i + 1
        while self.tokens[i].kind not in ("newline", "end"):
            if self.tokens[i].kind == "symbol":
                depth += (self.tokens[i].value == "(") - (self.tokens[i].value == ")")
                if depth == 0:
                    following = self.tokens[i + 1]
                    return following.kind == "symbol" and following.value == "="
            i += 1
        return False

    def function(self):
        line, name = self.now.line, self.name("a function name")
        if name in BUILTINS or name in self.functions:
            raise AiplError(line, f'there is already a function called "{name}"')
        self.expect("(", "after the function name")
        params = []
        while not self.at(")"):
            param, kind = self.name("an input name"), None
            if param in [p for p, _ in params]:
                raise AiplError(line, f'two inputs are called "{param}"')
            if self.accept(":"):
                kind = self.name("a type")
                if kind not in TYPES:
                    raise AiplError(line, f'unknown type "{kind}"; the types so far are {", ".join(TYPES)}')
            params.append((param, kind))
            if not self.accept(","):
                break
        self.expect(")", "after the inputs")
        self.expect("=", "before the function's body")
        self.functions[name] = Function(name, line, params, self.block())

    def block(self):
        """One statement on the same line, or an indented group of statements."""
        if self.now.kind != "newline":
            return [self.statement()]
        self.advance()
        if self.now.kind != "indent":
            raise AiplError(self.now.line, "expected an indented block here")
        self.advance()
        body = []
        while self.now.kind != "dedent":
            body += self.statement_line()
        self.advance()
        return body

    def statement_line(self):
        if self.now.kind == "indent":
            raise AiplError(self.now.line, "this line is indented, but no block starts here")
        if self.starts_function():
            raise AiplError(self.now.line, "functions inside other blocks are not supported yet")
        body = [self.statement()]
        self.end_statement()
        return body

    def end_statement(self):
        if self.now.kind == "newline":
            self.advance()
        elif self.now.kind not in ("end", "dedent") and self.tokens[self.i - 1].kind != "dedent":
            raise AiplError(self.now.line, f"did not expect {self.describe()} here")

    def statement(self):
        token = self.now
        if self.accept("while"):
            test = self.expression()
            self.expect(":", 'after the "while" test')
            return "while", token.line, test, self.block()
        if self.accept("for"):
            name = self.name("a variable name")
            self.expect("in", "in this loop")
            if self.accept("("):
                span = self.range()
                self.expect(")", "after the range")
            else:
                span = self.range()
            self.expect(":", 'after the "for" range')
            return "for", token.line, name, span, self.block()
        if self.accept("return"):
            ends = self.now.kind in ("newline", "end", "dedent") or self.at("else")
            return "return", token.line, None if ends else self.expression()
        if token.kind == "name" and self.tokens[self.i + 1].kind == "symbol":
            operator = self.tokens[self.i + 1].value
            if operator in ("=", "+=", "-=", "*=", "/="):
                if token.value in BUILTINS or token.value in self.functions:
                    raise AiplError(token.line, f'"{token.value}" is a function, so it cannot be a variable')
                self.i += 2
                value = self.expression()
                if operator != "=":
                    value = "binary", token.line, operator[0], ("name", token.line, token.value), value
                return "set", token.line, token.value, value
        return "do", token.line, self.expression()

    def range(self):
        low = self.sum()
        if not self.at("..", "..<"):
            raise AiplError(self.now.line, "only ranges such as 1..10 work here so far")
        includes_end = self.advance().value == ".."
        return low, self.sum(), includes_end

    def expression(self):
        left = self.both()
        while token := self.accept("or"):
            left = "logic", token.line, "||", left, self.both()
        return left

    def both(self):
        left = self.negation()
        while token := self.accept("and"):
            left = "logic", token.line, "&&", left, self.negation()
        return left

    def negation(self):
        if token := self.accept("not"):
            return "not", token.line, self.negation()
        return self.comparison()

    def comparison(self):
        left = self.sum()
        compare = ("==", "!=", "<", "<=", ">", ">=")
        if token := self.accept(*compare):
            left = "compare", token.line, token.value, left, self.sum()
            if self.at(*compare):
                raise AiplError(token.line, "compare two values at a time; for a range, write: x in 1..10")
        elif token := self.accept("in"):
            left = "in", token.line, left, self.range()
        return left

    def sum(self):
        left = self.product()
        while token := self.accept("+", "-"):
            left = "binary", token.line, token.value, left, self.product()
        return left

    def product(self):
        left = self.unary()
        while token := self.accept("*", "/", "//", "%"):
            left = "binary", token.line, token.value, left, self.unary()
        return left

    def unary(self):
        if token := self.accept("-"):
            return "negative", token.line, self.unary()
        return self.value()

    def value(self):
        token = self.advance()
        line = token.line
        if token.kind == "number":
            if int(token.value) > 2**63 - 1:
                raise AiplError(line, "this number is too large")
            return "number", line, token.value
        if token.kind == "decimal":
            return "decimal", line, token.value
        if token.kind == "text":
            return "text", line, self.text_parts(token.value, line)
        if token.kind == "name":
            if token.value in ("true", "false"):
                return "boolean", line, token.value
            if self.accept("("):
                return "call", line, token.value, self.arguments()
            return "name", line, token.value
        if token.kind == "symbol":
            if token.value == "(":
                inner = self.expression()
                self.expect(")", "to close the bracket")
                return inner
            if token.value == "if":
                return self.condition(line)
            if token.value == "fail":
                self.expect("(", 'after "fail"')
                return "call", line, "fail", self.arguments()
            if token.value in LATER:
                raise AiplError(line, f"{LATER[token.value]} are not supported yet"
                                if token.value != "try" else '"try" is not supported yet')
            if token.value in "[{":
                raise AiplError(line, "lists and maps are not supported yet")
        self.i -= 1
        raise AiplError(line, f"expected a value, but found {self.describe()}")

    def arguments(self):
        values = []
        while not self.at(")"):
            values.append(self.expression())
            if not self.accept(","):
                break
        self.expect(")", "to end the call")
        return values

    def condition(self, line):
        test = self.expression()
        self.expect(":", 'after the "if" test')
        yes, no = self.block(), None
        if self.now.kind == "newline" and self.tokens[self.i + 1][:2] == ("symbol", "else"):
            self.advance()
        if self.accept("else"):
            if token := self.accept("if"):
                no = [("do", token.line, self.condition(token.line))]
            else:
                self.expect(":", 'after "else"')
                no = self.block()
        return "if", line, test, yes, no

    def text_parts(self, raw, line):
        """Split "Hi {name}" into plain text and (expression, format) pairs."""
        parts, plain, i = [], "", 0
        escapes = {"n": "\n", "t": "\t", '"': '"', "\\": "\\", "{": "{", "}": "}"}
        while i < len(raw):
            if raw[i] == "\\":
                if raw[i + 1] not in escapes:
                    raise AiplError(line, f'unknown escape "\\{raw[i + 1]}" in text')
                plain += escapes[raw[i + 1]]
                i += 2
            elif raw[i] == "{":
                start, depth, i = i + 1, 1, i + 1
                while depth and i < len(raw):
                    if raw[i] == '"':
                        i = read_text(raw, i, line)
                        continue
                    depth += (raw[i] == "{") - (raw[i] == "}")
                    i += 1
                if depth:
                    raise AiplError(line, "this text has a { without a }; write \\{ for a plain bracket")
                inner, style = raw[start:i - 1], None
                if match := re.search(r":(\+?\.\d{1,2}f)$", inner):
                    inner, style = inner[:match.start()], match.group(1)
                parser = Parser(tokenize(inner, line, nested=True))
                parts += [plain] * bool(plain) + [(parser.expression(), style)]
                plain = ""
                if parser.now.kind != "end":
                    raise AiplError(line, f"did not expect {parser.describe()} inside {{...}}")
            else:
                plain += raw[i]
                i += 1
        return parts + [plain] * bool(plain)


# ---------------------------------------------------------------- types and LLVM code

class Value(NamedTuple):
    type: str
    code: str  # an LLVM register or constant


class Scope:
    """The function (or main program) being compiled."""

    def __init__(self, function, types, result):
        self.function = function
        self.types = types  # variable types, kept between passes
        self.result = result  # result type from the previous pass
        self.defined = set()
        self.locals = set()
        self.returns = set()
        self.slots = []  # memory for temporary values, set aside when the function starts
        self.lines = []


def assigned(body):
    """Names given a value anywhere in these statements."""
    names = set()
    for node in body:
        if node[0] == "set":
            names.add(node[2])
        elif node[0] == "while":
            names |= assigned(node[3])
        elif node[0] == "for":
            names |= {node[2]} | assigned(node[4])
        elif node[0] == "do" and node[2][0] == "if":
            names |= assigned(node[2][3]) | assigned(node[2][4] or [])
    return names


class Compiler:
    """Works out types by repeating the whole program until nothing changes, then keeps the LLVM code."""

    def __init__(self, body, functions):
        self.body = body
        self.functions = functions
        self.main_types = {}
        self.shared = set()  # main variables that functions read
        self.instances = {}  # (function, input types) -> {"types", "result"}

    def compile(self):
        before = None
        while True:
            self.done, self.output, self.texts, self.count = set(), [], {}, 0
            self.main = self.scope = Scope(None, self.main_types, "Nothing")
            self.main.locals = assigned(self.body)
            self.block(self.body, tail=False)
            after = repr((self.main_types, self.shared, self.instances, self.done))
            if after == before:
                return self.assemble()
            before = after

    def assemble(self):
        for (name, _), info in self.instances.items():
            if info["result"] == UNKNOWN:
                raise AiplError(self.functions[name].line, f'cannot work out what "{name}" gives back')
        texts = [f"{name} = private unnamed_addr constant {value}" for value, name in self.texts.items()]
        shared = [f'@"g_{n}" = internal global {self.llvm(self.main_types[n])} {self.zero(self.main_types[n])}'
                  for n in sorted(self.shared) if n in self.main_types]
        own = [self.declare(n, t) for n, t in self.main_types.items() if n not in self.shared]
        main = ["define i32 @aipl_main() {", "    call void @rt_start()"] + own + self.main.slots + self.main.lines
        main += ["    call void @rt_end()", "    ret i32 0", "}"]
        return "\n".join(texts + shared + [""] + self.output + main) + "\n"

    def declare(self, name, kind):
        return f'    %"v_{name}" = alloca {self.llvm(kind)}'

    # writing code

    def emit(self, code):
        self.scope.lines.append("    " + code)

    def fresh(self):
        self.count += 1
        return str(self.count)

    def produce(self, kind, code):
        """Write an instruction that gives a value."""
        register = "%t" + self.fresh()
        self.emit(f"{register} = {code}")
        return Value(kind, register)

    def slot(self, kind):
        name = "%s" + self.fresh()
        self.scope.slots.append(f"    {name} = alloca {self.llvm(kind)}")
        return name

    def label(self, name):
        self.scope.lines.append(name + ":")

    def jump(self, name):
        self.emit(f"br label %{name}")

    def branch(self, test, yes, no):
        self.emit(f"br i1 {test.code}, label %{yes}, label %{no}")

    def leave(self, code):
        """Nothing after this runs, but LLVM still needs a label for whatever is written there."""
        self.emit(code)
        self.label("dead" + self.fresh())

    def call(self, kind, name, *values, line=None):
        inputs = [f"{self.llvm(v.type)} {v.code}" for v in values]
        inputs += [f"i32 {line}"] * (line is not None)
        code = f'call {self.llvm(kind)} @"{name}"({", ".join(inputs)})'
        if kind == "Nothing":
            self.emit(code)
            return Value(kind, "")
        return self.produce(kind, code)

    def text(self, text):
        data = text.encode("utf-8")
        shown = "".join(chr(b) if 32 <= b < 127 and b not in b'"\\' else f"\\{b:02X}" for b in data)
        value = f'[{len(data) + 1} x i8] c"{shown}\\00"'
        return Value("Text", self.texts.setdefault(value, f"@text{len(self.texts) + 1}"))

    @staticmethod
    def llvm(kind):
        return LLVM_TYPES.get(kind, "i64")

    @staticmethod
    def zero(kind):
        return {"Decimal": "0.0", "Boolean": "false", "Text": "null"}.get(kind, "0")

    # statements: each returns True if the code after it can never run

    def block(self, body, tail):
        for i, node in enumerate(body):
            if getattr(self, "do_" + node[0])(node, tail and i == len(body) - 1):
                return True
        return False

    def do_set(self, node, tail):
        _, line, name, expression = node
        value = self.expression(expression)
        self.needs_value(value, line)
        self.store(name, value, line)

    def store(self, name, value, line):
        old = self.scope.types.get(name, UNKNOWN)
        new = self.join(old, value.type)
        if new is None:
            raise AiplError(line, f'"{name}" already holds {self.a(old)}, so it cannot become {self.a(value.type)}')
        if new not in (UNKNOWN, NEVER):
            self.scope.types[name] = new
            self.emit(f"store {self.llvm(new)} {self.convert(value, new).code}, ptr {self.variable(name)}")
        self.scope.defined.add(name)

    def variable(self, name):
        return f'@"g_{name}"' if self.scope is self.main and name in self.shared else f'%"v_{name}"'

    def do_while(self, node, tail):
        _, line, test, body = node
        n = self.fresh()
        self.jump(f"while{n}")
        self.label(f"while{n}")
        self.branch(self.boolean(test, line, 'the "while" test'), f"body{n}", f"end{n}")
        self.label(f"body{n}")
        before = set(self.scope.defined)
        self.block(body, tail=False)
        self.scope.defined = before
        self.jump(f"while{n}")
        self.label(f"end{n}")

    def do_for(self, node, tail):
        _, line, name, (low, high, includes_end), body = node
        low, high = self.expression(low), self.expression(high)
        for value in low, high:
            if value.type not in ("Integer", UNKNOWN):
                raise AiplError(line, f"a loop range needs whole numbers, not {self.a(value.type)}")
        n, counter = self.fresh(), self.slot("Integer")
        self.emit(f"store i64 {low.code}, ptr {counter}")
        test = self.produce("Boolean", f"icmp {'sle' if includes_end else 'slt'} i64 {low.code}, {high.code}")
        self.branch(test, f"start{n}", f"end{n}")
        self.label(f"start{n}")
        # stopping at the last number itself avoids counting past the largest number
        last = high if includes_end else self.produce("Integer", f"sub i64 {high.code}, 1")
        self.jump(f"for{n}")
        self.label(f"for{n}")
        before = set(self.scope.defined)
        self.store(name, self.produce("Integer", f"load i64, ptr {counter}"), line)
        self.block(body, tail=False)
        self.scope.defined = before
        now = self.produce("Integer", f"load i64, ptr {counter}")
        more = self.produce("Boolean", f"icmp ne i64 {now.code}, {last.code}")
        self.branch(more, f"next{n}", f"end{n}")
        self.label(f"next{n}")
        following = self.produce("Integer", f"add i64 {now.code}, 1")
        self.emit(f"store i64 {following.code}, ptr {counter}")
        self.jump(f"for{n}")
        self.label(f"end{n}")

    def do_return(self, node, tail):
        _, line, expression = node
        if self.scope is self.main:
            raise AiplError(line, '"return" only works inside a function')
        if expression is None:
            self.scope.returns.add("Nothing")
            self.leave("ret void")
            return True
        value = self.expression(expression)
        self.needs_value(value, line)
        self.give(value)
        return True

    def give(self, value):
        self.scope.returns.add(value.type)
        wanted = self.scope.result
        if wanted == "Nothing":  # only a value that never arrives can get here in the last pass
            self.leave("ret void")
        else:
            self.leave(f"ret {self.llvm(wanted)} {self.convert(value, wanted).code}")

    def do_do(self, node, tail):
        _, line, expression = node
        if expression[0] == "if":
            return self.choose(expression, tail)
        value = self.expression(expression)
        if tail and value.type != "Nothing":
            self.give(value)
            return True
        if not tail and expression[0] != "call":
            raise AiplError(line, "this value is not used; print it, store it or remove it")
        return value.type == NEVER

    def choose(self, node, tail):
        _, line, test, yes, no = node
        test = self.boolean(test, line, 'the "if" test')
        before, n = set(self.scope.defined), self.fresh()
        self.branch(test, f"yes{n}", f"no{n}")
        self.label(f"yes{n}")
        yes_ends = self.block(yes, tail)
        self.jump(f"end{n}")
        yes_defined, self.scope.defined = self.scope.defined, set(before)
        self.label(f"no{n}")
        no_ends = self.block(no, tail) if no else False
        self.jump(f"end{n}")
        self.label(f"end{n}")
        no_defined = self.scope.defined
        self.scope.defined = (no_defined if yes_ends else yes_defined if no_ends else yes_defined & no_defined)
        return yes_ends and no_ends

    # functions

    def call_function(self, name, arguments, line):
        function = self.functions[name]
        if len(arguments) != len(function.params):
            inputs = ", ".join(p for p, _ in function.params)
            raise AiplError(line, f"{name}({inputs}) needs {len(function.params)} inputs, but got {len(arguments)}")
        values = []
        for value, (param, wanted) in zip(arguments, function.params):
            self.needs_value(value, line)
            if wanted and self.join(value.type, wanted) != wanted:
                raise AiplError(line, f'"{param}" must be {self.a(wanted)}, not {self.a(value.type)}')
            values.append(self.convert(value, wanted) if wanted else value)
        types = tuple(v.type for v in values)
        if UNKNOWN in types or NEVER in types:
            return Value(UNKNOWN, "0")
        key = name, types
        info = self.instances.setdefault(key, {"types": {}, "result": UNKNOWN})
        full_name = f"f_{name}" + "".join("_" + t for t in types)
        if key not in self.done:
            self.done.add(key)
            self.compile_function(function, types, info, full_name)
        return self.call(info["result"], full_name, *values)

    def compile_function(self, function, types, info, full_name):
        outer, self.scope = self.scope, Scope(function, info["types"], info["result"])
        scope = self.scope
        params = [p for p, _ in function.params]
        scope.locals = set(params) | assigned(function.body)
        scope.defined = set(params)
        for param, kind in zip(params, types):
            scope.types[param] = self.join(scope.types.get(param, UNKNOWN), kind)
            # a whole-number input that later becomes a decimal is converted here
            value = self.convert(Value(kind, f'%"p_{param}"'), scope.types[param])
            self.emit(f'store {self.llvm(value.type)} {value.code}, ptr %"v_{param}"')
        if not self.block(function.body, tail=True):
            scope.returns.add("Nothing")
        result = UNKNOWN
        for kind in sorted(scope.returns):
            joined = self.join(result, kind)
            if joined is None:
                if "Nothing" in (result, kind):
                    raise AiplError(function.line, f'"{function.name}" gives a value in some cases but not in others')
                raise AiplError(function.line, f'"{function.name}" gives {self.a(result)} in one case '
                                               f"and {self.a(kind)} in another")
            result = joined
        info["result"] = "Nothing" if result == NEVER else result
        self.emit("ret void" if info["result"] == "Nothing" else "unreachable")
        self.scope = outer
        inputs = ", ".join(f'{self.llvm(t)} %"p_{p}"' for p, t in zip(params, types))
        self.output.append(f'define internal {self.llvm(info["result"])} @"{full_name}"({inputs}) {{')
        self.output += [self.declare(n, t) for n, t in scope.types.items()] + scope.slots + scope.lines + ["}", ""]

    # expressions

    def expression(self, node):
        return getattr(self, "get_" + node[0])(node)

    def get_number(self, node):
        return Value("Integer", str(int(node[2])))

    def get_decimal(self, node):
        return Value("Decimal", "0x" + struct.pack(">d", float(node[2])).hex().upper())

    def get_boolean(self, node):
        return Value("Boolean", node[2])

    def get_name(self, node):
        _, line, name = node
        scope = self.scope
        if name in scope.locals:
            if name not in scope.defined:
                raise AiplError(line, f'"{name}" may not have a value yet')
            kind, place = scope.types.get(name, UNKNOWN), self.variable(name)
        elif name in self.main.locals:
            if name not in self.main.defined:
                raise AiplError(line, f'"{name}" may not have a value yet when "{scope.function.name}" is called')
            self.shared.add(name)
            kind, place = self.main_types.get(name, UNKNOWN), f'@"g_{name}"'
        elif name in self.functions or name in BUILTINS:
            raise AiplError(line, f'"{name}" is a function; call it with brackets: {name}(...)')
        else:
            raise AiplError(line, f'nothing is called "{name}"')
        if kind == UNKNOWN:
            return Value(UNKNOWN, "0")
        return self.produce(kind, f"load {self.llvm(kind)}, ptr {place}")

    def get_text(self, node):
        _, line, parts = node
        result = None
        for part in parts or [""]:
            piece = self.text(part) if isinstance(part, str) else self.as_text(part, line)
            result = self.call("Text", "rt_join", result, piece) if result else piece
        return result

    def as_text(self, part, line):
        node, style = part
        value = self.expression(node)
        self.needs_value(value, line)
        if style:
            number = self.convert(self.number(value, line, "a number format"), "Decimal")
            return self.call("Text", "rt_format", self.text("%" + style), number)
        if value.type == "Integer":
            return self.call("Text", "rt_int_text", value)
        if value.type == "Decimal":
            return self.call("Text", "rt_dec_text", value)
        return self.word(value)

    def word(self, value):
        """Text as it is; true and false as text."""
        if value.type != "Boolean":
            return self.convert(value, "Text")
        yes, no = self.text("true"), self.text("false")
        return self.produce("Text", f"select i1 {value.code}, ptr {yes.code}, ptr {no.code}")

    def get_negative(self, node):
        _, line, inner = node
        value = self.number(self.expression(inner), line, '"-"')
        if value.type == "Decimal":
            return self.produce("Decimal", f"fneg double {value.code}")
        if value.type == "Integer":
            return self.call("Integer", "rt_sub", Value("Integer", "0"), value, line=line)
        return value

    def get_not(self, node):
        value = self.boolean(node[2], node[1], '"not"')
        return self.produce("Boolean", f"xor i1 {value.code}, true")

    def get_logic(self, node):
        _, line, operator, left, right = node
        word = '"and"' if operator == "&&" else '"or"'
        n, answer = self.fresh(), self.slot("Boolean")
        left = self.boolean(left, line, word)
        self.emit(f"store i1 {left.code}, ptr {answer}")
        self.branch(left, *([f"more{n}", f"end{n}"] if operator == "&&" else [f"end{n}", f"more{n}"]))
        self.label(f"more{n}")
        right = self.boolean(right, line, word)
        self.emit(f"store i1 {right.code}, ptr {answer}")
        self.jump(f"end{n}")
        self.label(f"end{n}")
        return self.produce("Boolean", f"load i1, ptr {answer}")

    def get_compare(self, node):
        _, line, operator, left, right = node
        left, right = self.expression(left), self.expression(right)
        for value in left, right:
            self.needs_value(value, line)
        kind = self.join(left.type, right.type)
        if kind is None or (kind == "Boolean" and operator not in ("==", "!=")):
            raise AiplError(line, f"cannot compare {self.a(left.type)} with {self.a(right.type)} using {operator}")
        return self.compare(operator, self.convert(left, kind), self.convert(right, kind))

    def compare(self, operator, left, right):
        word = {"==": "eq", "!=": "ne", "<": "lt", "<=": "le", ">": "gt", ">=": "ge"}[operator]
        if left.type == "Decimal":
            word = "une" if word == "ne" else "o" + word
            return self.produce("Boolean", f"fcmp {word} double {left.code}, {right.code}")
        if left.type == "Text":
            left, right = self.call("Integer", "rt_compare", left, right), Value("Integer", "0")
        word = word if word in ("eq", "ne") else "s" + word
        return self.produce("Boolean", f"icmp {word} {self.llvm(left.type)} {left.code}, {right.code}")

    def get_in(self, node):
        _, line, value, (low, high, includes_end) = node
        values = [self.number(self.expression(v), line, "a range") for v in (value, low, high)]
        kind = "Decimal" if any(v.type == "Decimal" for v in values) else "Integer"
        value, low, high = (self.convert(v, kind) for v in values)
        above, below = self.compare(">=", value, low), self.compare("<=" if includes_end else "<", value, high)
        return self.produce("Boolean", f"and i1 {above.code}, {below.code}")

    def get_binary(self, node):
        _, line, operator, left, right = node
        left, right = self.expression(left), self.expression(right)
        if operator == "+" and "Text" in (left.type, right.type):
            raise AiplError(line, 'join text by putting values inside it: "{first} {second}"')
        left, right = (self.number(v, line, f'"{operator}"') for v in (left, right))
        kind = "Decimal" if operator == "/" else self.join(left.type, right.type)
        if kind == UNKNOWN:
            return Value(UNKNOWN, "0")
        left, right = self.convert(left, kind), self.convert(right, kind)
        if kind == "Integer":
            name = {"+": "add", "-": "sub", "*": "mul", "//": "floordiv", "%": "mod"}[operator]
            return self.call(kind, "rt_" + name, left, right, line=line)
        if operator in ("//", "%"):
            raise AiplError(line, f'"{operator}" needs whole numbers')
        if operator == "/":
            return self.call(kind, "rt_div", left, right, line=line)
        name = {"+": "fadd", "-": "fsub", "*": "fmul"}[operator]
        return self.produce(kind, f"{name} double {left.code}, {right.code}")

    def get_if(self, node):
        _, line, test, yes, no = node
        if not no or any(len(side) != 1 or side[0][0] != "do" for side in (yes, no)):
            raise AiplError(line, "an if used as a value needs one value after if and one after else")
        test, n = self.boolean(test, line, 'the "if" test'), self.fresh()
        self.branch(test, f"yes{n}", f"no{n}")
        outer, sides = self.scope.lines, []
        for side in yes, no:  # both types must be known before either value can be stored
            self.scope.lines = []
            value = self.expression(side[0][2])
            self.needs_value(value, line)
            sides.append((value, self.scope.lines))
        self.scope.lines = outer
        (yes, _), (no, _) = sides
        kind = self.join(yes.type, no.type)
        if kind is None:
            raise AiplError(line, f"this if gives {self.a(yes.type)} or {self.a(no.type)}; both must be the same type")
        answer = self.slot(kind)
        for name, (value, lines) in zip(("yes", "no"), sides):
            self.label(name + n)
            self.scope.lines += lines
            self.emit(f"store {self.llvm(kind)} {self.convert(value, kind).code}, ptr {answer}")
            self.jump(f"end{n}")
        self.label(f"end{n}")
        return self.produce(kind, f"load {self.llvm(kind)}, ptr {answer}")

    def get_call(self, node):
        _, line, name, arguments = node
        if name == "print":
            return self.print(arguments, line)
        if name == "check":
            return self.check(arguments, line)
        values = [self.expression(a) for a in arguments]
        if name in self.functions:
            return self.call_function(name, values, line)
        if name == "fail":
            self.inputs(name, values, ["Text"], line)
            return self.stop(values[0], line)
        if name in ("ask", "ask_number"):
            self.inputs(name, values, ["Text"], line)
            question = self.convert(values[0], "Text")
            return self.call("Text" if name == "ask" else "Integer", "rt_" + name, question, line=line)
        if name == "random":
            self.inputs(name, values, ["Integer", "Integer"], line)
            return self.call("Integer", "rt_random", *values, line=line)
        raise AiplError(line, f'there is no function called "{name}"')

    def inputs(self, name, values, wanted, line):
        if len(values) != len(wanted):
            raise AiplError(line, f"{name} needs {len(wanted)} input{'s' * (len(wanted) > 1)}, but got {len(values)}")
        for value, kind in zip(values, wanted):
            if value.type not in (kind, UNKNOWN):
                raise AiplError(line, f"{name} needs {self.a(kind)} here, not {self.a(value.type)}")

    def stop(self, message, line):
        self.call("Nothing", "rt_fail", self.convert(message, "Text"), line=line)
        self.leave("unreachable")
        return Value(NEVER, "0")

    def check(self, arguments, line):
        """The message is only worked out if the check does not pass."""
        if len(arguments) == 1:
            arguments = arguments + [("text", line, ["a check did not pass"])]
        if len(arguments) != 2:
            raise AiplError(line, f"check needs 2 inputs, but got {len(arguments)}")
        test, n = self.expression(arguments[0]), self.fresh()
        self.inputs("check", [test], ["Boolean"], line)
        self.branch(test, f"passed{n}", f"failed{n}")
        self.label(f"failed{n}")
        message = self.expression(arguments[1])
        self.inputs("check", [message], ["Text"], line)
        self.stop(message, line)
        self.jump(f"passed{n}")
        self.label(f"passed{n}")
        return Value("Nothing", "")

    def print(self, arguments, line):
        """Write each piece directly, without building the whole text in memory first."""
        parts = []
        for i, node in enumerate(arguments):
            parts += [" "] * (i > 0) + (node[2] if node[0] == "text" else [(node, None)])
        plain = ""
        for part in parts + ["\n"]:
            if isinstance(part, str):
                plain += part
                continue
            if plain:
                self.call("Nothing", "rt_print", self.text(plain))
                plain = ""
            value = self.expression(part[0])
            self.needs_value(value, line)
            if part[1]:
                number = self.convert(self.number(value, line, "a number format"), "Decimal")
                self.call("Nothing", "rt_print_format", self.text("%" + part[1]), number)
            elif value.type == "Integer":
                self.call("Nothing", "rt_print_int", value)
            elif value.type == "Decimal":
                self.call("Nothing", "rt_print_dec", value)
            else:
                self.call("Nothing", "rt_print", self.word(value))
        self.call("Nothing", "rt_print", self.text(plain))
        return Value("Nothing", "")

    # helpers

    @staticmethod
    def join(a, b):
        """The type that can hold both, or None."""
        if a == b or b in (UNKNOWN, NEVER) and a != UNKNOWN:
            return a
        if a in (UNKNOWN, NEVER):
            return b
        return "Decimal" if {a, b} == {"Integer", "Decimal"} else None

    def convert(self, value, kind):
        if value.type == "Integer" and kind == "Decimal":
            return self.produce("Decimal", f"sitofp i64 {value.code} to double")
        if value.type in (UNKNOWN, NEVER):  # code that never runs, or that a later pass replaces
            return Value(kind, self.zero(kind))
        return value

    @staticmethod
    def a(kind):
        return {"Integer": "a whole number", "Decimal": "a decimal number", "Text": "text",
                "Boolean": "true or false", "Nothing": "nothing"}.get(kind, "an unknown value")

    @staticmethod
    def needs_value(value, line):
        if value.type == "Nothing":
            raise AiplError(line, "this gives no value back, so it cannot be used as one")

    def number(self, value, line, what):
        if value.type not in ("Integer", "Decimal", UNKNOWN):
            raise AiplError(line, f"{what} needs a number, not {self.a(value.type)}")
        return value

    def boolean(self, node, line, what):
        value = self.expression(node)
        if value.type not in ("Boolean", UNKNOWN):
            raise AiplError(line, f"{what} needs true or false, not {self.a(value.type)}")
        return value


# ---------------------------------------------------------------- LLVM: from code to a running program

def to_llvm(source):
    body, functions = Parser(tokenize(source.replace("\r\n", "\n"))).program()
    compiler = Compiler(body, functions)
    code = compiler.compile()
    used = {name for name, _ in compiler.done}
    unused = [f for f in functions.values() if f.name not in used]
    return code, [f'note: "{f.name}" on line {f.line} is never used, so it was not checked' for f in unused]


def llvm():
    try:
        import llvmlite.binding as binding
        import ziglang  # noqa: F401
    except ImportError:
        sys.exit(f'AIPL needs two packages. Install them with:\n    "{sys.executable}" -m pip install -r '
                 f'"{Path(__file__).parent / "requirements.txt"}"')
    binding.initialize_native_target()
    binding.initialize_native_asmprinter()
    return binding


def clang(*arguments):
    """The Clang inside the ziglang package. "baseline" keeps programs usable on older processors."""
    result = subprocess.run([sys.executable, "-m", "ziglang", "cc", "-mcpu=baseline", *map(str, arguments)],
                            capture_output=True, text=True, encoding="utf-8", errors="replace")
    if result.returncode:
        sys.exit("Clang could not finish. This is a bug in AIPL:\n" + result.stderr)


def support_code():
    """runtime.c as LLVM code. It is translated once, then kept until runtime.c or Clang changes."""
    source = Path(__file__).parent / "runtime.c"
    version = f"{importlib.metadata.version('ziglang')} {sys.platform} {platform.machine()}"
    key = hashlib.sha256(source.read_bytes() + version.encode()).hexdigest()[:16]
    saved = source.parent / "__pycache__" / f"runtime-{key}.ll"
    if not saved.exists():
        saved.parent.mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(dir=saved.parent) as temp:
            new = Path(temp) / "runtime.ll"
            clang("-std=gnu17", "-O2", "-g0", "-fno-sanitize=undefined", "-S", "-emit-llvm", source, "-o", new)
            code = new.read_text(encoding="utf-8")
            # with the same settings everywhere, LLVM can merge the support code into the program
            code = re.sub(r' "(target-cpu|target-features|tune-cpu)"="[^"]*"', "", code)
            code = re.sub(r"^define (dso_local |internal )?", "define internal ", code, flags=re.MULTILINE)
            new.write_text(code, encoding="utf-8")
            os.replace(new, saved)
    return saved.read_text(encoding="utf-8")


def optimise(code, codemodel):
    """Join the program to the support code and let LLVM improve the result."""
    binding = llvm()
    try:
        module = binding.parse_assembly(support_code() + "\n" + code)
        module.verify()
    except RuntimeError as error:
        sys.exit(f"LLVM rejected AIPL's output. This is a bug in AIPL:\n{error}")
    machine = binding.Target.from_triple(module.triple).create_target_machine(opt=2, reloc="pic", codemodel=codemodel)
    module.data_layout = str(machine.target_data)
    passes = binding.create_pass_builder(machine, binding.create_pipeline_tuning_options(speed_level=2))
    passes.getModulePassManager().run(module, passes)
    return binding, module, machine


def run(code):
    """Run the program straight from memory. Returns its exit code."""
    binding, module, machine = optimise(code, "jitdefault")
    if os.name == "nt":
        # take every system function from the same library, so they share one output
        libraries = [ctypes.WinDLL(name) for name in ("ucrtbase", "kernel32")]
        for function in module.functions:
            for library in libraries if function.is_declaration else ():
                if found := getattr(library, function.name, None):
                    binding.add_symbol(function.name, ctypes.cast(found, ctypes.c_void_p).value)
                    break
        grow_stack = getattr(ctypes.WinDLL("ntdll"), "__chkstk")
        binding.add_symbol("___chkstk_ms", ctypes.cast(grow_stack, ctypes.c_void_p).value)
    engine = binding.create_mcjit_compiler(module, machine)
    engine.finalize_object()
    start = ctypes.CFUNCTYPE(ctypes.c_int)(engine.get_function_address("aipl_main"))
    signal.signal(signal.SIGINT, signal.SIG_DFL)  # let Ctrl+C stop the program
    sys.stdout.flush()
    result = []
    threading.stack_size(STACK)
    thread = threading.Thread(target=lambda: result.append(start()))
    thread.start()
    thread.join()
    return result[0]


def build(code, program):
    """Create a program file that runs without AIPL, Python or LLVM."""
    code += "\ndefine i32 @main() {\n    %result = call i32 @aipl_main()\n    ret i32 %result\n}\n"
    _, module, machine = optimise(code, "default")
    with tempfile.TemporaryDirectory() as temp:
        part = Path(temp) / "program.o"
        part.write_bytes(machine.emit_object(module))
        stack = [f"-Wl,--stack,{STACK}"] if os.name == "nt" else []
        clang(part, "-o", program, "-s", "-lm", *stack)


def main():
    if len(sys.argv) < 3 or sys.argv[1] not in ("run", "build", "llvm"):
        sys.exit(__doc__)
    command, path = sys.argv[1], Path(sys.argv[2])
    try:
        source = path.read_text(encoding="utf-8-sig")
    except OSError as error:
        sys.exit(f"cannot read {path}: {error.strerror}")
    try:
        code, notes = to_llvm(source)
    except AiplError as error:
        lines = source.splitlines()
        shown = lines[error.line - 1].strip() if error.line <= len(lines) else ""
        sys.exit(f"{path.name}, line {error.line}: {error}\n    {shown}")
    for note in notes:
        print(note, file=sys.stderr, flush=True)
    if command == "llvm":
        print(code)
    elif command == "build":
        program = path.with_suffix(".exe" if os.name == "nt" else "")
        build(code, program)
        print(f"created {program}")
    else:
        sys.exit(run(code))


if __name__ == "__main__":
    main()
