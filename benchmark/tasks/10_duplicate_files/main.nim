import std/[algorithm, os, sequtils, strutils, tables]

var groups: OrderedTable[string, seq[string]]
for path in toSeq(walkDirRec("files", relative = true)).sorted:
  groups.mgetOrPut(readFile("files" / path), @[]).add path.replace('\\', '/')
for paths in groups.values:
  if paths.len > 1: echo paths.join(" ")
