from itertools import pairwise
from math import isqrt

LIMIT = 3_000_000


def primes_below(limit):
    is_prime = bytearray([1]) * limit
    is_prime[0:2] = b"\0\0"
    for number in range(2, isqrt(limit - 1) + 1):
        if is_prime[number]:
            multiples = range(number * number, limit, number)
            is_prime[multiples.start :: number] = bytes(len(multiples))
    return [number for number, prime in enumerate(is_prime) if prime]


def main():
    primes = primes_below(LIMIT)
    twin_count = 0
    largest_gap = 0
    gap_start = None
    for current, following in pairwise(primes):
        gap = following - current
        if gap == 2:
            twin_count += 1
        if gap > largest_gap:
            largest_gap = gap
            gap_start = current

    print(len(primes))
    print(primes[-1])
    print(twin_count)
    print(largest_gap, gap_start)


if __name__ == "__main__":
    main()
