import std/[algorithm, parsecsv, sequtils, strformat, strutils, tables]

var totals: Table[string, float]
var csv: CsvParser
csv.open("sales.csv")
csv.readHeaderRow()
while csv.readRow():
  totals.mgetOrPut(csv.rowEntry("region"), 0.0) +=
    csv.rowEntry("units").parseFloat * csv.rowEntry("price").parseFloat
csv.close()

for (region, total) in toSeq(totals.pairs).sortedByIt(-it[1]):
  echo &"{region} {total:.2f}"
