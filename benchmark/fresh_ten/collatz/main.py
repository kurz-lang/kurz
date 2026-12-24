def main():
    best = 0
    best_start = 0
    for start in range(1, 500001):
        n = start
        steps = 1
        while n != 1:
            if n % 2 == 0:
                n //= 2
            else:
                n = 3 * n + 1
            steps += 1
        if steps > best:
            best = steps
            best_start = start
    print(f"{best_start} has {best} steps")

main()
