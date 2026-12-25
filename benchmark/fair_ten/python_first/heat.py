SIZE = 200
STEPS = 500
PROBE_COLUMN = 100
PROBE_ROWS = (1, 10, 50, 100)


def step(plate):
    new_plate = [plate[0]]
    for above, row, below in zip(plate, plate[1:], plate[2:]):
        inner = [
            (up + down + left + right) / 4
            for up, down, left, right in zip(above[1:-1], below[1:-1], row, row[2:])
        ]
        new_plate.append([row[0], *inner, row[-1]])
    new_plate.append(plate[-1])
    return new_plate


def main():
    plate = [[0.0] * SIZE for _ in range(SIZE)]
    plate[0] = [100.0] * SIZE
    for _ in range(STEPS):
        plate = step(plate)
    print(f"total {sum(sum(row) for row in plate):.3f}")
    for row in PROBE_ROWS:
        print(f"row {row}: {plate[row][PROBE_COLUMN]:.4f}")


if __name__ == "__main__":
    main()
