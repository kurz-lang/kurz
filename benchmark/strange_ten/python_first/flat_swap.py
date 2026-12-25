from collections import Counter
from typing import NamedTuple

TENANTS = 700


class Random:
    def __init__(self):
        self.seed = 42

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


def mismatch(flat, wish):
    return (
        3 * abs(flat.size - wish.size)
        + 10 * abs(flat.floor - wish.floor)
        + flat.rent // 4
        + (60 if flat.district != wish.district else 0)
    )


def rank_flats(flats, wish):
    return sorted(range(len(flats)), key=lambda number: mismatch(flats[number], wish))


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
    remaining = set(range(len(preferences)))
    choices = [iter(preference) for preference in preferences]
    targets = {tenant: next(choices[tenant]) for tenant in sorted(remaining)}
    rounds = []
    while remaining:
        for tenant in targets:
            while targets[tenant] not in remaining:
                targets[tenant] = next(choices[tenant])
        rings = find_rings(targets)
        rounds.append((len(remaining), rings))
        for ring in rings:
            for tenant in ring:
                remaining.remove(tenant)
                del targets[tenant]
    return rounds


def main():
    random = Random()
    flats = [make_flat(random) for _ in range(TENANTS)]
    wishes = [make_wish(random) for _ in range(TENANTS)]
    preferences = [rank_flats(flats, wish) for wish in wishes]

    rounds = swap_flats(preferences)
    rings = [ring for _, round_rings in rounds for ring in round_rings]
    new_flats = {
        tenant: flat for ring in rings for tenant, flat in zip(ring, ring[1:] + ring[:1])
    }
    old_places = [preferences[tenant].index(tenant) + 1 for tenant in range(TENANTS)]
    new_places = [
        preferences[tenant].index(new_flats[tenant]) + 1 for tenant in range(TENANTS)
    ]

    print(f"rounds: {len(rounds)}")
    print("still there before rounds 1 to 8:", *(there for there, _ in rounds[:8]))
    lengths = Counter(map(len, rings))
    print(f"rings: {len(rings)} tenants who stay: {lengths[1]}")
    longest = min(rings, key=lambda ring: (-len(ring), ring[0]))
    print(f"longest ring ({len(longest)}):", *longest)
    print(f"first wish: {new_places.count(1)}")
    print(f"one of the first ten: {sum(place <= 10 for place in new_places)}")
    old_average = sum(old_places) / TENANTS
    new_average = sum(new_places) / TENANTS
    print(f"average place on the list: {old_average:.3f} -> {new_average:.3f}")
    winners = sorted(
        range(TENANTS), key=lambda tenant: new_places[tenant] - old_places[tenant]
    )
    for tenant in winners[:5]:
        print(
            f"tenant {tenant}: place {old_places[tenant]} -> {new_places[tenant]}, "
            f"flat {new_flats[tenant]}"
        )
    print("ring lengths:", *(f"{length}:{lengths[length]}" for length in sorted(lengths)))


if __name__ == "__main__":
    main()
