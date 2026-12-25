import re
from string import ascii_uppercase

ROW_COUNT = 200
ROUNDS = 30
TOKEN = re.compile(r"[A-Z]+\d+|[A-Z]+|\d+|[-+*():]")
FUNCTIONS = {"SUM": sum, "MIN": min, "MAX": max}


class Cell:
    def __init__(self):
        self.formula = "0"
        self.value = 0
        self.is_known = False
        self.is_bad = False
        self.is_running = False


class Sheet:
    def __init__(self):
        self.cells = {
            f"{column}{row}": Cell()
            for column in ascii_uppercase
            for row in range(1, ROW_COUNT + 1)
        }

    def set(self, name, formula):
        self.cells[name].formula = formula

    def clear(self):
        for cell in self.cells.values():
            cell.is_known = False
            cell.is_bad = False

    def evaluate(self, name):
        cell = self.cells[name]
        if cell.is_running:
            cell.is_bad = True
        elif not cell.is_known:
            cell.is_running = True
            formula = Formula(self, cell.formula)
            value = formula.evaluate()
            cell.is_running = False
            cell.is_known = True
            if formula.uses_bad_cell:
                cell.is_bad = True
            else:
                cell.value = value
        return cell


class Formula:
    def __init__(self, sheet, text):
        self.sheet = sheet
        self.tokens = TOKEN.findall(text)
        self.position = 0
        self.uses_bad_cell = False

    def evaluate(self):
        value = self.expression()
        if self.peek() is not None:
            raise ValueError(f"unexpected {self.peek()!r}")
        return value

    def peek(self):
        return self.tokens[self.position] if self.position < len(self.tokens) else None

    def take(self):
        token = self.peek()
        self.position += 1
        return token

    def expect(self, wanted):
        token = self.take()
        if token != wanted:
            raise ValueError(f"expected {wanted!r}, found {token!r}")

    def expression(self):
        value = self.term()
        while self.peek() in ("+", "-"):
            if self.take() == "+":
                value += self.term()
            else:
                value -= self.term()
        return value

    def term(self):
        value = self.factor()
        while self.peek() == "*":
            self.take()
            value *= self.factor()
        return value

    def factor(self):
        token = self.take()
        if token is None:
            raise ValueError("unexpected end of formula")
        if token == "(":
            value = self.expression()
            self.expect(")")
            return value
        if token.isdigit():
            return int(token)
        if token in FUNCTIONS:
            return FUNCTIONS[token](self.range_values())
        return self.cell_value(token)

    def range_values(self):
        self.expect("(")
        first = self.take()
        self.expect(":")
        last = self.take()
        self.expect(")")
        first_column, last_column = map(ascii_uppercase.index, (first[0], last[0]))
        return [
            self.cell_value(f"{column}{row}")
            for column in ascii_uppercase[first_column : last_column + 1]
            for row in range(int(first[1:]), int(last[1:]) + 1)
        ]

    def cell_value(self, name):
        cell = self.sheet.evaluate(name)
        if cell.is_bad:
            self.uses_bad_cell = True
        return cell.value


def make_formula(column, row):
    if column == 0:
        return str(row * 37 % 101)
    previous = ascii_uppercase[column - 1]
    kind = (column + row) % 4
    if kind == 0 and row > 1:
        return f"{previous}{row}+{previous}{row - 1}"
    if kind == 1:
        cells = f"A{row}:{previous}{row}"
        return f"MAX({cells})-MIN({cells})+{column}"
    if kind == 2:
        return f"SUM(A1:A{row})-{previous}{row}"
    return f"({previous}{row}+3)*2-A{row}"


def make_sheet():
    sheet = Sheet()
    for column, letter in enumerate(ascii_uppercase):
        for row in range(1, ROW_COUNT + 1):
            sheet.set(f"{letter}{row}", make_formula(column, row))
    sheet.set("X9", "Y9+1")
    sheet.set("Y9", "X9*2")
    return sheet


def main():
    sheet = make_sheet()
    checksum = 0
    for i in range(ROUNDS):
        sheet.set("A1", str(i * 10))
        sheet.clear()
        cells = [sheet.evaluate(name) for name in sheet.cells]
        errors = sum(cell.is_bad for cell in cells)
        total = sum(cell.value for cell in cells if not cell.is_bad)
        checksum = (checksum * 31 + abs(total)) % 1000007

    print("last total", total)
    print("errors", errors)
    print("checksum", checksum)
    for name in ("A1", "E7", "M100", "Z200", "X9", "Z9"):
        cell = sheet.evaluate(name)
        print(name, "CYCLE" if cell.is_bad else cell.value)


if __name__ == "__main__":
    main()
