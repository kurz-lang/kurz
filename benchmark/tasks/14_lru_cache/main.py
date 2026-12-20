from collections import OrderedDict


class Cache:
    def __init__(self, size):
        self.size = size
        self.items = OrderedDict()

    def get(self, key):
        if key not in self.items:
            return None
        self.items.move_to_end(key)
        return self.items[key]

    def put(self, key, value):
        self.items[key] = value
        self.items.move_to_end(key)
        if len(self.items) > self.size:
            self.items.popitem(last=False)


cache = Cache(2)
cache.put("a", 1)
cache.put("b", 2)
print(cache.get("a") or "none")
cache.put("c", 3)
print(cache.get("b") or "none")
print(cache.get("c") or "none")
