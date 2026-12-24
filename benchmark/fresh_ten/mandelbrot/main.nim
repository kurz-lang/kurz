const
    Width = 600
    Height = 400
    Limit = 200

proc escapeTime(cx, cy: float): int =
    var x, y = 0.0
    for i in 0 ..< Limit:
        let x2 = x * x
        let y2 = y * y
        if x2 + y2 > 4.0:
            return i
        y = 2.0 * x * y + cy
        x = x2 - y2 + cx
    return Limit

var inside, total = 0
for row in 0 ..< Height:
    for col in 0 ..< Width:
        let n = escapeTime(col.float * 3.0 / Width - 2.0, row.float * 2.0 / Height - 1.0)
        total += n
        if n == Limit:
            inc inside
echo "inside ", inside, ", total ", total
