def multiply(a, b):
    return [[sum(x * y for x, y in zip(row, column)) for column in zip(*b)] for row in a]


for row in multiply([[1, 2, 3], [4, 5, 6]], [[7, 8], [9, 10], [11, 12]]):
    print(*row)
