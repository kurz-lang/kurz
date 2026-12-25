import heapq
from collections import Counter
from dataclasses import dataclass
from string import ascii_lowercase

TEXT_LENGTH = 1_000_000


@dataclass
class Node:
    letter: str | None = None
    left: "Node | None" = None
    right: "Node | None" = None


def make_text(length):
    seed = 42
    letters = []
    for _ in range(length):
        seed = (seed * 3877 + 29573) % 139968
        first = seed % 26
        seed = (seed * 3877 + 29573) % 139968
        second = seed % 26
        letters.append(ascii_lowercase[min(first, second)])
    return "".join(letters)


def build_tree(counts):
    heap = [
        (count, order, Node(letter))
        for order, (letter, count) in enumerate(sorted(counts.items()))
    ]
    heapq.heapify(heap)
    next_order = len(heap)
    while len(heap) > 1:
        left_count, _, left = heapq.heappop(heap)
        right_count, _, right = heapq.heappop(heap)
        parent = Node(left=left, right=right)
        heapq.heappush(heap, (left_count + right_count, next_order, parent))
        next_order += 1
    return heap[0][2]


def make_codes(node, prefix=""):
    if node.letter is not None:
        return {node.letter: prefix}
    return make_codes(node.left, prefix + "0") | make_codes(node.right, prefix + "1")


def decode(bits, tree):
    letters = []
    node = tree
    for bit in bits:
        node = node.left if bit == "0" else node.right
        if node.letter is not None:
            letters.append(node.letter)
            node = tree
    return "".join(letters)


def main():
    text = make_text(TEXT_LENGTH)
    counts = Counter(text)
    tree = build_tree(counts)
    codes = make_codes(tree)
    for letter in sorted(counts):
        print(letter, counts[letter], codes[letter])
    encoded = "".join(codes[letter] for letter in text)
    print("bits", len(encoded))
    print("same", "yes" if decode(encoded, tree) == text else "no")


if __name__ == "__main__":
    main()
