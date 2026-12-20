import std/[algorithm, sequtils, strscans, tables]

var levels, hours: CountTable[string]
for line in lines("app.log"):
  let (ok, _, hour, _, _, level, _) = line.scanTuple("$+ $+:$i:$i $w $+")
  if ok:
    levels.inc level
    if level == "ERROR": hours.inc hour

for (level, count) in toSeq(levels.pairs).sorted:
  echo level, " ", count
for (hour, count) in toSeq(hours.pairs).sorted:
  echo hour, ":00 ", count
