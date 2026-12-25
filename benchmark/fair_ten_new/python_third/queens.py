SIZE = 9


def solve(placed=()):
    row = len(placed)
    if row == SIZE:
        yield placed
        return
    for column in range(SIZE):
        if all(
            column != other and abs(column - other) != row - other_row
            for other_row, other in enumerate(placed)
        ):
            yield from solve((*placed, column))


def draw(solution):
    for queen in solution:
        print(" ".join("Q" if column == queen else "." for column in range(SIZE)))


def main():
    solutions = list(solve())
    print(len(solutions))
    draw(solutions[0])
    draw(solutions[-1])


if __name__ == "__main__":
    main()
