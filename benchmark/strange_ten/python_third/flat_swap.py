from collections import Counter
from typing import NamedTuple

COUNT = 700


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Flat(NamedTuple):
    size: int
    floor: int
    rent: int
    district: int


class Wish(NamedTuple):
    size: int
    floor: int
    district: int


def make_flat(random):
    size = 20 + random.next(100)
    floor = random.next(10)
    rent = 5 * size + random.next(300)
    return Flat(size, floor, rent, random.next(6))


def make_wish(random):
    return Wish(20 + random.next(100), random.next(10), random.next(6))


def misfit(flat, wish):
    return (
        3 * abs(flat.size - wish.size)
        + 10 * abs(flat.floor - wish.floor)
        + flat.rent // 4
        + (60 if flat.district != wish.district else 0)
    )


def find_rings(targets):
    rings = []
    visited = set()
    for start in targets:
        path = []
        tenant = start
        while tenant not in visited:
            visited.add(tenant)
            path.append(tenant)
            tenant = targets[tenant]
        if tenant in path:
            ring = path[path.index(tenant) :]
            lowest = ring.index(min(ring))
            rings.append(ring[lowest:] + ring[:lowest])
    return rings


def swap_flats(preferences):
    present = set(range(COUNT))
    first_choices = [0] * COUNT
    present_counts = []
    all_rings = []
    while present:
        present_counts.append(len(present))
        targets = {}
        for tenant in sorted(present):
            while preferences[tenant][first_choices[tenant]] not in present:
                first_choices[tenant] += 1
            targets[tenant] = preferences[tenant][first_choices[tenant]]
        rings = find_rings(targets)
        for ring in rings:
            present.difference_update(ring)
        all_rings += rings
    return all_rings, present_counts


def main():
    random = Random()
    flats = [make_flat(random) for _ in range(COUNT)]
    wishes = [make_wish(random) for _ in range(COUNT)]
    preferences = [
        sorted(range(COUNT), key=[misfit(flat, wish) for flat in flats].__getitem__)
        for wish in wishes
    ]
    rings, present_counts = swap_flats(preferences)
    new_flats = {
        tenant: flat for ring in rings for tenant, flat in zip(ring, ring[1:] + ring[:1])
    }
    tenants = range(COUNT)
    old_places = [preferences[tenant].index(tenant) + 1 for tenant in tenants]
    new_places = [preferences[tenant].index(new_flats[tenant]) + 1 for tenant in tenants]
    lengths = Counter(map(len, rings))
    longest = min(rings, key=lambda ring: (-len(ring), ring[0]))

    print(f"rounds: {len(present_counts)}")
    print("still there before rounds 1 to 8:", *present_counts[:8])
    print(f"rings: {len(rings)} tenants who stay: {lengths[1]}")
    print(f"longest ring ({len(longest)}):", *longest)
    print(f"first wish: {new_places.count(1)}")
    print(f"one of the first ten: {sum(place <= 10 for place in new_places)}")
    old_average = sum(old_places) / COUNT
    new_average = sum(new_places) / COUNT
    print(f"average place on the list: {old_average:.3f} -> {new_average:.3f}")
    winners = sorted(tenants, key=lambda tenant: new_places[tenant] - old_places[tenant])
    for tenant in winners[:5]:
        places = f"{old_places[tenant]} -> {new_places[tenant]}"
        print(f"tenant {tenant}: place {places}, flat {new_flats[tenant]}")
    print("ring lengths:", *(f"{length}:{number}" for length, number in sorted(lengths.items())))


if __name__ == "__main__":
    main()
