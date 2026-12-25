WORDS = (
    "a of the and rain cloud window yellow evening mountain "
    "butterfly understand comfortable neighbourhood"
).split()
LINE_WIDTH = 50
PARAGRAPH_COUNT = 400


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_paragraph(random):
    return [WORDS[random.next(len(WORDS))] for _ in range(80 + random.next(120))]


def line_length(line):
    return sum(map(len, line)) + len(line) - 1


def break_greedily(words):
    lines = [[]]
    for word in words:
        if line_length(lines[-1] + [word]) > LINE_WIDTH:
            lines.append([])
        lines[-1].append(word)
    return lines


def break_best(words):
    count = len(words)
    smallest_sums = [0] * (count + 1)
    line_ends = [count] * count
    for start in reversed(range(count)):
        smallest = None
        length = -1
        for end in range(start + 1, count + 1):
            length += len(words[end - 1]) + 1
            if length > LINE_WIDTH:
                break
            line_penalty = 0 if end == count else (LINE_WIDTH - length) ** 2
            total = line_penalty + smallest_sums[end]
            if smallest is None or total <= smallest:
                smallest = total
                line_ends[start] = end
        smallest_sums[start] = smallest

    lines = []
    start = 0
    while start < count:
        lines.append(words[start : line_ends[start]])
        start = line_ends[start]
    return lines


def penalty(lines):
    return sum((LINE_WIDTH - line_length(line)) ** 2 for line in lines[:-1])


def stretch(line):
    gaps = len(line) - 1
    if gaps == 0:
        return line[0]
    spaces, wider_gaps = divmod(LINE_WIDTH - sum(map(len, line)), gaps)
    stretched = line[0]
    for gap, word in enumerate(line[1:]):
        stretched += " " * (spaces + (gap < wider_gaps)) + word
    return stretched


def count_wide_lines(lines):
    return sum("   " in stretch(line) for line in lines[:-1])


def print_summary(name, broken_paragraphs):
    print(
        name,
        sum(map(len, broken_paragraphs)),
        sum(map(penalty, broken_paragraphs)),
        sum(map(count_wide_lines, broken_paragraphs)),
    )


def print_excerpt(lines):
    print()
    for line in lines[:-1][:8]:
        print(stretch(line))
    print(" ".join(lines[-1]))


def main():
    random = Random()
    paragraphs = [make_paragraph(random) for _ in range(PARAGRAPH_COUNT)]
    greedy = [break_greedily(words) for words in paragraphs]
    best = [break_best(words) for words in paragraphs]
    print_summary("greedy", greedy)
    print_summary("best", best)
    print(sum(a == b for a, b in zip(greedy, best)))

    gains = [penalty(a) - penalty(b) for a, b in zip(greedy, best)]
    largest_gain = max(gains)
    index = gains.index(largest_gain)
    print(index + 1, largest_gain)
    print_excerpt(greedy[index])
    print_excerpt(best[index])


if __name__ == "__main__":
    main()
