from itertools import islice

CAPACITY = 500
REQUESTS = 400_000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Entry:
    __slots__ = ("key", "value", "previous", "next")

    def __init__(self, key=None, value=None):
        self.key = key
        self.value = value
        self.previous = self
        self.next = self


class Cache:
    def __init__(self, capacity):
        self.capacity = capacity
        self.evictions = 0
        self._entries = {}
        self._ends = Entry()

    def __iter__(self):
        entry = self._ends.next
        while entry is not self._ends:
            yield entry.key, entry.value
            entry = entry.next

    def get(self, key):
        entry = self._entries.get(key)
        if entry is None:
            return None
        self._unlink(entry)
        self._link_first(entry)
        return entry.value

    def set(self, key, value):
        entry = self._entries.get(key)
        if entry is not None:
            entry.value = value
            self._unlink(entry)
        else:
            if len(self._entries) >= self.capacity:
                self.remove_oldest()
                self.evictions += 1
            entry = Entry(key, value)
            self._entries[key] = entry
        self._link_first(entry)

    def remove_oldest(self):
        oldest = self._ends.previous
        if oldest is not self._ends:
            self._unlink(oldest)
            del self._entries[oldest.key]

    def _unlink(self, entry):
        entry.previous.next = entry.next
        entry.next.previous = entry.previous

    def _link_first(self, entry):
        entry.previous = self._ends
        entry.next = self._ends.next
        entry.next.previous = entry
        self._ends.next = entry


def main():
    random = Random()
    cache = Cache(CAPACITY)
    hits = 0
    for request in range(1, REQUESTS + 1):
        key = random.next(40) * random.next(40) + random.next(3)
        value = cache.get(key)
        if value is None:
            cache.set(key, 1)
        else:
            hits += 1
            cache.set(key, value + 1)
        if request % 1000 == 0:
            cache.remove_oldest()

    print(hits)
    print(REQUESTS - hits)
    print(cache.evictions)
    print(sum(value for _, value in cache))
    print(*(f"{key}={value}" for key, value in islice(cache, 5)))


if __name__ == "__main__":
    main()
