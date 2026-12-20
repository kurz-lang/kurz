import std/[algorithm, sequtils, strutils, tables]

var counts: CountTable[string]
for word in readFile("text.txt").toLowerAscii.split(AllChars - Letters):
  if word != "": counts.inc word

let top = toSeq(counts.pairs).sortedByIt((-it[1], it[0]))
for (word, count) in top[0 ..< min(5, top.len)]:
  echo word, " ", count
