def primes(limit):
    is_prime = [True] * (limit + 1)
    for n in range(2, limit + 1):
        if is_prime[n]:
            for multiple in range(n * n, limit + 1, n):
                is_prime[multiple] = False
    return [n for n in range(2, limit + 1) if is_prime[n]]


print(*primes(50))
