import heapq
from collections import Counter

class Node:
    def __init__(self, count, letter="", left=None, right=None):
        self.count = count
        self.letter = letter
        self.left = left
        self.right = right

def make_text(length):
    seed = 42
    letters = []
    for _ in range(length):
        seed = (seed * 3877 + 29573) % 139968
        a = seed % 26
        seed = (seed * 3877 + 29573) % 139968
        b = seed % 26
        letters.append(chr(97 + min(a, b)))
    return "".join(letters)

def build_tree(counts):
    heap = []
    order = 0
    for letter in sorted(counts):
        heapq.heappush(heap, (counts[letter], order, Node(counts[letter], letter)))
        order += 1
    while len(heap) > 1:
        left = heapq.heappop(heap)[2]
        right = heapq.heappop(heap)[2]
        count = left.count + right.count
        heapq.heappush(heap, (count, order, Node(count, "", left, right)))
        order += 1
    return heap[0][2]

def fill_codes(node, code, codes):
    if node.letter:
        codes[node.letter] = code
    else:
        fill_codes(node.left, code + "0", codes)
        fill_codes(node.right, code + "1", codes)

def decode(bits, root):
    letters = []
    node = root
    for bit in bits:
        node = node.left if bit == "0" else node.right
        if node.letter:
            letters.append(node.letter)
            node = root
    return "".join(letters)

text = make_text(1000000)
counts = Counter(text)
root = build_tree(counts)
codes = {}
fill_codes(root, "", codes)
bits = "".join(codes[letter] for letter in text)
for letter in sorted(codes):
    print(letter, counts[letter], codes[letter])
print("bits", len(bits))
print("same", "yes" if decode(bits, root) == text else "no")
