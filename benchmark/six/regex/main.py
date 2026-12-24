from dataclasses import dataclass


@dataclass
class Char:
    char: str


class AnyChar:
    pass


@dataclass
class Group:
    ranges: list
    negated: bool


@dataclass
class Sequence:
    parts: list


@dataclass
class Either:
    options: list


@dataclass
class Repeat:
    part: object
    least: int
    most: int


class Parser:
    def __init__(self, source):
        self.source = source
        self.pos = 0

    def peek(self):
        return self.source[self.pos] if self.pos < len(self.source) else ""

    def next(self):
        self.pos += 1
        return self.source[self.pos - 1]

    def either(self):
        options = [self.sequence()]
        while self.peek() == "|":
            self.next()
            options.append(self.sequence())
        return options[0] if len(options) == 1 else Either(options)

    def sequence(self):
        parts = []
        while self.peek() not in ("", "|", ")"):
            part = self.atom()
            sign = self.peek()
            if sign and sign in "*+?":
                part = Repeat(part, 1 if sign == "+" else 0, 1 if sign == "?" else 1000)
                self.next()
            parts.append(part)
        return Sequence(parts)

    def atom(self):
        char = self.next()
        if char == ".":
            return AnyChar()
        if char == "\\":
            return Char(self.next())
        if char == "(":
            inner = self.either()
            self.next()
            return inner
        if char == "[":
            negated = self.peek() == "^"
            if negated:
                self.next()
            ranges = []
            while self.peek() != "]":
                first = last = self.next()
                if self.peek() == "-":
                    self.next()
                    last = self.next()
                ranges.append((first, last))
            self.next()
            return Group(ranges, negated)
        return Char(char)


def ends(node, text, start):
    """The places where a match that begins at start can end"""
    if isinstance(node, Sequence):
        places = [start]
        for part in node.parts:
            places = sorted({end for place in places for end in ends(part, text, place)})
        return places
    if isinstance(node, Either):
        return sorted({end for option in node.options for end in ends(option, text, start)})
    if isinstance(node, Repeat):
        found = {start} if node.least == 0 else set()
        places = [start]
        count = 0
        while places and count < node.most:
            count += 1
            places = [end for place in places for end in ends(node.part, text, place) if end not in found]
            found.update(places)
        return sorted(found)
    if start == len(text):
        return []
    char = text[start]
    if isinstance(node, Char):
        fits = char == node.char
    elif isinstance(node, Group):
        fits = any(first <= char <= last for first, last in node.ranges) != node.negated
    else:
        fits = True
    return [start + 1] if fits else []


def search(pattern, text):
    node = Parser(pattern).either()
    for start in range(len(text) + 1):
        places = ends(node, text, start)
        if places:
            return text[start:places[-1]]
    return None


TEXT = "Order 66 from ana.lee@example.com, sent 2026-12-24, cost $19.95 (aaab)"
for pattern in [r"[0-9]+", r"[a-z.]+@[a-z]+\.(com|org)", r"[0-9]+-[0-9]+-[0-9]+", r"\$[0-9]+(\.[0-9]+)?", r"a+b", r"(x|y)z", r"[^a-zA-Z ]+,", r"O.*,"]:
    print(f"{pattern}: {search(pattern, TEXT) or 'no match'}")
print(len(search("(a|b|ab)*c", "ab" * 400 + "c")))
