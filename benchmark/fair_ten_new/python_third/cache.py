from itertools import islice

CAPACITY = 500
REQUEST_COUNT = 400_000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Entry:
    def __init__(self, key=None, value=None):
        self.key = key
        self.value = value
        self.before = self
        self.after = self


class Cache:
    def __init__(self, capacity):
        self.capacity = capacity
        self.entries = {}
        self.ends = Entry()
        self.thrown_out = 0

    def __iter__(self):
        entry = self.ends.after
        while entry is not self.ends:
            yield entry.key, entry.value
            entry = entry.after

    def get(self, key):
        entry = self.entries.get(key)
        if entry is None:
            return None
        self._move_to_front(entry)
        return entry.value

    def set(self, key, value):
        entry = self.entries.get(key)
        if entry is not None:
            entry.value = value
            self._move_to_front(entry)
            return
        if len(self.entries) == self.capacity:
            self.remove_oldest()
            self.thrown_out += 1
        entry = Entry(key, value)
        self.entries[key] = entry
        self._link_at_front(entry)

    def remove_oldest(self):
        oldest = self.ends.before
        if oldest is not self.ends:
            self._unlink(oldest)
            del self.entries[oldest.key]

    def _move_to_front(self, entry):
        self._unlink(entry)
        self._link_at_front(entry)

    def _link_at_front(self, entry):
        entry.before = self.ends
        entry.after = self.ends.after
        entry.after.before = entry
        self.ends.after = entry

    def _unlink(self, entry):
        entry.before.after = entry.after
        entry.after.before = entry.before


def main():
    random = Random()
    cache = Cache(CAPACITY)
    hits = 0
    for request in range(1, REQUEST_COUNT + 1):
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
    print(REQUEST_COUNT - hits)
    print(cache.thrown_out)
    print(sum(value for _, value in cache))
    print(" ".join(f"{key}={value}" for key, value in islice(cache, 5)))


if __name__ == "__main__":
    main()
