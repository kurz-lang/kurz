import std/[math, strformat]

let readings = [18.0, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17]
var heating = false
for i in 0 .. readings.high:
  let recent = readings[max(0, i - 2) .. i]
  let average = recent.sum / recent.len.float
  if average < 19: heating = true
  if average > 21: heating = false
  let state = if heating: "on" else: "off"
  echo &"{average:.2f} {state}"
