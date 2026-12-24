# Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
BASE = 10000


def trim(parts):
    while len(parts) > 1 and parts[-1] == 0:
        parts.pop()
    return parts


def add(a, b):
    if len(a) < len(b):
        a, b = b, a
    result, carry = [], 0
    for i, part in enumerate(a):
        carry += part + (b[i] if i < len(b) else 0)
        result.append(carry % BASE)
        carry //= BASE
    if carry:
        result.append(carry)
    return result


# a - b, where a is not smaller than b
def subtract(a, b):
    result, borrow = [], 0
    for i, part in enumerate(a):
        part -= borrow + (b[i] if i < len(b) else 0)
        borrow = 1 if part < 0 else 0
        result.append(part + BASE * borrow)
    return trim(result)


def multiply(a, b):
    result = [0] * (len(a) + len(b))
    for i, x in enumerate(a):
        carry = 0
        for j, y in enumerate(b):
            carry += result[i + j] + x * y
            result[i + j] = carry % BASE
            carry //= BASE
        result[i + len(b)] = carry
    return trim(result)


def divide(a, small):
    result, rest = [0] * len(a), 0
    for i in range(len(a) - 1, -1, -1):
        rest = rest * BASE + a[i]
        result[i] = rest // small
        rest %= small
    return trim(result)


def is_zero(a):
    return len(a) == 1 and a[0] == 0


def power(a, times):
    result = [1]
    while times:
        if times % 2:
            result = multiply(result, a)
        a = multiply(a, a)
        times //= 2
    return result


def text(a):
    return str(a[-1]) + "".join(f"{part:04}" for part in reversed(a[:-1]))


def factorial(n):
    result = [1]
    for i in range(2, n + 1):
        result = multiply(result, [i])
    return result


def fibonacci(n):
    a, b = [0], [1]
    for _ in range(n):
        a, b = b, add(a, b)
    return a


# The arctangent of 1/x, times one
def arctangent(x, one):
    term = divide(one, x)
    total, n, is_minus = term, 1, False
    while not is_zero(term):
        term = divide(term, x * x)
        n += 2
        is_minus = not is_minus
        part = divide(term, n)
        total = subtract(total, part) if is_minus else add(total, part)
    return total


def pi(digits):
    one = power([10], digits + 8)
    a, b = multiply(arctangent(5, one), [16]), multiply(arctangent(239, one), [4])
    return text(subtract(a, b))[: digits + 1]


def show(name, number):
    print(f"{name}: {len(number)} digits, sum {sum(map(int, number))}, {number[:20]}...{number[-20:]}")


show("900!", text(factorial(900)))
show("fibonacci 6000", text(fibonacci(6000)))
show("7^3000", text(power([7], 3000)))
show("pi", pi(1000))
digits = pi(300)
for i in range(1, 301, 50):
    print(" ".join(digits[i + k : i + k + 10] for k in range(0, 50, 10)))
left = multiply(factorial(60), power([3], 100))
right = add(subtract(left, fibonacci(300)), fibonacci(300))
print("same" if left == right else "different", text(divide(left, 9999)))
