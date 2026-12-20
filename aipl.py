"""The AIPL compiler: turns .aipl source into C, then into a native program.

    python aipl.py run game.aipl       compile and run
    python aipl.py build game.aipl     create game.exe (or game)
    python aipl.py c game.aipl         show the generated C
"""

import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from typing import NamedTuple

KEYWORDS = set("if else for in while return and or not model use try fail".split())
LATER = {"model": "models", "use": "libraries", "try": "try"}
C_TYPES = {"Integer": "int64_t", "Decimal": "double", "Boolean": "bool", "Text": "Text", "Nothing": "void"}
EMPTY = {"Integer": "0", "Decimal": "0", "Boolean": "false", "Text": '""'}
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
                if kind not in EMPTY:
                    raise AiplError(line, f'unknown type "{kind}"; the types so far are {", ".join(EMPTY)}')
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


# ---------------------------------------------------------------- types and C code

class Value(NamedTuple):
    type: str
    code: str
    calls: bool = False  # may ask, print or change something, so its order matters


class Scope:
    """The function (or main program) being compiled."""

    def __init__(self, function, types, result):
        self.function = function
        self.types = types  # variable types, kept between passes
        self.result = result  # result type from the previous pass
        self.defined = set()
        self.locals = set()
        self.returns = set()
        self.lines = []


def c_text(text):
    out = ""
    for byte in text.encode("utf-8"):
        plain = 32 <= byte < 127 and byte not in b'"\\?'
        out += chr(byte) if plain else f"\\{byte:03o}"
    return f'"{out}"'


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
    """Works out types by repeating the whole program until nothing changes, then keeps the C code."""

    def __init__(self, body, functions):
        self.body = body
        self.functions = functions
        self.main_types = {}
        self.shared = set()  # main variables that functions read
        self.instances = {}  # (function, input types) -> {"types", "result"}
        self.temporary = 0

    def compile(self):
        before = None
        while True:
            self.done, self.output = set(), []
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
        shared = [self.declare(n, self.main_types[n], "static ", "g_") for n in sorted(self.shared)]
        own = [self.declare(n, t, "    ") for n, t in self.main_types.items() if n not in self.shared]
        main = ["int main(void) {", "    rt_start();"] + own + self.main.lines + ["    return 0;", "}"]
        prototypes = [head + ";" for head, _ in self.output]
        bodies = [line for head, lines in self.output for line in [head + " {"] + lines + ["}", ""]]
        return "\n".join(shared + prototypes + [""] + bodies + main) + "\n"

    @staticmethod
    def declare(name, kind, before, prefix="v_"):
        return f"{before}{C_TYPES[kind]} {prefix}{name} UNUSED = {EMPTY[kind]};"

    def emit(self, code):
        self.scope.lines.append("    " + code)

    def fresh(self):
        self.temporary += 1
        return f"t{self.temporary}"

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
        if new == NEVER:
            new = UNKNOWN
        if new != UNKNOWN:
            self.scope.types[name] = new
        self.emit(f"{self.variable(name)} = {self.convert(value, new)};")
        self.scope.defined.add(name)

    def variable(self, name):
        return ("g_" if self.scope is self.main and name in self.shared else "v_") + name

    def do_while(self, node, tail):
        _, line, test, body = node
        test = self.boolean(test, line, 'the "while" test')
        self.emit(f"while ({test.code}) {{")
        before = set(self.scope.defined)
        self.block(body, tail=False)
        self.scope.defined = before
        self.emit("}")

    def do_for(self, node, tail):
        _, line, name, (low, high, includes_end), body = node
        low, high = self.expression(low), self.expression(high)
        for value in low, high:
            if value.type not in ("Integer", UNKNOWN):
                raise AiplError(line, f"a loop range needs whole numbers, not {self.a(value.type)}")
        start, end, i = self.fresh(), self.fresh(), self.fresh()
        self.emit(f"{{ int64_t {start} = {low.code}, {end} = {high.code};")
        step = "<=" if includes_end else "<"
        # stopping at the end itself avoids counting past the largest number
        self.emit(f"if ({start} {step} {end}) for (int64_t {i} = {start}; ; {i}++) {{")
        before = set(self.scope.defined)
        self.store(name, Value("Integer", i), line)
        self.block(body, tail=False)
        self.scope.defined = before
        self.emit(f"if ({i} == {end}{'' if includes_end else ' - 1'}) break; }} }}")

    def do_return(self, node, tail):
        _, line, expression = node
        if self.scope is self.main:
            raise AiplError(line, '"return" only works inside a function')
        if expression is None:
            self.scope.returns.add("Nothing")
            self.emit("return;" if self.scope.result == "Nothing" else "")
            return True
        value = self.expression(expression)
        self.needs_value(value, line)
        self.give(value, line)
        return True

    def give(self, value, line):
        self.scope.returns.add(value.type)
        wanted = self.scope.result
        self.emit(f"return {self.convert(value, wanted)};" if value.type != NEVER else value.code + ";")

    def do_do(self, node, tail):
        _, line, expression = node
        if expression[0] == "if":
            return self.choose(expression, tail)
        value = self.expression(expression)
        if tail and value.type not in ("Nothing", UNKNOWN):
            self.give(value, line)
            return True
        if not tail and expression[0] != "call":
            raise AiplError(line, "this value is not used; print it, store it or remove it")
        self.emit(value.code + ";")
        if tail and value.type == UNKNOWN:  # a call to a function still being worked out
            self.scope.returns.add(UNKNOWN)
            return True
        return value.type == NEVER

    def choose(self, node, tail):
        _, line, test, yes, no = node
        test = self.boolean(test, line, 'the "if" test')
        before = set(self.scope.defined)
        self.emit(f"if ({test.code}) {{")
        yes_ends = self.block(yes, tail)
        yes_defined, self.scope.defined = self.scope.defined, set(before)
        self.emit("} else {")
        no_ends = self.block(no, tail) if no else False
        self.emit("}")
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
            values.append(Value(wanted, self.convert(value, wanted), value.calls) if wanted else value)
        types = tuple(v.type for v in values)
        if UNKNOWN in types or NEVER in types:
            return Value(UNKNOWN, "0", True)
        key = name, types
        info = self.instances.setdefault(key, {"types": {}, "result": UNKNOWN})
        c_name = f"f_{name}" + "".join("_" + t for t in types)
        if key not in self.done:
            self.done.add(key)
            self.compile_function(function, types, info, c_name)
        return self.ordered(values, lambda codes: f"{c_name}({', '.join(codes)})", info["result"], True)

    def compile_function(self, function, types, info, c_name):
        outer, self.scope = self.scope, Scope(function, info["types"], info["result"])
        scope = self.scope
        params = [p for p, _ in function.params]
        scope.locals = set(params) | assigned(function.body)
        scope.defined = set(params)
        for param, kind in zip(params, types):
            scope.types[param] = self.join(scope.types.get(param, UNKNOWN), kind)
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
        self.scope = outer
        # a whole-number input that later becomes a decimal needs its own variable
        inputs = ", ".join(f"{C_TYPES[t]} p_{p}" for p, t in zip(params, types)) or "void"
        head = f"static {C_TYPES.get(info['result'], 'void')} {c_name}({inputs})"
        start = [self.declare(n, t, "    ") for n, t in scope.types.items()]
        start += [f"    v_{p} = p_{p};" for p in params]
        self.output.append((head, start + scope.lines))

    # expressions

    def expression(self, node):
        return getattr(self, "get_" + node[0])(node)

    def get_number(self, node):
        return Value("Integer", f"INT64_C({node[2]})")

    def get_decimal(self, node):
        return Value("Decimal", node[2])

    def get_boolean(self, node):
        return Value("Boolean", node[2])

    def get_name(self, node):
        _, line, name = node
        scope = self.scope
        if name in scope.locals:
            if name not in scope.defined:
                raise AiplError(line, f'"{name}" may not have a value yet')
            return Value(scope.types.get(name, UNKNOWN), self.variable(name))
        if scope is not self.main and name in self.main.locals:
            if name not in self.main.defined:
                raise AiplError(line, f'"{name}" may not have a value yet when "{scope.function.name}" is called')
            self.shared.add(name)
            return Value(self.main_types.get(name, UNKNOWN), "g_" + name)
        if name in self.functions or name in BUILTINS:
            raise AiplError(line, f'"{name}" is a function; call it with brackets: {name}(...)')
        raise AiplError(line, f'nothing is called "{name}"')

    def get_text(self, node):
        _, line, parts = node
        if not parts:
            return Value("Text", '""')
        pieces = [self.piece(part, line) for part in parts]
        result = pieces[0]
        for piece in pieces[1:]:
            result = self.ordered([result, piece], lambda c: f"rt_join({c[0]}, {c[1]})", "Text")
        return result

    def piece(self, part, line):
        if isinstance(part, str):
            return Value("Text", c_text(part))
        value = self.expression(part[0])
        self.needs_value(value, line)
        return self.as_text(value, part[1], line)

    def as_text(self, value, style, line):
        if style:
            number = self.number(value, line, "a number format")
            return Value("Text", f'rt_format("%{style}", {self.convert(number, "Decimal")})', value.calls)
        convert = {"Integer": "rt_int_text", "Decimal": "rt_dec_text", "Boolean": "rt_bool_text"}.get(value.type)
        return Value("Text", f"{convert}({value.code})", value.calls) if convert else value

    def get_negative(self, node):
        _, line, inner = node
        value = self.number(self.expression(inner), line, '"-"')
        if value.type == "Integer":
            return Value("Integer", f"rt_sub(0, {value.code}, {line})", value.calls)
        return Value(value.type, f"(-{value.code})", value.calls)

    def get_not(self, node):
        value = self.boolean(node[2], node[1], '"not"')
        return Value("Boolean", f"(!{value.code})", value.calls)

    def get_logic(self, node):
        _, line, operator, left, right = node
        word = '"and"' if operator == "&&" else '"or"'
        left, right = self.boolean(left, line, word), self.boolean(right, line, word)
        return Value("Boolean", f"({left.code} {operator} {right.code})", left.calls or right.calls)

    def get_compare(self, node):
        _, line, operator, left, right = node
        left, right = self.expression(left), self.expression(right)
        for value in left, right:
            self.needs_value(value, line)
        kind = self.join(left.type, right.type)
        if kind is None or (kind == "Boolean" and operator not in ("==", "!=")):
            raise AiplError(line, f"cannot compare {self.a(left.type)} with {self.a(right.type)} using {operator}")
        pair = [Value(kind, self.convert(v, kind), v.calls) for v in (left, right)]
        pattern = "(strcmp({0}, {1}) {2} 0)" if kind == "Text" else "({0} {2} {1})"
        return self.ordered(pair, lambda c: pattern.format(*c, operator), "Boolean")

    def get_in(self, node):
        _, line, value, (low, high, includes_end) = node
        values = [self.number(self.expression(v), line, "a range") for v in (value, low, high)]
        kind = "Decimal" if any(v.type == "Decimal" for v in values) else "Integer"
        values = [Value(kind, self.convert(v, kind), v.calls) for v in values]
        function = "rt_in_dec" if kind == "Decimal" else "rt_in_int"
        end = "true" if includes_end else "false"
        return self.ordered(values, lambda c: f"{function}({', '.join(c)}, {end})", "Boolean")

    def get_binary(self, node):
        _, line, operator, left, right = node
        left, right = self.expression(left), self.expression(right)
        if operator == "+" and "Text" in (left.type, right.type):
            raise AiplError(line, 'join text by putting values inside it: "{first} {second}"')
        left, right = (self.number(v, line, f'"{operator}"') for v in (left, right))
        kind = "Decimal" if operator == "/" else self.join(left.type, right.type)
        if kind == UNKNOWN:
            return Value(UNKNOWN, "0", True)
        pair = [Value(kind, self.convert(v, kind), v.calls) for v in (left, right)]
        if kind == "Integer":
            name = {"+": "add", "-": "sub", "*": "mul", "//": "floordiv", "%": "mod"}[operator]
            return self.ordered(pair, lambda c: f"rt_{name}({c[0]}, {c[1]}, {line})", kind)
        if operator in ("//", "%"):
            raise AiplError(line, f'"{operator}" needs whole numbers')
        if operator == "/":
            return self.ordered(pair, lambda c: f"rt_div({c[0]}, {c[1]}, {line})", kind)
        return self.ordered(pair, lambda c: f"({c[0]} {operator} {c[1]})", kind)

    def get_if(self, node):
        _, line, test, yes, no = node
        if not no or any(len(side) != 1 or side[0][0] != "do" for side in (yes, no)):
            raise AiplError(line, "an if used as a value needs one value after if and one after else")
        test = self.boolean(test, line, 'the "if" test')
        yes, no = self.expression(yes[0][2]), self.expression(no[0][2])
        for value in yes, no:
            self.needs_value(value, line)
        kind = self.join(yes.type, no.type)
        if kind is None:
            raise AiplError(line, f"this if gives {self.a(yes.type)} or {self.a(no.type)}; both must be the same type")
        code = f"({test.code} ? {self.convert(yes, kind)} : {self.convert(no, kind)})"
        return Value(kind, code, test.calls or yes.calls or no.calls)

    def get_call(self, node):
        _, line, name, arguments = node
        values = [] if name == "print" else [self.expression(a) for a in arguments]
        if name in self.functions:
            return self.call_function(name, values, line)
        if name == "print":
            return self.print(arguments, line)
        if name == "fail":
            self.inputs(name, values, ["Text"], line)
            return Value(NEVER, f"rt_fail({values[0].code}, {line})", True)
        if name == "check":
            if len(values) == 1:
                values.append(Value("Text", '"a check did not pass"'))
            self.inputs(name, values, ["Boolean", "Text"], line)
            return Value("Nothing", f"do {{ if (!{values[0].code}) rt_fail({values[1].code}, {line}); }} while (0)", True)
        if name in ("ask", "ask_number"):
            self.inputs(name, values, ["Text"], line)
            return Value("Text" if name == "ask" else "Integer", f"rt_{name}({values[0].code}, {line})", True)
        if name == "random":
            self.inputs(name, values, ["Integer", "Integer"], line)
            return self.ordered(values, lambda c: f"rt_random({c[0]}, {c[1]}, {line})", "Integer", True)
        raise AiplError(line, f'there is no function called "{name}"')

    def inputs(self, name, values, wanted, line):
        if len(values) != len(wanted):
            raise AiplError(line, f"{name} needs {len(wanted)} input{'s' * (len(wanted) > 1)}, but got {len(values)}")
        for value, kind in zip(values, wanted):
            if value.type not in (kind, UNKNOWN):
                raise AiplError(line, f"{name} needs {self.a(kind)} here, not {self.a(value.type)}")

    def print(self, arguments, line):
        """Write each piece directly, without building the whole text in memory first."""
        parts = []
        for i, node in enumerate(arguments):
            parts += [" "] * (i > 0) + (node[2] if node[0] == "text" else [(node, None)])
        code, plain = [], ""
        for part in parts + ["\n"]:
            if isinstance(part, str):
                plain += part
                continue
            if plain:
                code.append(f"fputs({c_text(plain)}, stdout)")
                plain = ""
            value = self.expression(part[0])
            self.needs_value(value, line)
            if part[1]:
                number = self.number(value, line, "a number format")
                code.append(f'printf("%{part[1]}", {self.convert(number, "Decimal")})')
            elif value.type == "Integer":
                code.append(f'printf("%" PRId64, {value.code})')
            elif value.type == "Decimal":
                code.append(f"rt_print_dec({value.code})")
            else:
                code.append(f"fputs({self.as_text(value, None, line).code}, stdout)")
        code.append(f"fputs({c_text(plain)}, stdout)")
        return Value("Nothing", "; ".join(code), True)

    # helpers

    def ordered(self, values, build, kind, calls=False):
        """C may work out inputs in any order. AIPL always goes left to right."""
        calls = calls or any(v.calls for v in values)
        if len(values) < 2 or not any(v.calls for v in values):
            return Value(kind, build([v.code for v in values]), calls)
        names = [self.fresh() for _ in values]
        saved = " ".join(f"{C_TYPES.get(v.type, 'int64_t')} {n} = {v.code};" for n, v in zip(names, values))
        return Value(kind, f"({{ {saved} {build(names)}; }})", calls)

    @staticmethod
    def join(a, b):
        """The type that can hold both, or None."""
        if a == b or b in (UNKNOWN, NEVER) and a != UNKNOWN:
            return a
        if a in (UNKNOWN, NEVER):
            return b
        return "Decimal" if {a, b} == {"Integer", "Decimal"} else None

    @staticmethod
    def convert(value, kind):
        if value.type == NEVER:
            return f"({{ {value.code}; ({C_TYPES.get(kind, 'int64_t')}){EMPTY.get(kind, '0')}; }})"
        if value.type == "Integer" and kind == "Decimal":
            return f"((double){value.code})"
        return value.code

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


# ---------------------------------------------------------------- command line

def to_c(source):
    body, functions = Parser(tokenize(source.replace("\r\n", "\n"))).program()
    compiler = Compiler(body, functions)
    code = compiler.compile()
    used = {name for name, _ in compiler.done}
    unused = [f for f in functions.values() if f.name not in used]
    return code, [f'note: "{f.name}" on line {f.line} is never used, so it was not checked' for f in unused]


def find_c_compiler():
    for name in ("gcc", "clang", "cc"):
        if path := shutil.which(name):
            return path
    for path in ("C:/msys64/ucrt64/bin/gcc.exe", "C:/msys64/mingw64/bin/gcc.exe"):
        if Path(path).exists():
            return path
    sys.exit("AIPL needs a C compiler. On Windows, install GCC from https://www.msys2.org")


def build(code, program):
    compiler = find_c_compiler()
    runtime = (Path(__file__).parent / "runtime.c").read_text(encoding="utf-8")
    with tempfile.TemporaryDirectory() as temp:
        source = Path(temp) / "program.c"
        source.write_text(runtime + "\n/* The program */\n" + code, encoding="utf-8")
        command = [compiler, "-std=gnu17", "-O2", str(source), "-o", str(program), "-lm"]
        if os.name == "nt":
            command += ["-static", "-Wl,--stack,268435456"]
        path = str(Path(compiler).parent) + os.pathsep + os.environ.get("PATH", "")
        result = subprocess.run(command, capture_output=True, text=True, env={**os.environ, "PATH": path})
    if result.returncode:
        sys.exit("The C compiler rejected AIPL's output. This is a bug in AIPL:\n" + result.stderr)


def main():
    if len(sys.argv) < 3 or sys.argv[1] not in ("run", "build", "c"):
        sys.exit(__doc__)
    command, path = sys.argv[1], Path(sys.argv[2])
    try:
        source = path.read_text(encoding="utf-8-sig")
    except OSError as error:
        sys.exit(f"cannot read {path}: {error.strerror}")
    try:
        code, notes = to_c(source)
    except AiplError as error:
        lines = source.splitlines()
        shown = lines[error.line - 1].strip() if error.line <= len(lines) else ""
        sys.exit(f"{path.name}, line {error.line}: {error}\n    {shown}")
    for note in notes:
        print(note, file=sys.stderr)
    suffix = ".exe" if os.name == "nt" else ""
    if command == "c":
        print(code)
    elif command == "build":
        program = path.with_suffix(suffix)
        build(code, program)
        print(f"created {program}")
    else:
        with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as temp:
            program = Path(temp) / f"{path.stem}{suffix}"
            build(code, program)
            try:
                sys.exit(subprocess.run([str(program)]).returncode)
            except KeyboardInterrupt:
                sys.exit(130)


if __name__ == "__main__":
    main()
