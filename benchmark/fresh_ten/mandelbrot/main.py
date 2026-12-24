WIDTH, HEIGHT, LIMIT = 600, 400, 200

def escape_time(cx, cy):
    x = y = 0.0
    for i in range(LIMIT):
        x2 = x * x
        y2 = y * y
        if x2 + y2 > 4.0:
            return i
        y = 2.0 * x * y + cy
        x = x2 - y2 + cx
    return LIMIT

inside = 0
total = 0
for row in range(HEIGHT):
    for col in range(WIDTH):
        n = escape_time(col * 3.0 / WIDTH - 2.0, row * 2.0 / HEIGHT - 1.0)
        total += n
        if n == LIMIT:
            inside += 1
print(f"inside {inside}, total {total}")
