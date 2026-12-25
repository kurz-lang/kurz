from itertools import compress, pairwise

LIMIT = 3_000_000


def primes_below(limit):
    is_prime = bytearray([1]) * limit
    is_prime[0:2] = b"\x00\x00"
    for number in range(2, int(limit**0.5) + 1):
        if is_prime[number]:
            multiples = range(number * number, limit, number)
            is_prime[number * number :: number] = bytes(len(multiples))
    return list(compress(range(limit), is_prime))


def main():
    primes = primes_below(LIMIT)
    gaps = [after - before for before, after in pairwise(primes)]
    largest_gap = max(gaps)

    print(len(primes))
    print(primes[-1])
    print(gaps.count(2))
    print(largest_gap, primes[gaps.index(largest_gap)])


if __name__ == "__main__":
    main()
