LIMIT = 500_000


def count_steps(n):
    steps = 1
    while n != 1:
        n = 3 * n + 1 if n % 2 else n // 2
        steps += 1
    return steps


def main():
    best_start = 0
    most_steps = 0
    for start in range(1, LIMIT + 1):
        steps = count_steps(start)
        if steps > most_steps:
            best_start, most_steps = start, steps
    print(f"{best_start} has {most_steps} steps")


if __name__ == "__main__":
    main()
