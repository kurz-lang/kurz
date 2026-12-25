from itertools import combinations_with_replacement

FACES = 6
FACE_SUM = 30


def margin(die, other):
    return sum((a > b) - (a < b) for a in die for b in other)


def find_rings(beats, beaten_by):
    for first, losers in enumerate(beats):
        for second in sorted(losers):
            if second < first:
                continue
            for third in sorted(beats[second] & beaten_by[first]):
                if third > first:
                    yield first, second, third


def main():
    dice = [
        die
        for die in combinations_with_replacement(range(1, 10), FACES)
        if sum(die) == FACE_SUM
    ]
    names = ["".join(map(str, die)) for die in dice]
    indices = range(len(dice))
    margins = [[margin(die, other) for other in dice] for die in dice]
    beats = [{j for j in indices if margins[i][j] > 0} for i in indices]
    beaten_by = [{j for j in indices if margins[i][j] < 0} for i in indices]
    drawn = sum(margins[i][j] == 0 for i in indices for j in range(i))

    ring_count = 0
    best_ring = None
    best_margin = 0
    for ring in find_rings(beats, beaten_by):
        ring_count += 1
        a, b, c = ring
        smallest = min(margins[a][b], margins[b][c], margins[c][a])
        if smallest > best_margin:
            best_ring, best_margin = ring, smallest

    winner = max(indices, key=lambda i: len(beats[i]))
    loser = max(indices, key=lambda i: len(beaten_by[i]))
    print(f"dice: {len(dice)}")
    print(f"drawn pairs: {drawn}")
    print(f"most wins: {names[winner]} {len(beats[winner])}")
    print(f"most losses: {names[loser]} {len(beaten_by[loser])}")
    print(f"rings: {ring_count}")
    print(f"best ring: {' '.join(names[i] for i in best_ring)} margin {best_margin}")
    print(f"dice that never lose: {sum(not winners for winners in beaten_by)}")


if __name__ == "__main__":
    main()
