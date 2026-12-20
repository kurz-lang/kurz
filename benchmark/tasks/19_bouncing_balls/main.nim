import std/strformat

const
  width = 100.0
  height = 50.0

type Ball = object
  x, y, dx, dy: float

proc move(b: var Ball, time: float) =
  b.x += b.dx * time
  b.y += b.dy * time
  if b.x < 0 or b.x > width:
    b.x = b.x.clamp(0.0, width)
    b.dx = -b.dx
  if b.y < 0 or b.y > height:
    b.y = b.y.clamp(0.0, height)
    b.dy = -b.dy

var balls = [Ball(x: 10, y: 10, dx: 30, dy: 20), Ball(x: 90, y: 40, dx: -25, dy: 15)]
for _ in 1 .. 100:
  for ball in balls.mitems: ball.move(0.1)
for ball in balls: echo &"{ball.x:.2f} {ball.y:.2f}"
