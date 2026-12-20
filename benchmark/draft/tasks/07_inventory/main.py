class Inventory:
    def __init__(self):
        self.stock = {}

    def add(self, item, amount):
        self.stock[item] = self.stock.get(item, 0) + amount

    def remove(self, item, amount):
        if item not in self.stock:
            raise ValueError(f"unknown item: {item}")
        have = self.stock[item]
        if have < amount:
            raise ValueError(f"not enough {item}: have {have}, need {amount}")
        self.stock[item] = have - amount


shop = Inventory()
shop.add("apple", 5)
shop.add("pear", 2)
for item, amount in [("apple", 3), ("pear", 5), ("kiwi", 1)]:
    try:
        shop.remove(item, amount)
    except ValueError as error:
        print(f"error: {error}")
for item, amount in shop.stock.items():
    print(item, amount)
