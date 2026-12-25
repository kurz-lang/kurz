from collections import Counter

GROUP_DIGITS = 4
BASE = 10**GROUP_DIGITS
FACTORIAL_OF = 3000
FIBONACCI_DIGITS = 1000


def multiply_by_small(groups, factor):
    product = []
    carry = 0
    for group in groups:
        carry, low = divmod(group * factor + carry, BASE)
        product.append(low)
    while carry:
        carry, low = divmod(carry, BASE)
        product.append(low)
    return product


def add(larger, smaller):
    total = []
    carry = 0
    for i, group in enumerate(larger):
        other = smaller[i] if i < len(smaller) else 0
        carry, low = divmod(group + other + carry, BASE)
        total.append(low)
    if carry:
        total.append(carry)
    return total


def to_text(groups):
    lower = (f"{group:0{GROUP_DIGITS}}" for group in reversed(groups[:-1]))
    return str(groups[-1]) + "".join(lower)


def count_digits(groups):
    return (len(groups) - 1) * GROUP_DIGITS + len(str(groups[-1]))


def factorial(n):
    result = [1]
    for factor in range(2, n + 1):
        result = multiply_by_small(result, factor)
    return result


def first_fibonacci_with_digits(digits):
    previous, current = [1], [1]
    place = 2
    while count_digits(current) < digits:
        previous, current = current, add(current, previous)
        place += 1
    return place, current


def main():
    text = to_text(factorial(FACTORIAL_OF))
    print(len(text))
    print(sum(int(digit) for digit in text))
    print(len(text) - len(text.rstrip("0")))
    print(text[:30])
    counts = Counter(text)
    for digit in "0123456789":
        print(f"{digit}: {counts[digit]}")

    place, fibonacci = first_fibonacci_with_digits(FIBONACCI_DIGITS)
    text = to_text(fibonacci)
    print(place)
    print(text[:20], text[-20:])


if __name__ == "__main__":
    main()
