import std/strutils

proc multiply(a, b: seq[seq[int]]): seq[seq[int]] =
  for row in a:
    var line = newSeq[int](b[0].len)
    for j in 0 .. line.high:
      for k, x in row: line[j] += x * b[k][j]
    result.add line

for row in multiply(@[@[1, 2, 3], @[4, 5, 6]], @[@[7, 8], @[9, 10], @[11, 12]]):
  echo row.join(" ")
