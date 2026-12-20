import std/[math, sets, tables]

const size = 6

type Cells = HashSet[(int, int)]

proc step(cells: Cells): Cells =
  var counts: CountTable[(int, int)]
  for (x, y) in cells:
    for dx in -1 .. 1:
      for dy in -1 .. 1: counts.inc (floorMod(x + dx, size), floorMod(y + dy, size))
  for cell, count in counts:
    if count == 3 or (count == 4 and cell in cells): result.incl cell

var cells = [(1, 0), (2, 1), (0, 2), (1, 2), (2, 2)].toHashSet
for _ in 1 .. 4: cells = step(cells)
for y in 0 ..< size:
  var line = ""
  for x in 0 ..< size: line.add(if (x, y) in cells: '#' else: '.')
  echo line
