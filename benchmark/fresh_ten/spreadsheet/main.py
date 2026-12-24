ROWS = 200
COLUMNS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"

class Cell:
    def __init__(self, formula):
        self.formula = formula
        self.state = "new"
        self.value = 0

class Sheet:
    def __init__(self):
        self.cells = {}

    def set(self, name, formula):
        self.cells[name] = Cell(formula)

    def clear(self):
        for cell in self.cells.values():
            cell.state = "new"

    def get(self, name):
        cell = self.cells[name]
        if cell.state == "new":
            cell.state = "busy"
            parser = Parser(self, cell.formula)
            cell.value = parser.sum()
            cell.state = "bad" if parser.bad else "done"
        elif cell.state == "busy":
            cell.state = "bad"
        return cell

class Parser:
    def __init__(self, sheet, text):
        self.sheet = sheet
        self.text = text
        self.pos = 0
        self.bad = False

    def peek(self):
        return self.text[self.pos] if self.pos < len(self.text) else ""

    def sum(self):
        total = self.product()
        while self.peek() in ("+", "-"):
            sign = self.peek()
            self.pos += 1
            value = self.product()
            total = total + value if sign == "+" else total - value
        return total

    def product(self):
        total = self.atom()
        while self.peek() == "*":
            self.pos += 1
            total *= self.atom()
        return total

    def atom(self):
        if self.peek() == "(":
            self.pos += 1
            value = self.sum()
            self.pos += 1
            return value
        word = self.word()
        if word[0].isdigit():
            return int(word)
        if self.peek() == "(":
            self.pos += 1
            return self.call(word)
        return self.read(word)

    def word(self):
        start = self.pos
        while self.peek().isalnum():
            self.pos += 1
        return self.text[start:self.pos]

    def read(self, name):
        cell = self.sheet.get(name)
        if cell.state == "bad":
            self.bad = True
        return cell.value

    def call(self, function):
        first = self.word()
        self.pos += 1
        last = self.word()
        self.pos += 1
        values = []
        for column in range(ord(first[0]), ord(last[0]) + 1):
            for row in range(int(first[1:]), int(last[1:]) + 1):
                values.append(self.read(f"{chr(column)}{row}"))
        if function == "SUM":
            return sum(values)
        if function == "MAX":
            return max(values)
        return min(values)

def make_formula(column, row):
    if column == 0:
        return str(row * 37 % 101)
    before = COLUMNS[column - 1]
    kind = (column + row) % 4
    if kind == 0 and row > 1:
        return f"{before}{row}+{before}{row - 1}"
    if kind == 1:
        return f"MAX(A{row}:{before}{row})-MIN(A{row}:{before}{row})+{column}"
    if kind == 2:
        return f"SUM(A1:A{row})-{before}{row}"
    return f"({before}{row}+3)*2-A{row}"

sheet = Sheet()
for column in range(26):
    for row in range(1, ROWS + 1):
        sheet.set(f"{COLUMNS[column]}{row}", make_formula(column, row))
sheet.set("X9", "Y9+1")
sheet.set("Y9", "X9*2")
checksum = 0
for round in range(30):
    sheet.set("A1", str(round * 10))
    sheet.clear()
    total = 0
    errors = 0
    for name in sheet.cells:
        cell = sheet.get(name)
        if cell.state == "bad":
            errors += 1
        else:
            total += cell.value
    checksum = (checksum * 31 + abs(total)) % 1000007
print("last total", total)
print("errors", errors)
print("checksum", checksum)
for name in ("A1", "E7", "M100", "Z200", "X9", "Z9"):
    cell = sheet.get(name)
    print(name, "CYCLE" if cell.state == "bad" else cell.value)
