# Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
import sys
from collections import Counter

LIMIT = 2


class Trie:
    def __init__(self):
        self.next = [0] * 26  # 26 places for each node; 0 is no node
        self.used = [0]  # how often the word that ends here is used

    def add(self, word, used):
        node = 0
        for c in word:
            place = node * 26 + ord(c) - 97
            if self.next[place] == 0:
                self.next[place] = len(self.used)
                self.next += [0] * 26
                self.used.append(0)
            node = self.next[place]
        self.used[node] = used

    def has(self, word):
        node = 0
        for c in word:
            node = self.next[node * 26 + ord(c) - 97]
            if node == 0:
                return False
        return self.used[node] > 0

    def suggest(self, word):
        found = []  # (distance, -used, word)
        self.visit(0, "", [ord(c) - 97 for c in word], list(range(len(word) + 1)), found)
        return [word for _, _, word in sorted(found)[:3]]

    def visit(self, node, text, word, row, found):
        """row has the distances between the text of this node and each start of the word"""
        if self.used[node] and row[-1] <= LIMIT:
            found.append((row[-1], -self.used[node], text))
        for letter in range(26):
            child = self.next[node * 26 + letter]
            if child == 0:
                continue
            below = [row[0] + 1]
            nearest = below[0]
            for i, c in enumerate(word):
                distance = min(row[i + 1] + 1, below[i] + 1, row[i] + (c != letter))
                below.append(distance)
                if distance < nearest:
                    nearest = distance
            if nearest <= LIMIT:
                self.visit(child, text + chr(letter + 97), word, below, found)


trie = Trie()
lines = open(sys.argv[1]).read().splitlines()
middle = lines.index("=====")
for line in lines[:middle]:
    word, used = line.split()
    trie.add(word, int(used))

suggestions = {}
wrong = Counter()
total = 0
for number, line in enumerate(lines[middle + 1 :], 1):
    for word in line.split():
        total += 1
        if trie.has(word):
            continue
        wrong[word] += 1
        if word not in suggestions:
            suggestions[word] = trie.suggest(word)
            print(f"line {number}: {word} -> {', '.join(suggestions[word]) or 'no idea'}")
print(f"{total} words, {wrong.total()} wrong, {len(wrong)} different, {len(trie.used)} nodes")
for word, count in sorted(wrong.items(), key=lambda x: (-x[1], x[0]))[:5]:
    print(f"  {word} {count}")
