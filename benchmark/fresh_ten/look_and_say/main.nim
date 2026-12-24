import std/strutils

proc nextTerm(term: string): string =
    var i = 0
    while i < term.len:
        var j = i
        while j < term.len and term[j] == term[i]:
            inc j
        result.add $(j - i)
        result.add term[i]
        i = j

var term = "1"
for _ in 1 .. 49:
    term = nextTerm(term)
echo "length ", term.len
for digit in "123":
    echo digit, " ", term.count(digit)
