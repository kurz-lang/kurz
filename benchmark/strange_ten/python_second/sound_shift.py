import re
from collections import defaultdict

WORD_COUNT = 24000

RULES = """\
h > / _
[ptk] > [bdg] / V _ V
s > z / V _ V
[aeiou] > / V _
k > ch / _ [ei]
n > m / _ [pb]
l > r / _ C V
[ei] > [ie] / _ C #
p > f / # _
u > o / _ [rl]
[aeo] > / V C _ #
[bdg] > [ptk] / _ #
"""


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Rule:
    PARTS = {"V": "[aeiou]", "C": "[^aeiou]"}

    def __init__(self, text):
        self.text = text
        change, context = text.split("/")
        old, new = (side.strip() for side in change.split(">"))
        left, right = context.split("_")
        before = self._pattern(left, r"\A")
        after = self._pattern(right, r"\Z")
        self.pattern = re.compile(f"(?<={before}){old}(?={after})")
        letters = old.strip("[]")
        if new.startswith("["):
            self.replacements = dict(zip(letters, new.strip("[]"), strict=True))
        else:
            self.replacements = dict.fromkeys(letters, new)

    def _pattern(self, context, edge):
        parts = self.PARTS | {"#": edge}
        return "".join(parts.get(part, part) for part in context.split())

    def apply(self, word):
        return self.pattern.subn(lambda match: self.replacements[match[0]], word)


def make_word(random):
    word = ""
    for _ in range(2 + random.next(2)):
        word += "ptkbdgsmnlrh"[random.next(12)]
        word += "aeiou"[random.next(5)]
        if random.next(4) == 0:
            word += "nslr"[random.next(4)]
    return word


def main():
    random = Random()
    old_words = [make_word(random) for _ in range(WORD_COUNT)]
    words = old_words

    for number, line in enumerate(RULES.splitlines(), 1):
        rule = Rule(line)
        results = [rule.apply(word) for word in words]
        changed = sum(new != old for old, (new, _) in zip(words, results))
        applied = sum(count for _, count in results)
        words = [new for new, _ in results]
        print(f"{number:2}  {rule.text:<24}{changed:8}{applied:8}")

    origins = defaultdict(set)
    for old, new in zip(old_words, words):
        origins[new].add(old)

    print(f"different words: {len(set(old_words))} -> {len(origins)}")
    print(f"letters: {sum(map(len, old_words))} -> {sum(map(len, words))}")
    for old, new in zip(old_words[:5], words):
        print(f"{old} -> {new}")
    print(f"words with several origins: {sum(len(olds) > 1 for olds in origins.values())}")
    ranking = sorted(origins.items(), key=lambda entry: (-len(entry[1]), entry[0]))
    for new, olds in ranking[:5]:
        print(f"{new}: {len(olds)} origins, {' '.join(sorted(olds)[:4])}")


if __name__ == "__main__":
    main()
