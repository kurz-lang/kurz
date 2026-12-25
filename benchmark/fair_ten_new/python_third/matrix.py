from math import sumprod

SIZE = 180
ROUNDS = 60


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_matrix(random):
    return [[random.next(19) - 9 for _ in range(SIZE)] for _ in range(SIZE)]


def multiply(a, b):
    columns = list(zip(*b))
    return [[sumprod(row, column) for column in columns] for row in a]


def iterate(matrix, rounds):
    vector = [1.0] * len(matrix)
    largest = 0.0
    for _ in range(rounds):
        product = [sumprod(row, vector) for row in matrix]
        largest = max(map(abs, product))
        vector = [value / largest for value in product]
    return vector, largest


def main():
    random = Random()
    a = make_matrix(random)
    b = make_matrix(random)
    c = multiply(a, b)

    print(sum(c[i][i] for i in range(SIZE)))
    print(min(map(min, c)), max(map(max, c)))
    row_sums = [sum(row) for row in c]
    largest_sum = max(row_sums)
    print(row_sums.index(largest_sum), largest_sum)

    decimals = [[value / 100 for value in row] for row in c]
    vector, largest = iterate(decimals, ROUNDS)
    print(" ".join(f"{value:.6f}" for value in vector[:4]))
    print(f"{largest:.3f}")


if __name__ == "__main__":
    main()
