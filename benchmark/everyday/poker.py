from collections import Counter

RANKS = "23456789TJQKA"
KINDS = {"41": 7, "32": 6, "311": 3, "221": 2, "2111": 1}
NAMES = ["high card", "pair", "two pairs", "three", "straight", "flush", "full house", "four", "straight flush"]


def score(cards):
    """The kind of hand, then its cards with the most important ones first"""
    counts = Counter(RANKS.index(card[0]) for card in cards)
    groups = sorted(counts, key=lambda v: (-counts[v], -v))
    kind = KINDS.get("".join(str(counts[v]) for v in groups), 0)
    flush = all(card[1] == cards[0][1] for card in cards)
    straight = len(groups) == 5 and groups[0] - groups[4] == 4
    if straight or flush:
        kind = 8 if straight and flush else 5 if flush else 4
    return kind, groups


for line in ["2H 3H 4H 5H 6H, KS KH KD KC 2D", "TS TD 4C 4H 9D, TH TC 5S 5D 2C", "AS KS 9S 4S 2S, 5C 6D 7H 8S 9C", "QS QD QC 2H 2S, AS AD KC KH QH", "AS KD 9C 4S 2D, AH KC 9D 4C 2S"]:
    left, right = (score(hand.split()) for hand in line.split(", "))
    winner = "nobody" if left == right else "left" if left > right else "right"
    print(f"{line}: {NAMES[left[0]]} against {NAMES[right[0]]}, {winner} wins")
