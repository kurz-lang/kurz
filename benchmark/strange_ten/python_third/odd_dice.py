from itertools import combinations_with_replacement

FACES = 6
FACE_SUM = 30


def margin(die, other):
    return sum((a > b) - (a < b) for a in die for b in other)


def find_rings(margins, beaten_by):
    for first, targets in enumerate(beaten_by):
        for second in targets:
            if second < first:
                continue
            for third in beaten_by[second]:
                if third > first and margins[third][first] > 0:
                    smallest = min(
                        margins[first][second],
                        margins[second][third],
                        margins[third][first],
                    )
                    yield smallest, (first, second, third)


def main():
    dice = [
        faces
        for faces in combinations_with_replacement(range(1, 10), FACES)
        if sum(faces) == FACE_SUM
    ]
    names = ["".join(map(str, faces)) for faces in dice]
    indices = range(len(dice))
    margins = [[margin(die, other) for other in dice] for die in dice]
    beaten_by = [[j for j in indices if margins[i][j] > 0] for i in indices]
    wins = [len(beaten) for beaten in beaten_by]
    losses = [sum(value < 0 for value in row) for row in margins]
    drawn = sum(margins[i][j] == 0 for i in indices for j in range(i))
    rings = list(find_rings(margins, beaten_by))
    best_margin, best_ring = min(rings, key=lambda ring: (-ring[0], ring[1]))
    winner = max(indices, key=wins.__getitem__)
    loser = max(indices, key=losses.__getitem__)

    print(f"dice: {len(dice)}")
    print(f"drawn pairs: {drawn}")
    print(f"most wins: {names[winner]} {wins[winner]}")
    print(f"most losses: {names[loser]} {losses[loser]}")
    print(f"rings: {len(rings)}")
    print(f"best ring: {' '.join(names[i] for i in best_ring)} margin {best_margin}")
    print(f"dice that never lose: {losses.count(0)}")


if __name__ == "__main__":
    main()
