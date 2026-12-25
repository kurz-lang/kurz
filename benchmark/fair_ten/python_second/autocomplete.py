SYLLABLES = "ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze".split()
WORD_COUNT = 100_000
SEARCH_COUNT = 3000
PREFIX_LENGTH = 4


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Node:
    def __init__(self):
        self.children = {}
        self.count = 0


class Trie:
    def __init__(self):
        self.root = Node()

    def add(self, word):
        node = self.root
        for letter in word:
            if letter not in node.children:
                node.children[letter] = Node()
            node = node.children[letter]
        node.count += 1

    def search(self, prefix):
        node = self.root
        for letter in prefix:
            node = node.children.get(letter)
            if node is None:
                return []
        matches = []
        self._collect(node, prefix, matches)
        return sorted(matches, key=lambda match: (-match[1], match[0]))

    def _collect(self, node, word, matches):
        if node.count:
            matches.append((word, node.count))
        for letter, child in node.children.items():
            self._collect(child, word + letter, matches)


def random_word(random):
    length = 2 + random.next(3)
    return "".join(SYLLABLES[random.next(len(SYLLABLES))] for _ in range(length))


def main():
    random = Random()
    trie = Trie()
    for _ in range(WORD_COUNT):
        trie.add(random_word(random))

    match_total = 0
    best_total = 0
    for i in range(SEARCH_COUNT):
        prefix = random_word(random)[:PREFIX_LENGTH]
        matches = trie.search(prefix)
        best = matches[:3]
        match_total += len(matches)
        best_total += sum(count for _, count in best)
        if i < 5:
            print(f"{prefix}: " + ", ".join(f"{word} {count}" for word, count in best))
    print("matches", match_total)
    print("best", best_total)


if __name__ == "__main__":
    main()
