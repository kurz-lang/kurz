from itertools import combinations_with_replacement

FACE_SUM = 30


def margin(die, other):
    return sum((a > b) - (a < b) for a in die for b in other)


def find_rings(beats):
    for first, beaten in enumerate(beats):
        for second in beaten:
            if second < first:
                continue
            for third in beats[second]:
                if third > first and first in beats[third]:
                    yield first, second, third


def main():
    dice = [die for die in combinations_with_replacement(range(1, 10), 6) if sum(die) == FACE_SUM]
    names = ["".join(map(str, die)) for die in dice]
    count = len(dice)
    margins = [[margin(die, other) for other in dice] for die in dice]
    beats = [[j for j in range(count) if row[j] > 0] for row in margins]
    wins = [len(beaten) for beaten in beats]
    losses = [sum(value < 0 for value in row) for row in margins]
    drawn = sum(margins[i][j] == 0 for i in range(count) for j in range(i + 1, count))

    def smallest_margin(ring):
        first, second, third = ring
        return min(margins[first][second], margins[second][third], margins[third][first])

    rings = sorted(find_rings(beats))
    best_ring = max(rings, key=smallest_margin)
    winner = wins.index(max(wins))
    loser = losses.index(max(losses))

    print(f"dice: {count}")
    print(f"drawn pairs: {drawn}")
    print(f"most wins: {names[winner]} {wins[winner]}")
    print(f"most losses: {names[loser]} {losses[loser]}")
    print(f"rings: {len(rings)}")
    print("best ring:", *(names[i] for i in best_ring), "margin", smallest_margin(best_ring))
    print(f"dice that never lose: {losses.count(0)}")


if __name__ == "__main__":
    main()
