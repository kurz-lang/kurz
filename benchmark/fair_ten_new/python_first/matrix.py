from operator import mul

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


def dot(left, right):
    return sum(map(mul, left, right))


def multiply(left, right):
    columns = list(zip(*right))
    return [[dot(row, column) for column in columns] for row in left]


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

    decimals = [[number / 100 for number in row] for row in c]
    vector = [1.0] * SIZE
    for _ in range(ROUNDS):
        product = [dot(row, vector) for row in decimals]
        largest = max(map(abs, product))
        vector = [number / largest for number in product]
    print(*(f"{number:.6f}" for number in vector[:4]))
    print(f"{largest:.3f}")


if __name__ == "__main__":
    main()
