from collections import defaultdict
from dataclasses import dataclass


@dataclass
class Product:
    name: str
    price: int
    stock: int = 500
    sold: int = 0
    revenue: int = 0


@dataclass
class Customer:
    name: str
    city: str
    spent: int = 0


# The next number in a fixed series that looks random
def next_number(seed):
    return seed * 16807 % 2147483647


# Orders of 100.00 or more get 10% off. Prices are in cents.
def order_total(price, amount):
    total = price * amount
    if total >= 10000:
        total = total * 90 // 100
    return total


def money(cents):
    return f"{cents / 100:.2f}"


def make_customers(count):
    cities = ["Lahore", "Oslo", "Lima", "Cairo"]
    customers = []
    for i in range(count):
        customers.append(Customer(f"Customer {i}", cities[i % len(cities)]))
    return customers


def main():
    products = [
        Product("Lamp", 2599),
        Product("Chair", 4950),
        Product("Desk", 12900),
        Product("Mug", 799),
        Product("Clock", 1825),
    ]
    customers = make_customers(1000)
    city_totals = defaultdict(int)
    refused = 0
    seed = 42

    for _ in range(5000000):
        seed = next_number(seed)
        customer = customers[seed % len(customers)]
        seed = next_number(seed)
        product = products[seed % len(products)]
        seed = next_number(seed)
        amount = seed % 5 + 1

        if product.stock < amount:
            refused += 1
            product.stock += 500
        else:
            total = order_total(product.price, amount)
            product.stock -= amount
            product.sold += amount
            product.revenue += total
            customer.spent += total
            city_totals[customer.city] += total

    print("Products")
    for product in sorted(products, key=lambda x: -x.revenue):
        print(f"{product.name}: {product.sold} sold, {money(product.revenue)}")

    print("Cities")
    for city, total in sorted(city_totals.items()):
        print(f"{city}: {money(total)}")

    print("Best customers")
    for customer in sorted(customers, key=lambda x: -x.spent)[:3]:
        print(f"{customer.name} from {customer.city}: {money(customer.spent)}")

    print(f"Refused orders: {refused}")


main()
