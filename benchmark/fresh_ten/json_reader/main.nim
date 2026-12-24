import std/[sequtils, strformat, strutils]

var seed = 42
proc random(limit: int): int =
    seed = (seed * 3877 + 29573) mod 139968
    return seed * limit div 139968

proc makeJson(count: int): string =
    var records: seq[string]
    for i in 0 ..< count:
        let name = if i mod 10 == 0: "the \\\"" & $i & "\\\"" else: "user" & $i
        let score = random(1000) - 500
        var tags: seq[string]
        for _ in 1 .. random(4):
            tags.add "\"t" & $random(50) & "\""
        let tagList = tags.join(", ")
        let active = random(2) == 1
        var boss = "null"
        if i mod 3 != 0:
            let id = random(i)
            boss = &"""{{"id": {id}, "since": {1990 + random(30)}}}"""
        records.add &"""{{"id": {i}, "name": "{name}", "score": {score}, "tags": [{tagList}], "active": {active}, "boss": {boss}}}"""
    return "[" & records.join(", ") & "]"

type
    Kind = enum Null, Bool, Number, Text, List, Object
    Value = ref object
        case kind: Kind
        of Null: discard
        of Bool: flag: bool
        of Number: number: int
        of Text: text: string
        of List: items: seq[Value]
        of Object: fields: seq[(string, Value)]
    Parser = object
        text: string
        pos: int

proc value(p: var Parser): Value

proc skipSpaces(p: var Parser) =
    while p.text[p.pos] == ' ':
        inc p.pos

proc list(p: var Parser): Value =
    result = Value(kind: List)
    inc p.pos
    p.skipSpaces()
    while p.text[p.pos] != ']':
        result.items.add p.value()
        p.skipSpaces()
        if p.text[p.pos] == ',':
            inc p.pos
    inc p.pos

proc str(p: var Parser): string =
    inc p.pos
    while p.text[p.pos] != '"':
        if p.text[p.pos] == '\\':
            inc p.pos
        result.add p.text[p.pos]
        inc p.pos
    inc p.pos

proc obj(p: var Parser): Value =
    result = Value(kind: Object)
    inc p.pos
    p.skipSpaces()
    while p.text[p.pos] != '}':
        p.skipSpaces()
        let key = p.str()
        p.skipSpaces()
        inc p.pos
        result.fields.add (key, p.value())
        p.skipSpaces()
        if p.text[p.pos] == ',':
            inc p.pos
    inc p.pos

proc number(p: var Parser): int =
    let start = p.pos
    if p.text[p.pos] == '-':
        inc p.pos
    while p.text[p.pos].isDigit:
        inc p.pos
    return parseInt(p.text[start ..< p.pos])

proc value(p: var Parser): Value =
    p.skipSpaces()
    case p.text[p.pos]
    of '[': return p.list()
    of '{': return p.obj()
    of '"': return Value(kind: Text, text: p.str())
    of 't':
        p.pos += 4
        return Value(kind: Bool, flag: true)
    of 'f':
        p.pos += 5
        return Value(kind: Bool, flag: false)
    of 'n':
        p.pos += 4
        return Value(kind: Null)
    else: return Value(kind: Number, number: p.number())

var values, total, letters, deepest = 0
proc addStats(value: Value, depth: int) =
    inc values
    deepest = max(deepest, depth)
    case value.kind
    of Number: total += value.number
    of Text: letters += value.text.len
    of List:
        for item in value.items:
            addStats(item, depth + 1)
    of Object:
        for (_, item) in value.fields:
            addStats(item, depth + 1)
    else: discard

proc quote(text: string): string =
    "\"" & text.replace("\"", "\\\"") & "\""

proc toJson(value: Value): string =
    case value.kind
    of Null: "null"
    of Bool: $value.flag
    of Number: $value.number
    of Text: quote(value.text)
    of List: "[" & value.items.map(toJson).join(", ") & "]"
    of Object: "{" & value.fields.mapIt(quote(it[0]) & ": " & toJson(it[1])).join(", ") & "}"

let text = makeJson(30000)
var parser = Parser(text: text)
let data = parser.value()
addStats(data, 1)
echo "size ", text.len
echo "values ", values
echo "depth ", deepest
echo "total ", total
echo "letters ", letters
echo toJson(data.items[10])
echo "same ", if toJson(data) == text: "yes" else: "no"
