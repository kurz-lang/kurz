from dataclasses import dataclass, field

FOUNDERS = 24
LAST_YEAR = 28
CALVES_PER_YEAR = 45
BREEDING_YEARS = 4


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass(eq=False)
class Animal:
    index: int
    year: int
    is_male: bool
    father: Animal | None = None
    mother: Animal | None = None
    calves: list[Animal] = field(default_factory=list, repr=False)
    inbreeding: float = 0.0

    def __str__(self):
        return f"{'M' if self.is_male else 'F'}{self.index + 1}"


def breed_herd():
    random = Random()
    herd = [Animal(index, 0, index % 2 == 0) for index in range(FOUNDERS)]
    for year in range(1, LAST_YEAR + 1):
        parents = [animal for animal in herd if animal.year >= year - BREEDING_YEARS]
        males = [animal for animal in parents if animal.is_male]
        females = [animal for animal in parents if not animal.is_male]
        for _ in range(CALVES_PER_YEAR):
            father = males[random.next(random.next(len(males)) + 1)]
            mother = females[random.next(len(females))]
            calf = Animal(len(herd), year, random.next(2) == 0, father, mother)
            father.calves.append(calf)
            mother.calves.append(calf)
            herd.append(calf)
    return herd


def compute_inbreeding(herd):
    relationship = []
    for animal in herd:
        if animal.father is None:
            row = [0.0] * animal.index
        else:
            father_row = relationship[animal.father.index]
            mother_row = relationship[animal.mother.index]
            row = [(a + b) / 2 for a, b in zip(father_row, mother_row)]
            animal.inbreeding = father_row[animal.mother.index] / 2
        for other_row, value in zip(relationship, row):
            other_row.append(value)
        row.append(1 + animal.inbreeding)
        relationship.append(row)


def count_descendants(animal):
    found = set()
    stack = [animal]
    while stack:
        for calf in stack.pop().calves:
            if calf not in found:
                found.add(calf)
                stack.append(calf)
    return len(found)


def compute_founder_shares(herd):
    shares = []
    for animal in herd:
        if animal.father is None:
            shares.append([float(founder == animal.index) for founder in range(FOUNDERS)])
        else:
            father_shares = shares[animal.father.index]
            mother_shares = shares[animal.mother.index]
            shares.append([(a + b) / 2 for a, b in zip(father_shares, mother_shares)])
    return shares


def father_line(animal):
    while animal is not None:
        yield animal
        animal = animal.father


def main():
    herd = breed_herd()
    compute_inbreeding(herd)

    print(f"animals: {len(herd)}")
    for first in range(1, LAST_YEAR + 1, 4):
        last = first + 3
        calves = [animal for animal in herd if first <= animal.year <= last]
        males = sum(calf.is_male for calf in calves)
        average = 100 * sum(calf.inbreeding for calf in calves) / len(calves)
        highest = 100 * max(calf.inbreeding for calf in calves)
        print(
            f"years {first:2}-{last:2}{males:6}{len(calves) - males:6}"
            f"{average:9.3f}%{highest:9.3f}%"
        )

    for animal in sorted(herd, key=lambda animal: -animal.inbreeding)[:4]:
        percent = 100 * animal.inbreeding
        print(f"{animal} from {animal.father} and {animal.mother}: {percent:.3f}%")
    for animal in sorted(herd, key=lambda animal: -len(animal.calves))[:4]:
        descendants = count_descendants(animal)
        print(
            f"{animal} born {animal.year}: {len(animal.calves)} calves, "
            f"{descendants} descendants"
        )

    last_shares = compute_founder_shares(herd)[-CALVES_PER_YEAR:]
    given = [sum(column) / CALVES_PER_YEAR for column in zip(*last_shares)]
    for founder in sorted(range(FOUNDERS), key=lambda founder: -given[founder])[:5]:
        print(f"{herd[founder]} gave {100 * given[founder]:.3f}% of the last year")
    print("fathers:", *father_line(herd[-CALVES_PER_YEAR]))


if __name__ == "__main__":
    main()
