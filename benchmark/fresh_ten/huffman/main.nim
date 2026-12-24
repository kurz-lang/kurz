import std/[algorithm, heapqueue, sequtils, tables]

type Node = ref object
    count, order: int
    letter: char
    left, right: Node

proc `<`(a, b: Node): bool =
    (a.count, a.order) < (b.count, b.order)

proc makeText(length: int): string =
    var seed = 42
    for _ in 1 .. length:
        seed = (seed * 3877 + 29573) mod 139968
        let a = seed mod 26
        seed = (seed * 3877 + 29573) mod 139968
        let b = seed mod 26
        result.add chr(97 + min(a, b))

proc buildTree(counts: CountTable[char], letters: seq[char]): Node =
    var heap: HeapQueue[Node]
    for i, letter in letters:
        heap.push Node(count: counts[letter], order: i, letter: letter)
    var order = heap.len
    while heap.len > 1:
        let left = heap.pop()
        let right = heap.pop()
        heap.push Node(count: left.count + right.count, order: order, left: left, right: right)
        inc order
    return heap[0]

proc fillCodes(node: Node, code: string, codes: var Table[char, string]) =
    if node.left == nil:
        codes[node.letter] = code
    else:
        fillCodes(node.left, code & "0", codes)
        fillCodes(node.right, code & "1", codes)

proc decode(bits: string, root: Node): string =
    var node = root
    for bit in bits:
        node = if bit == '0': node.left else: node.right
        if node.left == nil:
            result.add node.letter
            node = root

let text = makeText(1000000)
let counts = toCountTable(text)
let letters = toSeq(counts.keys).sorted
let root = buildTree(counts, letters)
var codes: Table[char, string]
fillCodes(root, "", codes)
var bits = ""
for letter in text:
    bits.add codes[letter]
for letter in letters:
    echo letter, " ", counts[letter], " ", codes[letter]
echo "bits ", bits.len
echo "same ", if decode(bits, root) == text: "yes" else: "no"
