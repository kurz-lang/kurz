# A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
import re
import sys

sys.setrecursionlimit(100000)


class Symbol(str):
    pass


class Pair:
    def __init__(self, first, rest):
        self.first, self.rest = first, rest


class Function:
    def __init__(self, names, body, scope):
        self.names, self.body, self.scope = names, body, scope


class Scope:
    def __init__(self, values, outer=None):
        self.values, self.outer = values, outer

    def get(self, name):
        scope = self
        while scope:
            if name in scope.values:
                return scope.values[name]
            scope = scope.outer
        raise NameError(f"{name} is not defined")


def items(pair):
    while pair:
        yield pair.first
        pair = pair.rest


def make_list(values):
    result = None  # the empty list
    for value in reversed(values):
        result = Pair(value, result)
    return result


class Parser:
    def __init__(self, source):
        self.tokens = re.findall(r"[()]|[^\s()]+", source)
        self.pos = 0

    def value(self):
        token = self.tokens[self.pos]
        self.pos += 1
        if token == "(":
            values = []
            while self.tokens[self.pos] != ")":
                values.append(self.value())
            self.pos += 1
            return make_list(values)
        if token in ("true", "false"):
            return token == "true"
        return int(token) if token.isdigit() else Symbol(token)


BUILT_IN = {
    "+": lambda a, b: a + b,
    "-": lambda a, b: a - b,
    "*": lambda a, b: a * b,
    "/": lambda a, b: a // b,
    "mod": lambda a, b: a % b,
    "<": lambda a, b: a < b,
    "=": lambda a, b: a == b,
    "not": lambda a: not a,
    "cons": Pair,
    "first": lambda a: a.first,
    "rest": lambda a: a.rest,
    "empty?": lambda a: a is None,
    "list": lambda *values: make_list(values),
}


def evaluate(code, scope):
    while True:  # a call in the last place goes round again instead of deeper
        if isinstance(code, Symbol):
            return scope.get(code)
        if not isinstance(code, Pair):
            return code
        name, rest = code.first, code.rest
        if isinstance(name, Symbol):
            if name == "quote":
                return rest.first
            if name == "if":
                code = rest.rest.first if evaluate(rest.first, scope) else rest.rest.rest.first
                continue
            if name == "define":
                scope.values[rest.first] = evaluate(rest.rest.first, scope)
                return None
            if name == "lambda":
                return Function(list(items(rest.first)), rest.rest.first, scope)
        function = evaluate(name, scope)
        inputs = [evaluate(x, scope) for x in items(rest)]
        if not isinstance(function, Function):
            return function(*inputs)
        code, scope = function.body, Scope(dict(zip(function.names, inputs)), function.scope)


def show(value):
    if value is None or isinstance(value, Pair):
        return "(" + " ".join(show(x) for x in items(value)) + ")"
    if isinstance(value, bool):
        return "true" if value else "false"
    return str(value)


parser = Parser(open(sys.argv[1]).read())
top = Scope(dict(BUILT_IN))
while parser.pos < len(parser.tokens):
    code = parser.value()
    result = evaluate(code, top)
    if not (isinstance(code, Pair) and code.first == "define"):
        print(show(result))
