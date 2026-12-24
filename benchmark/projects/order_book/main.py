# A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
from dataclasses import dataclass
from heapq import heappop, heappush

ORDERS = 60000
TRADERS = 40
BIG = 1000000


class Random:
    def __init__(self, seed):
        self.state = seed

    def below(self, limit):
        self.state = self.state * 16807 % 2147483647
        return self.state % limit


@dataclass
class Order:
    trader: int
    is_buy: bool
    price: int
    left: int


@dataclass
class Trader:
    cash: int = 0
    shares: int = 0
    trades: int = 0


@dataclass
class Candle:
    open: int
    high: int
    low: int
    close: int
    volume: int = 0


class Exchange:
    def __init__(self):
        self.orders = []
        self.buys, self.sells = [], []  # heaps of price * BIG + number, where buys use the negative price
        self.traders = [Trader() for _ in range(TRADERS)]
        self.trades = self.volume = 0
        self.last = 1000
        self.candle = Candle(1000, 1000, 1000, 1000)

    def best(self, heap):
        """The number of the best order that is still open, or -1"""
        while heap:
            number = heap[0] % BIG
            if self.orders[number].left > 0:
                return number
            heappop(heap)
        return -1

    def add(self, order):
        number = len(self.orders)
        self.orders.append(order)
        others = self.sells if order.is_buy else self.buys
        while order.left > 0:
            best = self.best(others)
            if best < 0:
                break
            other = self.orders[best]
            if (order.price < other.price) if order.is_buy else (order.price > other.price):
                break
            self.trade(order, other)
        if order.left > 0:
            if order.is_buy:
                heappush(self.buys, (BIG - order.price) * BIG + number)
            else:
                heappush(self.sells, order.price * BIG + number)

    def trade(self, order, other):
        amount, price = min(order.left, other.left), other.price
        order.left -= amount
        other.left -= amount
        buyer, seller = (order, other) if order.is_buy else (other, order)
        for trader, shares in ((buyer.trader, amount), (seller.trader, -amount)):
            account = self.traders[trader]
            account.cash -= shares * price
            account.shares += shares
            account.trades += 1
        self.trades += 1
        self.volume += amount
        self.last = price
        candle = self.candle
        candle.high = max(candle.high, price)
        candle.low = min(candle.low, price)
        candle.close = price
        candle.volume += amount


random = Random(42)
exchange = Exchange()
cancelled = 0
print("  open  high   low close  volume")
for i in range(1, ORDERS + 1):
    kind = random.below(10)
    if kind == 0 and exchange.orders:
        order = exchange.orders[random.below(len(exchange.orders))]
        if order.left > 0:
            order.left = 0
            cancelled += 1
    else:
        is_buy = random.below(2) == 0
        price = exchange.last + random.below(41) - 20
        if kind == 1:  # at any price
            price = BIG - 1 if is_buy else 1
        exchange.add(Order(random.below(TRADERS), is_buy, max(price, 1), random.below(100) + 1))
        if kind == 1:
            exchange.orders[-1].left = 0
    if i % 5000 == 0:
        c = exchange.candle
        print(f"{c.open:>6}{c.high:>6}{c.low:>6}{c.close:>6}{c.volume:>8}")
        exchange.candle = Candle(c.close, c.close, c.close, c.close)
print(f"{exchange.trades} trades, {exchange.volume} shares, {cancelled} cancelled")
buy, sell = exchange.best(exchange.buys), exchange.best(exchange.sells)
print(f"best buy {exchange.orders[buy].price}, best sell {exchange.orders[sell].price}, last {exchange.last}")
worth = [(t.cash + t.shares * exchange.last, i) for i, t in enumerate(exchange.traders)]
for value, i in sorted(worth, key=lambda x: (-x[0], x[1]))[:5]:
    print(f"trader {i:>2}: {value:>9}, {exchange.traders[i].shares:>6} shares, {exchange.traders[i].trades:>5} trades")
print("total", sum(value for value, _ in worth))
