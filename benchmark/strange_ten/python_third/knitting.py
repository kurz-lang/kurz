import re
from collections import Counter
from dataclasses import dataclass
from typing import NamedTuple

BALL_LENGTH = 200000
SHAWL_ROWS = 800

ROWS = """\
k * 12
[k, p] * 6
[k, p] to 0
k * 3, kfb to 3, k * 3
k, [k2tog, yo] to 1, k
k * 2, [p, [yo, k2tog] * 2, p] to 2, p * 2
k * 2, [p, [yo, k2tog] * 2] to 1, p
[ssk, k * 2, k2tog] * 3
k * 9
k * 13
k * 4, yo to 2, k * 8
k, [cdd, yo * 2] * 3, k * 2
[k, p * 2, k
k, purl, p
k * 2 p
[k, p] to, k
k * 2, , p
k * 2, [yo, cdd, yo] to 1, k
k] * 2
[[k, yo] * 2, [p, [kfb] * 2] * 2, k * 2] * 1, k
"""

SHAWL_PATTERN = """\
k * 2, yo, k to 2, yo, k * 2
k * 2, p to 2, k * 2
k * 2, yo, k, [k, yo, cdd, yo] to 2, yo, k * 2
k * 2, p to 2, k * 2
"""


class Stitch(NamedTuple):
    uses: int
    makes: int
    yarn: int


STITCHES = {
    "k": Stitch(1, 1, 9),
    "p": Stitch(1, 1, 10),
    "yo": Stitch(0, 1, 14),
    "k2tog": Stitch(2, 1, 12),
    "ssk": Stitch(2, 1, 12),
    "kfb": Stitch(1, 2, 17),
    "cdd": Stitch(3, 1, 15),
}


class KnittingError(Exception):
    pass


@dataclass
class Repeat:
    body: str | list[Repeat]
    times: int = 1
    until_left: int | None = None


class Parser:
    def __init__(self, text):
        self.tokens = re.findall(r"[a-z][a-z0-9]*|[0-9]+|[\[\],*]", text)
        self.position = 0

    def peek(self):
        if self.position < len(self.tokens):
            return self.tokens[self.position]
        return ""

    def accept(self, token):
        if self.peek() != token:
            return False
        self.position += 1
        return True

    def parse_row(self):
        items = self.parse_list()
        if self.peek():
            raise KnittingError(f"unexpected {self.peek()}")
        return items

    def parse_list(self):
        items = [self.parse_item()]
        while self.accept(","):
            items.append(self.parse_item())
        return items

    def parse_item(self):
        body = self.parse_body()
        if self.accept("*"):
            return Repeat(body, times=self.parse_number())
        if self.accept("to"):
            return Repeat(body, until_left=self.parse_number())
        return Repeat(body)

    def parse_body(self):
        if self.accept("["):
            items = self.parse_list()
            if not self.accept("]"):
                raise KnittingError("] expected")
            return items
        token = self.peek()
        if token in STITCHES:
            self.position += 1
            return token
        if token[:1].isalpha():
            raise KnittingError(f"unknown stitch {token}")
        raise KnittingError("stitch expected")

    def parse_number(self):
        token = self.peek()
        if not token.isdigit():
            raise KnittingError("number expected")
        self.position += 1
        return int(token)


class RowKnitter:
    def __init__(self, old_stitches):
        self.left = old_stitches
        self.done = []

    def knit_row(self, items):
        self.knit_list(items)
        if self.left:
            raise KnittingError(f"{self.left} left over")
        return self.done

    def knit_list(self, items):
        for item in items:
            self.knit_item(item)

    def knit_item(self, item):
        if item.until_left is None:
            for _ in range(item.times):
                self.knit_body(item.body)
            return
        while self.left > item.until_left:
            left_before = self.left
            self.knit_body(item.body)
            if self.left == left_before:
                raise KnittingError("endless")

    def knit_body(self, body):
        if isinstance(body, list):
            self.knit_list(body)
            return
        uses = STITCHES[body].uses
        if uses > self.left:
            raise KnittingError("too few stitches")
        self.left -= uses
        self.done.append(body)


def count_made(names):
    return sum(STITCHES[name].makes for name in names)


def knit_samples():
    stitches = 12
    for text in ROWS.splitlines():
        try:
            items = Parser(text).parse_row()
            stitches = count_made(RowKnitter(stitches).knit_row(items))
            print(f"{text} -> {stitches}")
        except KnittingError as problem:
            print(f"{text} -> {problem}")


def knit_shawl():
    pattern = [Parser(text).parse_row() for text in SHAWL_PATTERN.splitlines()]
    stitches = 7
    ball = 1
    yarn_left = BALL_LENGTH
    waste = 0
    counts = Counter()
    for row in range(SHAWL_ROWS):
        done = RowKnitter(stitches).knit_row(pattern[row % len(pattern)])
        for number, name in enumerate(done, 1):
            yarn = STITCHES[name].yarn
            if yarn > yarn_left:
                waste += yarn_left
                yarn_left = BALL_LENGTH
                ball += 1
                print(f"ball {ball} from row {row + 1}, stitch {number}")
            yarn_left -= yarn
        counts.update(done)
        stitches = count_made(done)

    print(f"stitches at the end: {stitches}")
    print(*(f"{name}={counts[name]}" for name in STITCHES if counts[name]))
    print(f"waste {waste} left {yarn_left}")


def main():
    knit_samples()
    knit_shawl()


if __name__ == "__main__":
    main()
