from collections import Counter

WORDS = (
    "the river stone Light under seven green Morning bird "
    "Old silver road and quiet winter"
).split()
WORD_COUNT = 200_000
SEPARATORS = {0: ". ", 1: ", ", 2: "\n"}


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_text(random):
    parts = []
    for _ in range(WORD_COUNT):
        highest = random.next(len(WORDS))
        parts.append(WORDS[random.next(highest + 1)])
        parts.append(SEPARATORS.get(random.next(12), " "))
    return "".join(parts)


def split_words(line):
    return line.replace(".", "").replace(",", "").lower().split()


def main():
    text = make_text(Random())
    lines = [split_words(line) for line in text.split("\n")]
    counts = Counter(word for line in lines for word in line)
    total = counts.total()

    print(len(lines))
    print(text.count("."))
    for word, count in sorted(counts.items(), key=lambda item: (-item[1], item[0])):
        print(f"{word:<10}{count:>8}{count / total * 100:>8.2f}%")

    lengths = [len(line) for line in lines]
    longest = max(lengths)
    print(longest, lengths.index(longest) + 1)


if __name__ == "__main__":
    main()
