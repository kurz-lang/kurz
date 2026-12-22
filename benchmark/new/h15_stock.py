from dataclasses import dataclass


@dataclass
class Product:
    name: str
    stock: int
    minimum: int

    def short(self):
        return max(self.minimum - self.stock, 0)


products = [Product("tea", 4, 10), Product("cake", 12, 5), Product("milk", 0, 6), Product("jam", 7, 7)]
low = sorted((product for product in products if product.short() > 0), key=lambda product: -product.short())
for product in low:
    print(f"order {product.short()} {product.name}")
print(f"{len(low)} of {len(products)} products are low")
