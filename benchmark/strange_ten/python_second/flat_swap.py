from collections import Counter
from typing import NamedTuple

TENANTS = 700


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
    seen = set()
    for start in targets:
        path = []
        tenant = start
        while tenant not in seen:
            seen.add(tenant)
            path.append(tenant)
            tenant = targets[tenant]
        if tenant in path:
            ring = path[path.index(tenant):]
            lowest = ring.index(min(ring))
            rings.append(ring[lowest:] + ring[:lowest])
    return rings


def swap_flats(preferences):
    remaining = set(range(TENANTS))
    positions = [0] * TENANTS
    counts = []
    rings = []
    while remaining:
        counts.append(len(remaining))
        targets = {}
        for tenant in remaining:
            while preferences[tenant][positions[tenant]] not in remaining:
                positions[tenant] += 1
            targets[tenant] = preferences[tenant][positions[tenant]]
        round_rings = find_rings(targets)
        for ring in round_rings:
            remaining.difference_update(ring)
        rings += round_rings
    return counts, rings


def main():
    random = Random()
    flats = [make_flat(random) for _ in range(TENANTS)]
    wishes = [make_wish(random) for _ in range(TENANTS)]
    preferences = []
    for wish in wishes:
        misfits = [misfit(flat, wish) for flat in flats]
        preferences.append(sorted(range(TENANTS), key=misfits.__getitem__))

    counts, rings = swap_flats(preferences)
    new_flats = {}
    for ring in rings:
        new_flats.update(zip(ring, ring[1:] + ring[:1]))
    old_places = [preferences[tenant].index(tenant) + 1 for tenant in range(TENANTS)]
    new_places = [preferences[tenant].index(new_flats[tenant]) + 1 for tenant in range(TENANTS)]
    lengths = Counter(map(len, rings))
    longest = min(rings, key=lambda ring: (-len(ring), ring[0]))
    old_average = sum(old_places) / TENANTS
    new_average = sum(new_places) / TENANTS

    print(f"rounds: {len(counts)}")
    print("still there before rounds 1 to 8:", *counts[:8])
    print(f"rings: {len(rings)} tenants who stay: {lengths[1]}")
    print(f"longest ring ({len(longest)}):", *longest)
    print(f"first wish: {new_places.count(1)}")
    print(f"one of the first ten: {sum(place <= 10 for place in new_places)}")
    print(f"average place on the list: {old_average:.3f} -> {new_average:.3f}")
    winners = sorted(range(TENANTS), key=lambda tenant: new_places[tenant] - old_places[tenant])
    for tenant in winners[:5]:
        print(
            f"tenant {tenant}: place {old_places[tenant]} -> {new_places[tenant]}, "
            f"flat {new_flats[tenant]}"
        )
    print("ring lengths:", *(f"{length}:{count}" for length, count in sorted(lengths.items())))


if __name__ == "__main__":
    main()
