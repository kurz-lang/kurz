import std/[math, sequtils, strformat]

const
    Size = 200
    Steps = 500

type Plate = seq[seq[float]]

proc step(plate: Plate, next: var Plate) =
    for r in 1 ..< Size - 1:
        for c in 1 ..< Size - 1:
            next[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4

proc makePlate(): Plate =
    result = newSeqWith(Size, newSeq[float](Size))
    result[0] = repeat(100.0, Size)

var plate = makePlate()
var next = makePlate()
for _ in 1 .. Steps:
    step(plate, next)
    swap plate, next
echo &"total {plate.mapIt(it.sum).sum:.3f}"
for r in [1, 10, 50, 100]:
    echo &"row {r}: {plate[r][Size div 2]:.4f}"
