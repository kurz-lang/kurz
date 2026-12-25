from collections import Counter
from dataclasses import dataclass

SHOPS = ["Berlin", "Cairo", "Lima", "Oslo", "Tokyo"]
PRODUCTS = ["apple", "bread", "cheese", "dates", "eggs", "flour"]
MONTHS = range(1, 13)
SALE_COUNT = 60_000


class RandomGenerator:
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


def make_sales():
    random = RandomGenerator()
    return [
        Sale(
            number=number,
            shop=SHOPS[random.next(len(SHOPS))],
            product=PRODUCTS[random.next(len(PRODUCTS))],
            month=1 + random.next(12),
            pieces=1 + random.next(9),
            price=100 + random.next(900),
        )
        for number in range(1, SALE_COUNT + 1)
    ]


def format_money(cents):
    return f"{cents // 100}.{cents % 100:02}"


def print_table_row(label, cells):
    print(f"{label:<8}" + "".join(f"{cell:>8}" for cell in cells))


def main():
    sales = make_sales()
    by_product = Counter()
    by_month = Counter()
    for sale in sales:
        by_product[sale.shop, sale.product] += sale.value
        by_month[sale.shop, sale.month] += sale.value

    print_table_row("shop", PRODUCTS)
    for shop in SHOPS:
        print_table_row(shop, [by_product[shop, product] // 100 for product in PRODUCTS])
    totals = [sum(by_product[shop, product] for shop in SHOPS) for product in PRODUCTS]
    print_table_row("total", [total // 100 for total in totals])

    for shop in SHOPS:
        best_month = max(MONTHS, key=lambda month: by_month[shop, month])
        print(f"{shop}: month {best_month}, {format_money(by_month[shop, best_month])}")

    for sale in sorted(sales, key=lambda sale: (-sale.value, sale.number))[:5]:
        print(
            f"#{sale.number} {sale.shop} {sale.product} "
            f"{sale.pieces} x {format_money(sale.price)} = {format_money(sale.value)}"
        )

    average = sum(totals) / len(sales)
    print(f"{average / 100:.2f}")
    print(sum(sale.value > 2 * average for sale in sales))


if __name__ == "__main__":
    main()
