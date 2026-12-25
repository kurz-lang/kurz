WIDTH = 600
HEIGHT = 400
MAX_STEPS = 200


def escape_time(cx, cy):
    x = y = 0.0
    for step in range(MAX_STEPS):
        x_squared = x * x
        y_squared = y * y
        if x_squared + y_squared > 4:
            return step
        y = 2 * x * y + cy
        x = x_squared - y_squared + cx
    return MAX_STEPS


def main():
    inside = 0
    total = 0
    for row in range(HEIGHT):
        cy = row * 2 / HEIGHT - 1
        for col in range(WIDTH):
            time = escape_time(col * 3 / WIDTH - 2, cy)
            total += time
            if time == MAX_STEPS:
                inside += 1
    print(f"inside {inside}, total {total}")


if __name__ == "__main__":
    main()
