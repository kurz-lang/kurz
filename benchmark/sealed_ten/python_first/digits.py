from collections import Counter

GROUP_SIZE = 4
BASE = 10**GROUP_SIZE


def multiply(groups: list[int], factor: int) -> list[int]:
    product = []
    carry = 0
    for group in groups:
        carry, low = divmod(group * factor + carry, BASE)
        product.append(low)
    while carry:
        carry, low = divmod(carry, BASE)
        product.append(low)
    return product


def add(shorter: list[int], longer: list[int]) -> list[int]:
    total = []
    carry = 0
    for place, group in enumerate(longer):
        if place < len(shorter):
            group += shorter[place]
        carry, low = divmod(group + carry, BASE)
        total.append(low)
    if carry:
        total.append(carry)
    return total


def to_text(groups: list[int]) -> str:
    *rest, highest = groups
    return str(highest) + "".join(f"{group:0{GROUP_SIZE}}" for group in reversed(rest))


def factorial(limit: int) -> list[int]:
    result = [1]
    for factor in range(2, limit + 1):
        result = multiply(result, factor)
    return result


def first_fibonacci_with_digits(digit_count: int) -> tuple[int, str]:
    previous, current = [1], [1]
    place = 2
    while (
        len(current) * GROUP_SIZE < digit_count or len(to_text(current)) < digit_count
    ):
        previous, current = current, add(previous, current)
        place += 1
    return place, to_text(current)


def main() -> None:
    text = to_text(factorial(3000))
    counts = Counter(text)
    print(len(text))
    print(sum(int(digit) * count for digit, count in counts.items()))
    print(len(text) - len(text.rstrip("0")))
    print(text[:30])
    for digit in "0123456789":
        print(f"{digit}: {counts[digit]}")

    place, fibonacci = first_fibonacci_with_digits(1000)
    print(place)
    print(fibonacci[:20], fibonacci[-20:])


if __name__ == "__main__":
    main()
