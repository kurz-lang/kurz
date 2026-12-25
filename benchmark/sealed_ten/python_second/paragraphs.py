WORDS = (
    "a of the and rain cloud window yellow evening mountain "
    "butterfly understand comfortable neighbourhood"
).split()
LINE_WIDTH = 50
PARAGRAPH_COUNT = 400
SHOWN_LINES = 8
WIDE_GAP = " " * 3


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_paragraph(random):
    count = 80 + random.next(120)
    return [WORDS[random.next(len(WORDS))] for _ in range(count)]


def line_length(line):
    return len(" ".join(line))


def break_greedy(words):
    lines = [[]]
    for word in words:
        if line_length([*lines[-1], word]) > LINE_WIDTH:
            lines.append([])
        lines[-1].append(word)
    return lines


def break_best(words):
    count = len(words)
    smallest = [0] * (count + 1)
    line_ends = [count] * count
    for start in reversed(range(count)):
        best = None
        length = -1
        for end in range(start + 1, count + 1):
            length += 1 + len(words[end - 1])
            if length > LINE_WIDTH:
                break
            penalty = 0 if end == count else (LINE_WIDTH - length) ** 2
            total = penalty + smallest[end]
            if best is None or total <= best:
                best = total
                line_ends[start] = end
        smallest[start] = best

    lines = []
    start = 0
    while start < count:
        end = line_ends[start]
        lines.append(words[start:end])
        start = end
    return lines


def total_penalty(lines):
    return sum((LINE_WIDTH - line_length(line)) ** 2 for line in lines[:-1])


def stretch(line):
    gaps = len(line) - 1
    if gaps == 0:
        return line[0]
    width, wider_gaps = divmod(LINE_WIDTH - sum(map(len, line)), gaps)
    wide_part = (" " * (width + 1)).join(line[: wider_gaps + 1])
    return (" " * width).join([wide_part, *line[wider_gaps + 1 :]])


def print_summary(name, paragraphs):
    line_count = sum(len(lines) for lines in paragraphs)
    penalty = sum(total_penalty(lines) for lines in paragraphs)
    wide_lines = sum(WIDE_GAP in stretch(line) for lines in paragraphs for line in lines[:-1])
    print(name, line_count, penalty, wide_lines)


def print_excerpt(lines):
    print()
    for line in lines[:-1][:SHOWN_LINES]:
        print(stretch(line))
    print(" ".join(lines[-1]))


def main():
    random = Random()
    paragraphs = [make_paragraph(random) for _ in range(PARAGRAPH_COUNT)]
    greedy = [break_greedy(words) for words in paragraphs]
    best = [break_best(words) for words in paragraphs]
    print_summary("greedy", greedy)
    print_summary("best", best)
    print(sum(first == second for first, second in zip(greedy, best)))

    gains = [
        total_penalty(first) - total_penalty(second) for first, second in zip(greedy, best)
    ]
    greatest_gain = max(gains)
    place = gains.index(greatest_gain)
    print(place + 1, greatest_gain)
    print_excerpt(greedy[place])
    print_excerpt(best[place])


if __name__ == "__main__":
    main()
