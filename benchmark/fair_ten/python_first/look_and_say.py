from itertools import groupby

ROUNDS = 49


def describe(text):
    return "".join(f"{len(list(run))}{digit}" for digit, run in groupby(text))


def main():
    text = "1"
    for _ in range(ROUNDS):
        text = describe(text)
    print("length", len(text))
    for digit in "123":
        print(digit, text.count(digit))


if __name__ == "__main__":
    main()
