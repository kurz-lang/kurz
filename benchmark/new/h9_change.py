def change(amount, coins):
    best = [0] + [None] * amount
    for total in range(1, amount + 1):
        options = [best[total - coin] for coin in coins if coin <= total and best[total - coin] is not None]
        if options:
            best[total] = min(options) + 1
    return best[amount]


print(change(63, [1, 5, 10, 21, 25]))
print(change(7, [2, 4]) or "impossible")
