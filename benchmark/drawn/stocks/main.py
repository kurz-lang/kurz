from dataclasses import dataclass

NAMES = ["AMBR", "BOLT", "CRUX", "DUNE", "ECHO", "FLUX"]
DAYS = 60000


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


@dataclass
class Trade:
    bought: int
    sold: int
    profit: int


def make_prices(random):
    price = 5000 + random.below(5000)
    prices = []
    for _ in range(DAYS):
        price = max(100, price + random.below(201) - 100)
        prices.append(price)
    return prices


# The average of the last days, for each day; 0 while there are too few
def averages(prices, days):
    result = []
    total = 0
    for i, price in enumerate(prices):
        total += price
        if i >= days:
            total -= prices[i - days]
        result.append(total // days if i >= days - 1 else 0)
    return result


# Buys when the short average goes above the long one, and sells when it falls below
def trade(prices, short, long):
    trades = []
    bought = -1
    for i in range(1, len(prices)):
        if not long[i - 1]:
            continue
        if bought < 0 and short[i - 1] <= long[i - 1] and short[i] > long[i]:
            bought = i
        elif bought >= 0 and short[i] < long[i]:
            trades.append(Trade(bought, i, prices[i] - prices[bought]))
            bought = -1
    return trades


# The largest fall from a high, in thousandths
def largest_fall(prices):
    high, fall = 0, 0
    for price in prices:
        high = max(high, price)
        fall = max(fall, (high - price) * 1000 // high)
    return fall


def money(cents):
    return f"{'-' if cents < 0 else ''}{abs(cents) // 100}.{abs(cents) % 100:02}"


def sparkline(prices, width):
    step = len(prices) // width
    points = [max(prices[i * step : (i + 1) * step]) for i in range(width)]
    low, high = min(points), max(points)
    return "".join("_.-=*#"[(point - low) * 5 // max(1, high - low)] for point in points)


random = Random(17)
stocks = {name: make_prices(random) for name in NAMES}
print(f"{'stock':<7}{'first':>9}{'last':>9}{'low':>9}{'high':>9}{'fall':>8}{'trades':>8}{'won':>6}{'profit':>11}")
results = []
for name, prices in stocks.items():
    trades = trade(prices, averages(prices, 20), averages(prices, 50))
    won = sum(trade.profit > 0 for trade in trades)
    profit = sum(trade.profit for trade in trades)
    fall = largest_fall(prices)
    results.append((profit, name, trades))
    print(f"{name:<7}{money(prices[0]):>9}{money(prices[-1]):>9}{money(min(prices)):>9}{money(max(prices)):>9}", end="")
    print(f"{f'{fall // 10}.{fall % 10}%':>8}{len(trades):>8}{won * 100 // len(trades):>5}%{money(profit):>11}")
for name, prices in stocks.items():
    print(f"{name} {sparkline(prices, 60)}")
profit, name, trades = max(results)
best = max(trades, key=lambda trade: trade.profit)
print(f"best: {name}, with {money(best.profit)} from day {best.bought} to {best.sold}")
index = [sum(prices[i] for prices in stocks.values()) // len(stocks) for i in range(DAYS)]
print(f"index: {money(index[0])} to {money(index[-1])}, largest fall {largest_fall(index) // 10}%")
