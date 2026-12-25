from collections.abc import Callable
from math import inf

WORDS = (
    "a of the and rain cloud window yellow evening mountain butterfly "
    "understand comfortable neighbourhood"
).split()
WIDTH = 50
PARAGRAPH_COUNT = 400
SHOWN_LINES = 8
WIDE_GAP = 3

type Line = list[str]


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_paragraph(random: Random) -> list[str]:
    word_count = 80 + random.next(120)
    return [WORDS[random.next(len(WORDS))] for _ in range(word_count)]


def break_greedy(words: list[str]) -> list[Line]:
    lines: list[Line] = [[]]
    length = -1
    for word in words:
        if length + 1 + len(word) > WIDTH:
            lines.append([])
            length = -1
        lines[-1].append(word)
        length += 1 + len(word)
    return lines


def break_best(words: list[str]) -> list[Line]:
    count = len(words)
    smallest: list[float] = [inf] * count + [0]
    line_ends = [count] * count
    for start in reversed(range(count)):
        length = -1
        for end in range(start + 1, count + 1):
            length += 1 + len(words[end - 1])
            if length > WIDTH:
                break
            penalty = 0 if end == count else (WIDTH - length) ** 2
            if penalty + smallest[end] <= smallest[start]:
                smallest[start] = penalty + smallest[end]
                line_ends[start] = end

    lines = []
    start = 0
    while start < count:
        end = line_ends[start]
        lines.append(words[start:end])
        start = end
    return lines


def total_penalty(lines: list[Line]) -> int:
    return sum((WIDTH - len(" ".join(line))) ** 2 for line in lines[:-1])


def gap_widths(line: Line) -> list[int]:
    gaps = len(line) - 1
    if gaps == 0:
        return []
    width, wider_gaps = divmod(WIDTH - sum(map(len, line)), gaps)
    return [width + 1] * wider_gaps + [width] * (gaps - wider_gaps)


def stretch(line: Line) -> str:
    first, *rest = line
    return first + "".join(
        " " * width + word for width, word in zip(gap_widths(line), rest, strict=True)
    )


def count_wide_lines(lines: list[Line]) -> int:
    return sum(max(gap_widths(line), default=0) >= WIDE_GAP for line in lines[:-1])


def print_summary(name: str, paragraphs: list[list[Line]]) -> None:
    print(
        name,
        sum(map(len, paragraphs)),
        sum(map(total_penalty, paragraphs)),
        sum(map(count_wide_lines, paragraphs)),
    )


def print_paragraph(lines: list[Line]) -> None:
    print()
    for line in lines[:-1][:SHOWN_LINES]:
        print(stretch(line))
    print(" ".join(lines[-1]))


def main() -> None:
    random = Random()
    paragraphs = [make_paragraph(random) for _ in range(PARAGRAPH_COUNT)]
    methods: dict[str, Callable[[list[str]], list[Line]]] = {
        "greedy": break_greedy,
        "best": break_best,
    }
    results = {
        name: [method(words) for words in paragraphs]
        for name, method in methods.items()
    }
    for name, broken in results.items():
        print_summary(name, broken)

    pairs = list(zip(results["greedy"], results["best"], strict=True))
    print(sum(greedy == best for greedy, best in pairs))

    gains = [total_penalty(greedy) - total_penalty(best) for greedy, best in pairs]
    greatest_gain = max(gains)
    place = gains.index(greatest_gain)
    print(place + 1, greatest_gain)
    for lines in pairs[place]:
        print_paragraph(lines)


if __name__ == "__main__":
    main()
