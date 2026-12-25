import re
from dataclasses import dataclass
from string import ascii_uppercase

ROW_COUNT = 200
ROUNDS = 30
SHOWN_CELLS = ("A1", "E7", "M100", "Z200", "X9", "Z9")
TOKEN_PATTERN = re.compile(r"\d+|[A-Z]+\d+|[A-Z]+|[-+*():]")
FUNCTIONS = {"SUM": sum, "MIN": min, "MAX": max}


@dataclass
class Cell:
    formula: str
    value: int = 0
    is_known: bool = False
    is_running: bool = False
    is_bad: bool = False


class Sheet:
    def __init__(self):
        self.cells = {}

    def set(self, name, formula):
        if name in self.cells:
            self.cells[name].formula = formula
        else:
            self.cells[name] = Cell(formula)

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
            formula = Formula(cell.formula, self)
            cell.value = formula.evaluate()
            cell.is_bad = cell.is_bad or formula.uses_bad_cell
            cell.is_running = False
            cell.is_known = True
        return cell


class Formula:
    def __init__(self, text, sheet):
        self.tokens = TOKEN_PATTERN.findall(text)
        self.position = 0
        self.sheet = sheet
        self.uses_bad_cell = False

    def evaluate(self):
        value = self.parse_sum()
        if self.peek() is not None:
            raise ValueError(f"unexpected {self.peek()!r}")
        return value

    def peek(self):
        if self.position < len(self.tokens):
            return self.tokens[self.position]
        return None

    def take(self):
        token = self.tokens[self.position]
        self.position += 1
        return token

    def expect(self, wanted):
        token = self.take()
        if token != wanted:
            raise ValueError(f"expected {wanted!r}, found {token!r}")

    def parse_sum(self):
        value = self.parse_product()
        while self.peek() in ("+", "-"):
            if self.take() == "+":
                value += self.parse_product()
            else:
                value -= self.parse_product()
        return value

    def parse_product(self):
        value = self.parse_factor()
        while self.peek() == "*":
            self.take()
            value *= self.parse_factor()
        return value

    def parse_factor(self):
        token = self.take()
        if token.isdigit():
            return int(token)
        if token == "-":
            return -self.parse_factor()
        if token == "(":
            value = self.parse_sum()
            self.expect(")")
            return value
        if token in FUNCTIONS:
            return FUNCTIONS[token](self.parse_range())
        return self.cell_value(token)

    def parse_range(self):
        self.expect("(")
        first = self.take()
        self.expect(":")
        last = self.take()
        self.expect(")")
        columns = range(
            ascii_uppercase.index(first[0]), ascii_uppercase.index(last[0]) + 1
        )
        rows = range(int(first[1:]), int(last[1:]) + 1)
        return [
            self.cell_value(f"{ascii_uppercase[column]}{row}")
            for column in columns
            for row in rows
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
    for round_number in range(ROUNDS):
        sheet.set("A1", str(round_number * 10))
        sheet.clear()
        cells = [sheet.evaluate(name) for name in sheet.cells]
        errors = sum(cell.is_bad for cell in cells)
        total = sum(cell.value for cell in cells if not cell.is_bad)
        checksum = (checksum * 31 + abs(total)) % 1000007

    print("last total", total)
    print("errors", errors)
    print("checksum", checksum)
    for name in SHOWN_CELLS:
        cell = sheet.evaluate(name)
        print(name, "CYCLE" if cell.is_bad else cell.value)


if __name__ == "__main__":
    main()
