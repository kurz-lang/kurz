import std/[strformat, strutils, tables]

const Rows = 200

type
    State = enum New, Busy, Bad, Done
    Cell = ref object
        formula: string
        state: State
        value: int
    Sheet = ref object
        cells: OrderedTable[string, Cell]
    Parser = object
        sheet: Sheet
        text: string
        pos: int
        bad: bool

proc sum(p: var Parser): int

proc set(sheet: Sheet, name, formula: string) =
    sheet.cells[name] = Cell(formula: formula)

proc clear(sheet: Sheet) =
    for cell in sheet.cells.values:
        cell.state = New

proc get(sheet: Sheet, name: string): Cell =
    let cell = sheet.cells[name]
    if cell.state == New:
        cell.state = Busy
        var parser = Parser(sheet: sheet, text: cell.formula)
        cell.value = parser.sum()
        cell.state = if parser.bad: Bad else: Done
    elif cell.state == Busy:
        cell.state = Bad
    return cell

proc peek(p: Parser): char =
    if p.pos < p.text.len: p.text[p.pos] else: '\0'

proc word(p: var Parser): string =
    while p.peek.isAlphaNumeric:
        result.add p.peek
        inc p.pos

proc read(p: var Parser, name: string): int =
    let cell = p.sheet.get(name)
    if cell.state == Bad:
        p.bad = true
    return cell.value

proc call(p: var Parser, function: string): int =
    let first = p.word()
    inc p.pos
    let last = p.word()
    inc p.pos
    var values: seq[int]
    for column in first[0] .. last[0]:
        for row in parseInt(first[1 .. ^1]) .. parseInt(last[1 .. ^1]):
            values.add p.read(column & $row)
    case function
    of "SUM":
        for value in values:
            result += value
    of "MAX": return max(values)
    else: return min(values)

proc atom(p: var Parser): int =
    if p.peek == '(':
        inc p.pos
        result = p.sum()
        inc p.pos
        return
    let word = p.word()
    if word[0].isDigit:
        return parseInt(word)
    if p.peek == '(':
        inc p.pos
        return p.call(word)
    return p.read(word)

proc product(p: var Parser): int =
    result = p.atom()
    while p.peek == '*':
        inc p.pos
        result *= p.atom()

proc sum(p: var Parser): int =
    result = p.product()
    while p.peek in {'+', '-'}:
        let sign = p.peek
        inc p.pos
        let value = p.product()
        if sign == '+':
            result += value
        else:
            result -= value

proc columnName(column: int): char =
    chr(65 + column)

proc makeFormula(column, row: int): string =
    if column == 0:
        return $(row * 37 mod 101)
    let before = columnName(column - 1)
    let kind = (column + row) mod 4
    if kind == 0 and row > 1:
        return &"{before}{row}+{before}{row - 1}"
    case kind
    of 1: return &"MAX(A{row}:{before}{row})-MIN(A{row}:{before}{row})+{column}"
    of 2: return &"SUM(A1:A{row})-{before}{row}"
    else: return &"({before}{row}+3)*2-A{row}"

let sheet = Sheet()
for column in 0 .. 25:
    for row in 1 .. Rows:
        sheet.set(columnName(column) & $row, makeFormula(column, row))
sheet.set("X9", "Y9+1")
sheet.set("Y9", "X9*2")
var checksum, total, errors = 0
for round in 0 ..< 30:
    sheet.set("A1", $(round * 10))
    sheet.clear()
    total = 0
    errors = 0
    for name in sheet.cells.keys:
        let cell = sheet.get(name)
        if cell.state == Bad:
            inc errors
        else:
            total += cell.value
    checksum = (checksum * 31 + abs(total)) mod 1000007
echo "last total ", total
echo "errors ", errors
echo "checksum ", checksum
for name in ["A1", "E7", "M100", "Z200", "X9", "Z9"]:
    let cell = sheet.get(name)
    echo name, " ", if cell.state == Bad: "CYCLE" else: $cell.value
