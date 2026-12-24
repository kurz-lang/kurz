import std/[algorithm, sequtils, strutils, tables]

const Syllables = "ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze".split(" ")

type
    Node = ref object
        children: Table[char, Node]
        count: int
    Match = tuple[word: string, count: int]

var seed = 42
proc random(limit: int): int =
    seed = (seed * 3877 + 29573) mod 139968
    return seed * limit div 139968

proc makeWord(): string =
    for _ in 1 .. 2 + random(3):
        result.add Syllables[random(20)]

proc insert(root: Node, word: string) =
    var node = root
    for letter in word:
        if letter notin node.children:
            node.children[letter] = Node()
        node = node.children[letter]
    inc node.count

proc collect(node: Node, word: string, found: var seq[Match]) =
    if node.count > 0:
        found.add (word, node.count)
    for letter, child in node.children:
        collect(child, word & letter, found)

proc complete(root: Node, prefix: string): seq[Match] =
    var node = root
    for letter in prefix:
        if letter notin node.children:
            return
        node = node.children[letter]
    collect(node, prefix, result)
    result = result.sortedByIt((-it.count, it.word))

let root = Node()
for _ in 1 .. 100000:
    insert(root, makeWord())
var matches, bestTotal = 0
for i in 0 ..< 3000:
    let prefix = makeWord()[0 .. 3]
    let found = complete(root, prefix)
    let best = found[0 ..< min(3, found.len)]
    matches += found.len
    for match in best:
        bestTotal += match.count
    if i < 5:
        echo prefix, ": ", best.mapIt(it.word & " " & $it.count).join(", ")
echo "matches ", matches
echo "best ", bestTotal
