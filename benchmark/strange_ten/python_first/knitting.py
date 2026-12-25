import re
from collections import Counter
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

SHAWL = """\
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


class Item(NamedTuple):
    content: str | list[Item]
    repeat: str
    number: int


class KnittingError(Exception):
    pass


class Parser:
    def __init__(self, text):
        self.tokens = re.findall(r"[a-z][a-z0-9]*|[0-9]+|[\[\],*]", text)
        self.position = 0

    @property
    def token(self):
        if self.position < len(self.tokens):
            return self.tokens[self.position]
        return ""

    def accept(self, *expected):
        token = self.token
        if token not in expected:
            return None
        self.position += 1
        return token

    def parse_row(self):
        items = self.parse_list()
        if self.token:
            raise KnittingError(f"unexpected {self.token}")
        return items

    def parse_list(self):
        items = [self.parse_item()]
        while self.accept(","):
            items.append(self.parse_item())
        return items

    def parse_item(self):
        if self.accept("["):
            content = self.parse_list()
            if not self.accept("]"):
                raise KnittingError("] expected")
        else:
            content = self.accept(*STITCHES)
            if not content:
                if self.token[:1].isalpha():
                    raise KnittingError(f"unknown stitch {self.token}")
                raise KnittingError("stitch expected")
        repeat = self.accept("*", "to")
        if repeat:
            return Item(content, repeat, self.parse_number())
        return Item(content, "*", 1)

    def parse_number(self):
        if not self.token.isdigit():
            raise KnittingError("number expected")
        number = int(self.token)
        self.position += 1
        return number


class RowKnitter:
    def __init__(self, stitch_count):
        self.left = stitch_count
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
        if item.repeat == "*":
            for _ in range(item.number):
                self.knit_once(item.content)
            return
        while self.left > item.number:
            before = self.left
            self.knit_once(item.content)
            if self.left == before:
                raise KnittingError("endless")

    def knit_once(self, content):
        if isinstance(content, list):
            self.knit_list(content)
            return
        uses = STITCHES[content].uses
        if uses > self.left:
            raise KnittingError("too few stitches")
        self.left -= uses
        self.done.append(content)


def count_made(stitches):
    return sum(STITCHES[name].makes for name in stitches)


def knit_samples():
    stitch_count = 12
    for text in ROWS.splitlines():
        try:
            items = Parser(text).parse_row()
            stitch_count = count_made(RowKnitter(stitch_count).knit_row(items))
            print(f"{text} -> {stitch_count}")
        except KnittingError as error:
            print(f"{text} -> {error}")


def knit_shawl():
    pattern = [Parser(text).parse_row() for text in SHAWL.splitlines()]
    stitch_count = 7
    ball = 1
    yarn_left = BALL_LENGTH
    waste = 0
    totals = Counter()
    for row in range(1, SHAWL_ROWS + 1):
        items = pattern[(row - 1) % len(pattern)]
        stitches = RowKnitter(stitch_count).knit_row(items)
        for number, name in enumerate(stitches, 1):
            yarn = STITCHES[name].yarn
            if yarn > yarn_left:
                waste += yarn_left
                yarn_left = BALL_LENGTH
                ball += 1
                print(f"ball {ball} from row {row}, stitch {number}")
            yarn_left -= yarn
        totals.update(stitches)
        stitch_count = count_made(stitches)
    print(f"stitches at the end: {stitch_count}")
    print(*(f"{name}={totals[name]}" for name in STITCHES if totals[name]))
    print(f"waste {waste} left {yarn_left}")


def main():
    knit_samples()
    knit_shawl()


if __name__ == "__main__":
    main()
