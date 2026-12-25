import heapq
from collections import Counter
from string import ascii_lowercase

TEXT_LENGTH = 1_000_000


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
    heap = [(counts[letter], order, letter) for order, letter in enumerate(sorted(counts))]
    heapq.heapify(heap)
    order = len(heap)
    while len(heap) > 1:
        left_count, _, left = heapq.heappop(heap)
        right_count, _, right = heapq.heappop(heap)
        heapq.heappush(heap, (left_count + right_count, order, (left, right)))
        order += 1
    return heap[0][2]


def make_codes(node, prefix=""):
    if isinstance(node, str):
        return {node: prefix}
    left, right = node
    return make_codes(left, prefix + "0") | make_codes(right, prefix + "1")


def decode(bits, tree):
    letters = []
    node = tree
    for bit in bits:
        node = node[bit == "1"]
        if isinstance(node, str):
            letters.append(node)
            node = tree
    return "".join(letters)


def main():
    text = make_text(TEXT_LENGTH)
    counts = Counter(text)
    tree = build_tree(counts)
    codes = make_codes(tree)
    for letter in sorted(counts):
        print(letter, counts[letter], codes[letter])
    bits = "".join(codes[letter] for letter in text)
    print("bits", len(bits))
    print("same", "yes" if decode(bits, tree) == text else "no")


if __name__ == "__main__":
    main()
