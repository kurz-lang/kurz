from fractions import Fraction


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


# Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
def reduce(rows):
    size = len(rows)
    determinant = Fraction(1)
    for i in range(size):
        pivot = next((r for r in range(i, size) if rows[r][i]), None)
        if pivot is None:
            return Fraction(0)
        if pivot != i:
            rows[i], rows[pivot] = rows[pivot], rows[i]
            determinant = -determinant
        first = rows[i][i]
        determinant *= first
        rows[i] = [x / first for x in rows[i]]
        for r in range(size):
            if r != i and rows[r][i]:
                times = rows[r][i]
                rows[r] = [x - times * y for x, y in zip(rows[r], rows[i])]
    return determinant


def solve(matrix, right):
    rows = [row + [value] for row, value in zip(matrix, right)]
    determinant = reduce(rows)
    return determinant, [row[-1] for row in rows]


def inverse(matrix):
    size = len(matrix)
    rows = [row + [Fraction(int(i == j)) for j in range(size)] for i, row in enumerate(matrix)]
    determinant = reduce(rows)
    return determinant, [row[size:] for row in rows]


def multiply(a, b):
    return [[sum(x * y for x, y in zip(row, column)) for column in zip(*b)] for row in a]


def show(matrix):
    width = max(len(str(x)) for row in matrix for x in row)
    for row in matrix:
        print("  " + " ".join(f"{str(x):>{width}}" for x in row))


def numbers(text):
    return [[Fraction(x) for x in row.split()] for row in text.split("/")]


matrix = numbers("2 1 -1/-3 -1 2/-2 1 2")
determinant, answer = solve(matrix, [Fraction(8), Fraction(-11), Fraction(-3)])
print(f"determinant {determinant}, answer {' '.join(map(str, answer))}")
matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2")
determinant, other = inverse(matrix)
print(f"determinant {determinant}, inverse:")
show(other)
print("times the matrix:")
show(multiply(matrix, other))
print(f"determinant {solve(numbers('1 2/2 4'), [Fraction(1), Fraction(2)])[0]}")

random = Random(21)
total, singular, largest = Fraction(0), 0, 0
for _ in range(3000):
    matrix = [[Fraction(random.below(9) - 4) for _ in range(4)] for _ in range(4)]
    determinant, answer = solve(matrix, [Fraction(random.below(9)) for _ in range(4)])
    if not determinant:
        singular += 1
        continue
    largest = max(largest, *(x.denominator for x in answer))
    total += abs(determinant)
print(f"{singular} without an answer, largest denominator {largest}, determinants together {total}")
