SIZE = 200
ROUNDS = 500


def next_plate(plate):
    inner_rows = [
        [
            row[0],
            *(
                (up + down + left + right) / 4
                for up, down, left, right in zip(above[1:-1], below[1:-1], row, row[2:])
            ),
            row[-1],
        ]
        for above, row, below in zip(plate, plate[1:], plate[2:])
    ]
    return [plate[0], *inner_rows, plate[-1]]


def main():
    plate = [[100.0] * SIZE] + [[0.0] * SIZE for _ in range(SIZE - 1)]
    for _ in range(ROUNDS):
        plate = next_plate(plate)
    print(f"total {sum(sum(row) for row in plate):.3f}")
    for row in (1, 10, 50, 100):
        print(f"row {row}: {plate[row][100]:.4f}")


if __name__ == "__main__":
    main()
