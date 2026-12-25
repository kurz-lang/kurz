from collections import Counter
from dataclasses import dataclass

SHOPS = ["Berlin", "Cairo", "Lima", "Oslo", "Tokyo"]
PRODUCTS = ["apple", "bread", "cheese", "dates", "eggs", "flour"]
MONTHS = range(1, 13)
SALES = 60_000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass
class Sale:
    number: int
    shop: str
    product: str
    month: int
    pieces: int
    price: int

    @property
    def value(self):
        return self.pieces * self.price


def make_sales(random):
    return [
        Sale(
            number=number,
            shop=SHOPS[random.next(len(SHOPS))],
            product=PRODUCTS[random.next(len(PRODUCTS))],
            month=1 + random.next(12),
            pieces=1 + random.next(9),
            price=100 + random.next(900),
        )
        for number in range(1, SALES + 1)
    ]


def print_row(name, cells):
    print(f"{name:<8}" + "".join(f"{cell:>8}" for cell in cells))


def main():
    sales = make_sales(Random())
    by_product = Counter()
    by_month = Counter()
    for sale in sales:
        by_product[sale.shop, sale.product] += sale.value
        by_month[sale.shop, sale.month] += sale.value

    print_row("shop", PRODUCTS)
    for shop in SHOPS:
        print_row(shop, [by_product[shop, product] // 100 for product in PRODUCTS])
    print_row(
        "total",
        [sum(by_product[shop, product] for shop in SHOPS) // 100 for product in PRODUCTS],
    )

    for shop in SHOPS:
        best = max(MONTHS, key=lambda month: by_month[shop, month])
        print(f"{shop}: month {best}, {by_month[shop, best] / 100:.2f}")

    for sale in sorted(sales, key=lambda sale: -sale.value)[:5]:
        print(
            f"#{sale.number} {sale.shop} {sale.product} "
            f"{sale.pieces} x {sale.price / 100:.2f} = {sale.value / 100:.2f}"
        )

    average = sum(sale.value for sale in sales) / len(sales)
    print(f"{average / 100:.2f}")
    print(sum(sale.value > 2 * average for sale in sales))


if __name__ == "__main__":
    main()
