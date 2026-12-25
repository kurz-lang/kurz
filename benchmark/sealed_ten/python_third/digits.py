from itertools import zip_longest

GROUP_SIZE = 4
BASE = 10**GROUP_SIZE


def multiply(groups, factor):
    result = []
    carry = 0
    for group in groups:
        carry, digits = divmod(group * factor + carry, BASE)
        result.append(digits)
    while carry:
        carry, digits = divmod(carry, BASE)
        result.append(digits)
    return result


def add(left, right):
    result = []
    carry = 0
    for a, b in zip_longest(left, right, fillvalue=0):
        carry, digits = divmod(a + b + carry, BASE)
        result.append(digits)
    if carry:
        result.append(carry)
    return result


def to_text(groups):
    highest, *others = reversed(groups)
    return str(highest) + "".join(f"{group:0{GROUP_SIZE}}" for group in others)


def digit_count(groups):
    return GROUP_SIZE * (len(groups) - 1) + len(str(groups[-1]))


def factorial(n):
    product = [1]
    for factor in range(2, n + 1):
        product = multiply(product, factor)
    return product


def first_fibonacci_with_digits(wanted):
    previous, current = [1], [1]
    place = 2
    while digit_count(current) < wanted:
        previous, current = current, add(previous, current)
        place += 1
    return place, current


def main():
    text = to_text(factorial(3000))
    print(len(text))
    print(sum(int(digit) for digit in text))
    print(len(text) - len(text.rstrip("0")))
    print(text[:30])
    for digit in "0123456789":
        print(f"{digit}: {text.count(digit)}")

    place, number = first_fibonacci_with_digits(1000)
    text = to_text(number)
    print(place)
    print(text[:20], text[-20:])


if __name__ == "__main__":
    main()
