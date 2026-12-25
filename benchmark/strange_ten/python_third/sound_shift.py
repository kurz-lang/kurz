import re
from collections import defaultdict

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
WORD_COUNT = 24000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Rule:
    SPECIAL_PARTS = {"V": "[aeiou]", "C": "[^aeiou]"}

    def __init__(self, text):
        self.text = text
        change, context = text.split("/")
        old, new = (side.strip() for side in change.split(">"))
        left, right = context.split("_")
        before = self._pattern(left, edge="^")
        after = self._pattern(right, edge="$")
        self.pattern = re.compile(f"(?<={before}){old}(?={after})")
        old_letters = old.strip("[]")
        if new.startswith("["):
            self.replacements = dict(zip(old_letters, new.strip("[]")))
        else:
            self.replacements = dict.fromkeys(old_letters, new)

    def _pattern(self, parts, edge):
        special = self.SPECIAL_PARTS | {"#": edge}
        return "".join(special.get(part, part) for part in parts.split())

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
        new_words = [word for word, _ in results]
        changed = sum(old != new for old, new in zip(words, new_words))
        applied = sum(count for _, count in results)
        print(f"{number:2}  {rule.text:<24}{changed:8}{applied:8}")
        words = new_words

    print(f"different words: {len(set(old_words))} -> {len(set(words))}")
    print(f"letters: {sum(map(len, old_words))} -> {sum(map(len, words))}")
    for old, new in zip(old_words[:5], words):
        print(f"{old} -> {new}")

    origins = defaultdict(set)
    for old, new in zip(old_words, words):
        origins[new].add(old)
    several = sum(len(sources) > 1 for sources in origins.values())
    print(f"words with several origins: {several}")
    ranking = sorted(origins.items(), key=lambda item: (-len(item[1]), item[0]))
    for word, sources in ranking[:5]:
        print(f"{word}: {len(sources)} origins, {' '.join(sorted(sources)[:4])}")


if __name__ == "__main__":
    main()
