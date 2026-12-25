SYLLABLES = "ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze".split()
WORD_COUNT = 100_000
SEARCH_COUNT = 3000
PREFIX_LENGTH = 4
SHOWN_SEARCHES = 5
BEST_COUNT = 3


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968

    def word(self):
        syllable_count = 2 + self.next(3)
        return "".join(
            SYLLABLES[self.next(len(SYLLABLES))] for _ in range(syllable_count)
        )


class TrieNode:
    __slots__ = ("children", "count")

    def __init__(self):
        self.children = {}
        self.count = 0


class Trie:
    def __init__(self):
        self.root = TrieNode()

    def add(self, word):
        node = self.root
        for letter in word:
            if letter not in node.children:
                node.children[letter] = TrieNode()
            node = node.children[letter]
        node.count += 1

    def search(self, prefix):
        node = self.root
        for letter in prefix:
            node = node.children.get(letter)
            if node is None:
                return []
        matches = self._collect(node, prefix)
        return sorted(matches, key=lambda match: (-match[1], match[0]))

    def _collect(self, node, word):
        if node.count:
            yield word, node.count
        for letter, child in node.children.items():
            yield from self._collect(child, word + letter)


def main():
    random = RandomGenerator()
    trie = Trie()
    for _ in range(WORD_COUNT):
        trie.add(random.word())

    match_total = 0
    best_total = 0
    for search in range(SEARCH_COUNT):
        prefix = random.word()[:PREFIX_LENGTH]
        matches = trie.search(prefix)
        best = matches[:BEST_COUNT]
        match_total += len(matches)
        best_total += sum(count for _, count in best)
        if search < SHOWN_SEARCHES:
            print(f"{prefix}: {', '.join(f'{word} {count}' for word, count in best)}")
    print("matches", match_total)
    print("best", best_total)


if __name__ == "__main__":
    main()
