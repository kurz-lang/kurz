SIZE = 9


def solve(size):
    solutions = []
    placed = []
    used_columns = set()
    used_rising = set()
    used_falling = set()

    def place_row(row):
        if row == size:
            solutions.append(tuple(placed))
            return
        for column in range(size):
            rising = row + column
            falling = row - column
            if column in used_columns or rising in used_rising or falling in used_falling:
                continue
            placed.append(column)
            used_columns.add(column)
            used_rising.add(rising)
            used_falling.add(falling)
            place_row(row + 1)
            placed.pop()
            used_columns.remove(column)
            used_rising.remove(rising)
            used_falling.remove(falling)

    place_row(0)
    return solutions


def draw(solution):
    for queen in solution:
        print(" ".join("Q" if column == queen else "." for column in range(len(solution))))


def main():
    solutions = solve(SIZE)
    print(len(solutions))
    draw(solutions[0])
    draw(solutions[-1])


if __name__ == "__main__":
    main()
