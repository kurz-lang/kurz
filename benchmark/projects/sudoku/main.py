# Solves sudokus: always tries the empty cell with the fewest possible digits
import sys


class Sudoku:
    def __init__(self, text):
        self.cells = [0] * 81
        self.rows, self.columns, self.boxes = ([[False] * 10 for _ in range(9)] for _ in range(3))
        self.tries = 0
        self.solution = ""
        for i, c in enumerate(text):
            if c != "0":
                self.put(i, int(c), True)

    def put(self, cell, digit, is_there):
        row, column = divmod(cell, 9)
        self.cells[cell] = digit if is_there else 0
        self.rows[row][digit] = self.columns[column][digit] = self.boxes[row // 3 * 3 + column // 3][digit] = is_there

    def possible(self, cell):
        row, column = divmod(cell, 9)
        in_row, in_column, in_box = self.rows[row], self.columns[column], self.boxes[row // 3 * 3 + column // 3]
        return [d for d in range(1, 10) if not (in_row[d] or in_column[d] or in_box[d])]

    def solve(self):
        """How many solutions there are, but at most 2"""
        best_cell, best = -1, []
        for cell in range(81):
            if self.cells[cell] == 0:
                digits = self.possible(cell)
                if best_cell < 0 or len(digits) < len(best):
                    best_cell, best = cell, digits
                    if len(digits) < 2:
                        break
        if best_cell < 0:
            self.solution = "".join(map(str, self.cells))
            return 1
        found = 0
        for digit in best:
            self.tries += 1
            self.put(best_cell, digit, True)
            found += self.solve()
            self.put(best_cell, digit, False)
            if found > 1:
                break
        return found


total = 0
for number, line in enumerate(open(sys.argv[1]), 1):
    sudoku = Sudoku(line.strip())
    found = sudoku.solve()
    total += sudoku.tries
    if number == 1:
        for row in range(9):
            if row in (3, 6):
                print("------+-------+------")
            digits = sudoku.solution[row * 9 : row * 9 + 9]
            print(" | ".join(" ".join(digits[i : i + 3]) for i in (0, 3, 6)))
    print(f"{number:>2} {sudoku.solution} {'one solution' if found == 1 else 'more solutions'}, {sudoku.tries} tries")
print(f"{total} tries")
