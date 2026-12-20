SIZE = 300
def make(k): return [[float((i * j + k) % 10) for j in range(SIZE)] for i in range(SIZE)]
def main():
    a = make(1); b = make(2)
    total = 0.0
    for i in range(SIZE):
        for j in range(SIZE):
            s = 0.0
            for k in range(SIZE): s += a[i][k] * b[k][j]
            total += s
    print(f"{total:.1f}")
main()
