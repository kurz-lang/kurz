import std/[heapqueue, sequtils]

const
    Size = 700
    Cells = Size * Size

proc makeCosts(): seq[int] =
    var seed = 42
    for _ in 1 .. Cells:
        seed = (seed * 3877 + 29573) mod 139968
        result.add 1 + seed mod 9

iterator neighbours(cell: int): int =
    let row = cell div Size
    let col = cell mod Size
    if row > 0: yield cell - Size
    if row < Size - 1: yield cell + Size
    if col > 0: yield cell - 1
    if col < Size - 1: yield cell + 1

proc findRoad(costs: seq[int]): (seq[int], seq[int], int) =
    var distance = repeat(-1, Cells)
    var previous = repeat(-1, Cells)
    distance[0] = costs[0]
    var heap = [(costs[0], 0)].toHeapQueue
    var settled = 0
    while heap.len > 0:
        let (dist, cell) = heap.pop()
        if dist > distance[cell]:
            continue
        inc settled
        if cell == Cells - 1:
            break
        for other in neighbours(cell):
            let next = dist + costs[other]
            if distance[other] == -1 or next < distance[other]:
                distance[other] = next
                previous[other] = cell
                heap.push (next, other)
    return (distance, previous, settled)

let (distance, previous, settled) = findRoad(makeCosts())
var length, turns, lastMove = 0
var cell = Cells - 1
while cell != -1:
    inc length
    if previous[cell] != -1:
        let move = cell - previous[cell]
        if lastMove != 0 and move != lastMove:
            inc turns
        lastMove = move
    cell = previous[cell]
echo "cost ", distance[Cells - 1]
echo "cells ", length
echo "turns ", turns
echo "settled ", settled
