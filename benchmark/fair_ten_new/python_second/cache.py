from itertools import islice

CAPACITY = 500
REQUEST_COUNT = 400_000
CLEANUP_INTERVAL = 1000


class RandomGenerator:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Entry:
    __slots__ = ("key", "value", "newer", "older")

    def __init__(self, key=None, value=None):
        self.key = key
        self.value = value
        self.newer = self
        self.older = self


class Cache:
    def __init__(self, capacity):
        self.capacity = capacity
        self.evictions = 0
        self._entries = {}
        self._sentinel = Entry()

    def get(self, key):
        entry = self._entries.get(key)
        if entry is None:
            return None
        self._touch(entry)
        return entry.value

    def set(self, key, value):
        entry = self._entries.get(key)
        if entry is not None:
            entry.value = value
            self._touch(entry)
            return
        if len(self._entries) == self.capacity:
            self.remove_oldest()
            self.evictions += 1
        entry = Entry(key, value)
        self._entries[key] = entry
        self._link_as_newest(entry)

    def remove_oldest(self):
        oldest = self._sentinel.newer
        if oldest is not self._sentinel:
            self._unlink(oldest)
            del self._entries[oldest.key]

    def items_newest_first(self):
        entry = self._sentinel.older
        while entry is not self._sentinel:
            yield entry.key, entry.value
            entry = entry.older

    def _touch(self, entry):
        self._unlink(entry)
        self._link_as_newest(entry)

    def _unlink(self, entry):
        entry.older.newer = entry.newer
        entry.newer.older = entry.older

    def _link_as_newest(self, entry):
        newest = self._sentinel.older
        entry.older = newest
        entry.newer = self._sentinel
        newest.newer = entry
        self._sentinel.older = entry


def main():
    random = RandomGenerator()
    cache = Cache(CAPACITY)
    hits = 0
    misses = 0
    for request in range(1, REQUEST_COUNT + 1):
        key = random.next(40) * random.next(40) + random.next(3)
        value = cache.get(key)
        if value is None:
            misses += 1
            cache.set(key, 1)
        else:
            hits += 1
            cache.set(key, value + 1)
        if request % CLEANUP_INTERVAL == 0:
            cache.remove_oldest()

    print(hits)
    print(misses)
    print(cache.evictions)
    print(sum(value for _, value in cache.items_newest_first()))
    print(" ".join(f"{key}={value}" for key, value in islice(cache.items_newest_first(), 5)))


if __name__ == "__main__":
    main()
