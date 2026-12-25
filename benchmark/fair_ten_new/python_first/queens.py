SIZE = 9


def solve(size):
    solutions = []
    placed = []
    columns = set()
    rising = set()
    falling = set()

    def place(row):
        if row == size:
            solutions.append(placed.copy())
            return
        for column in range(size):
            if column in columns or row + column in rising or row - column in falling:
                continue
            placed.append(column)
            columns.add(column)
            rising.add(row + column)
            falling.add(row - column)
            place(row + 1)
            placed.pop()
            columns.remove(column)
            rising.remove(row + column)
            falling.remove(row - column)

    place(0)
    return solutions


def draw(solution):
    for queen in solution:
        print(*("Q" if column == queen else "." for column in range(len(solution))))


def main():
    solutions = solve(SIZE)
    print(len(solutions))
    draw(solutions[0])
    draw(solutions[-1])


if __name__ == "__main__":
    main()
