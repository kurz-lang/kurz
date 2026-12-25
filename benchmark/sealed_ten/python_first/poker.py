from collections import Counter
from typing import NamedTuple

RANKS = "6789TJQKA"
SUITS = "CDHS"
RANK_VALUES = {rank: value for value, rank in enumerate(RANKS)}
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
KIND_STRENGTHS = {kind: -place for place, kind in enumerate(KINDS)}
ROUNDS = 8000
PLAYERS = 5
HAND_SIZE = 5
STAKE = 10


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Score(NamedTuple):
    strength: int
    ranks: list[int]

    @property
    def kind(self) -> str:
        return KINDS[-self.strength]


class BestHand(NamedTuple):
    score: Score
    round_number: int
    player: int
    cards: list[str]


def shuffled_deck(random: Random) -> list[str]:
    deck = [rank + suit for suit in SUITS for rank in RANKS]
    for i in range(len(deck) - 1, 0, -1):
        j = random.next(i + 1)
        deck[i], deck[j] = deck[j], deck[i]
    return deck


def find_kind(counts: list[int], ranks: list[int], is_flush: bool) -> str:
    is_straight = len(ranks) == HAND_SIZE and ranks[0] - ranks[-1] == HAND_SIZE - 1
    if is_straight and is_flush:
        return "straight flush"
    if counts[0] == 4:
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


def score_hand(cards: list[str]) -> Score:
    rank_counts = Counter(RANK_VALUES[card[0]] for card in cards)
    groups = sorted(((count, rank) for rank, count in rank_counts.items()), reverse=True)
    counts = [count for count, _ in groups]
    ranks = [rank for _, rank in groups]
    is_flush = len({card[1] for card in cards}) == 1
    return Score(KIND_STRENGTHS[find_kind(counts, ranks, is_flush)], ranks)


def main() -> None:
    random = Random()
    chips = [0] * PLAYERS
    pot = 0
    dealt: Counter[str] = Counter()
    won: Counter[str] = Counter()
    shared_rounds = 0
    best: BestHand | None = None

    for round_number in range(1, ROUNDS + 1):
        deck = shuffled_deck(random)
        hands = [deck[player : PLAYERS * HAND_SIZE : PLAYERS] for player in range(PLAYERS)]
        scores = [score_hand(hand) for hand in hands]
        dealt.update(score.kind for score in scores)

        top_score = max(scores)
        winners = [player for player, score in enumerate(scores) if score == top_score]
        won[top_score.kind] += 1
        shared_rounds += len(winners) > 1

        for player in range(PLAYERS):
            chips[player] -= STAKE
        pot += STAKE * PLAYERS
        share, pot = divmod(pot, len(winners))
        for player in winners:
            chips[player] += share

        if best is None or top_score > best.score:
            best = BestHand(top_score, round_number, winners[0] + 1, hands[winners[0]])

    for kind in KINDS:
        print(f"{kind:<15}{dealt[kind]:>6}{won[kind]:>6}")
    for player, amount in enumerate(chips, start=1):
        print(f"player {player}: {amount}")
    print(shared_rounds, pot)
    print(f"round {best.round_number}, player {best.player}: {' '.join(best.cards)}")


if __name__ == "__main__":
    main()
