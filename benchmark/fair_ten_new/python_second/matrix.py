from math import sumprod

SIZE = 180
ITERATIONS = 60


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_matrix(random):
    return [[random.next(19) - 9 for _ in range(SIZE)] for _ in range(SIZE)]


def multiply(left, right):
    columns = list(zip(*right))
    return [[sumprod(row, column) for column in columns] for row in left]


def main():
    random = RandomGenerator()
    a = make_matrix(random)
    b = make_matrix(random)
    c = multiply(a, b)

    print(sum(c[i][i] for i in range(SIZE)))
    print(min(map(min, c)), max(map(max, c)))
    row_sums = [sum(row) for row in c]
    largest_sum = max(row_sums)
    print(row_sums.index(largest_sum), largest_sum)

    decimals = [[number / 100 for number in row] for row in c]
    vector = [1.0] * SIZE
    for _ in range(ITERATIONS):
        product = [sumprod(row, vector) for row in decimals]
        scale = max(map(abs, product))
        vector = [value / scale for value in product]
    print(" ".join(f"{value:.6f}" for value in vector[:4]))
    print(f"{scale:.3f}")


if __name__ == "__main__":
    main()
