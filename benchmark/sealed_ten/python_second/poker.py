from collections import Counter

RANKS = "6789TJQKA"
SUITS = "CDHS"
KINDS = [
    "straight flush",
    "four",
    "full house",
    "flush",
    "straight",
    "three",
    "two pairs",
    "pair",
    "high card",
]
KINDS_BY_COUNTS = {
    (4, 1): "four",
    (3, 2): "full house",
    (3, 1, 1): "three",
    (2, 2, 1): "two pairs",
    (2, 1, 1, 1): "pair",
}
STRENGTH = {kind: len(KINDS) - place for place, kind in enumerate(KINDS)}
RANK_VALUES = {rank: value for value, rank in enumerate(RANKS)}
ROUNDS = 8000
PLAYERS = 5
HAND_SIZE = 5
STAKE = 10


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def shuffled_deck(random):
    deck = [rank + suit for suit in SUITS for rank in RANKS]
    for i in range(len(deck) - 1, 0, -1):
        j = random.next(i + 1)
        deck[i], deck[j] = deck[j], deck[i]
    return deck


def evaluate(hand):
    counts = Counter(RANK_VALUES[rank] for rank, _ in hand)
    ranks = sorted(counts, key=lambda rank: (counts[rank], rank), reverse=True)
    is_flush = len({suit for _, suit in hand}) == 1
    is_straight = len(ranks) == HAND_SIZE and ranks[0] - ranks[-1] == HAND_SIZE - 1

    if is_straight and is_flush:
        kind = "straight flush"
    elif is_flush:
        kind = "flush"
    elif is_straight:
        kind = "straight"
    else:
        kind = KINDS_BY_COUNTS.get(tuple(counts[rank] for rank in ranks), "high card")
    return kind, (STRENGTH[kind], ranks)


def main():
    random = Random()
    dealt = Counter()
    won = Counter()
    chips = [0] * PLAYERS
    pot = 0
    shared_rounds = 0
    best_score = None
    best_description = ""

    for round_number in range(1, ROUNDS + 1):
        deck = shuffled_deck(random)
        hands = [deck[player : PLAYERS * HAND_SIZE : PLAYERS] for player in range(PLAYERS)]
        scores = []
        for player, hand in enumerate(hands):
            chips[player] -= STAKE
            pot += STAKE
            kind, score = evaluate(hand)
            dealt[kind] += 1
            scores.append(score)
            if best_score is None or score > best_score:
                best_score = score
                best_description = (
                    f"round {round_number}, player {player + 1}: {' '.join(hand)}"
                )

        winning_score = max(scores)
        winners = [player for player, score in enumerate(scores) if score == winning_score]
        won[evaluate(hands[winners[0]])[0]] += 1
        shared_rounds += len(winners) > 1
        share, pot = divmod(pot, len(winners))
        for player in winners:
            chips[player] += share

    for kind in KINDS:
        print(f"{kind:<15}{dealt[kind]:>6}{won[kind]:>6}")
    for player, amount in enumerate(chips, 1):
        print(f"player {player}: {amount}")
    print(shared_rounds, pot)
    print(best_description)


if __name__ == "__main__":
    main()
