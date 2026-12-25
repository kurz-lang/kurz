from collections import Counter

RANKS = "6789TJQKA"
SUITS = "CDHS"
DECK = [rank + suit for suit in SUITS for rank in RANKS]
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
    deck = DECK.copy()
    for i in range(len(deck) - 1, 0, -1):
        j = random.next(i + 1)
        deck[i], deck[j] = deck[j], deck[i]
    return deck


def find_kind(ranks, counts, is_flush):
    is_straight = len(ranks) == HAND_SIZE and ranks[0] - ranks[-1] == HAND_SIZE - 1
    if is_straight and is_flush:
        return "straight flush"
    if counts == [4, 1]:
        return "four"
    if counts == [3, 2]:
        return "full house"
    if is_flush:
        return "flush"
    if is_straight:
        return "straight"
    if counts[0] == 3:
        return "three"
    if counts == [2, 2, 1]:
        return "two pairs"
    if counts[0] == 2:
        return "pair"
    return "high card"


def evaluate(hand):
    rank_counts = Counter(RANKS.index(rank) for rank, _ in hand)
    ordered = sorted(
        rank_counts.items(), key=lambda item: (item[1], item[0]), reverse=True
    )
    ranks = [rank for rank, _ in ordered]
    counts = [count for _, count in ordered]
    is_flush = len({suit for _, suit in hand}) == 1
    kind = find_kind(ranks, counts, is_flush)
    return -KINDS.index(kind), ranks


def kind_of(score):
    return KINDS[-score[0]]


def main():
    random = Random()
    chips = [0] * PLAYERS
    pot = 0
    dealt_kinds = Counter()
    winning_kinds = Counter()
    shared_rounds = 0
    best_score = None
    best_description = ""

    for round_number in range(1, ROUNDS + 1):
        deck = shuffled_deck(random)
        hands = [deck[player : PLAYERS * HAND_SIZE : PLAYERS] for player in range(PLAYERS)]
        scores = [evaluate(hand) for hand in hands]
        dealt_kinds.update(kind_of(score) for score in scores)

        top_score = max(scores)
        winners = [player for player, score in enumerate(scores) if score == top_score]
        winning_kinds[kind_of(top_score)] += 1
        shared_rounds += len(winners) > 1

        chips = [amount - STAKE for amount in chips]
        share, pot = divmod(pot + STAKE * PLAYERS, len(winners))
        for player in winners:
            chips[player] += share

        if best_score is None or top_score > best_score:
            best_score = top_score
            cards = " ".join(hands[winners[0]])
            best_description = f"round {round_number}, player {winners[0] + 1}: {cards}"

    for kind in KINDS:
        print(f"{kind:<15}{dealt_kinds[kind]:>6}{winning_kinds[kind]:>6}")
    for player, amount in enumerate(chips, 1):
        print(f"player {player}: {amount}")
    print(shared_rounds, pot)
    print(best_description)


if __name__ == "__main__":
    main()
