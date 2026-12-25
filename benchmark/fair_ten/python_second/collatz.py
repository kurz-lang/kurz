LIMIT = 500_000


def collatz_steps(number):
    steps = 1
    while number != 1:
        number = number // 2 if number % 2 == 0 else 3 * number + 1
        steps += 1
    return steps


def main():
    best_start = 1
    best_steps = 1
    for start in range(1, LIMIT + 1):
        steps = collatz_steps(start)
        if steps > best_steps:
            best_start, best_steps = start, steps
    print(f"{best_start} has {best_steps} steps")


if __name__ == "__main__":
    main()
