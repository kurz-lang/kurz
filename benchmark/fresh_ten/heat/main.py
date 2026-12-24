SIZE, STEPS = 200, 500

def step(plate, new):
    for r in range(1, SIZE - 1):
        for c in range(1, SIZE - 1):
            new[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4

def make_plate():
    plate = [[0.0] * SIZE for _ in range(SIZE)]
    plate[0] = [100.0] * SIZE
    return plate

plate = make_plate()
new = make_plate()
for _ in range(STEPS):
    step(plate, new)
    plate, new = new, plate
print(f"total {sum(sum(row) for row in plate):.3f}")
for r in (1, 10, 50, 100):
    print(f"row {r}: {plate[r][SIZE // 2]:.4f}")
