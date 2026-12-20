import std/strutils

proc primes(limit: int): seq[int] =
  var composite = newSeq[bool](limit + 1)
  for n in 2 .. limit:
    if composite[n]: continue
    result.add n
    for multiple in countup(n * n, limit, n): composite[multiple] = true

echo primes(50).join(" ")
