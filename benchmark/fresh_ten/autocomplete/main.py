SYLLABLES = "ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze".split()

class Node:
    def __init__(self):
        self.children = {}
        self.count = 0

class Random:
    def __init__(self):
        self.seed = 42

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968

def make_word(random):
    return "".join(SYLLABLES[random.next(20)] for _ in range(2 + random.next(3)))

def insert(root, word):
    node = root
    for letter in word:
        if letter not in node.children:
            node.children[letter] = Node()
        node = node.children[letter]
    node.count += 1

def collect(node, word, found):
    if node.count > 0:
        found.append((word, node.count))
    for letter, child in node.children.items():
        collect(child, word + letter, found)

def complete(root, prefix):
    node = root
    for letter in prefix:
        if letter not in node.children:
            return []
        node = node.children[letter]
    found = []
    collect(node, prefix, found)
    found.sort(key=lambda match: (-match[1], match[0]))
    return found

random = Random()
root = Node()
for _ in range(100000):
    insert(root, make_word(random))
matches = 0
best_total = 0
for i in range(3000):
    prefix = make_word(random)[:4]
    found = complete(root, prefix)
    matches += len(found)
    best_total += sum(count for _, count in found[:3])
    if i < 5:
        print(f"{prefix}:", ", ".join(f"{word} {count}" for word, count in found[:3]))
print("matches", matches)
print("best", best_total)
