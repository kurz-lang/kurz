from dataclasses import dataclass

FOUNDERS = 24
LAST_YEAR = 28
CALVES_PER_YEAR = 45


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass
class Animal:
    index: int
    year: int
    is_male: bool
    father: "Animal | None" = None
    mother: "Animal | None" = None

    def __str__(self):
        return f"{'M' if self.is_male else 'F'}{self.index + 1}"


def breed_herd(random):
    herd = [Animal(index, 0, index % 2 == 0) for index in range(FOUNDERS)]
    for year in range(1, LAST_YEAR + 1):
        parents = [animal for animal in herd if animal.year >= year - 4]
        males = [animal for animal in parents if animal.is_male]
        females = [animal for animal in parents if not animal.is_male]
        for _ in range(CALVES_PER_YEAR):
            father = males[random.next(random.next(len(males)) + 1)]
            mother = females[random.next(len(females))]
            is_male = random.next(2) == 0
            herd.append(Animal(len(herd), year, is_male, father, mother))
    return herd


def compute_inbreeding(herd):
    relationship = [[float(i == j) for j in range(FOUNDERS)] for i in range(FOUNDERS)]
    for calf in herd[FOUNDERS:]:
        father_row = relationship[calf.father.index]
        mother_row = relationship[calf.mother.index]
        row = [(f + m) / 2 for f, m in zip(father_row, mother_row)]
        for other_row, value in zip(relationship, row):
            other_row.append(value)
        row.append(1 + father_row[calf.mother.index] / 2)
        relationship.append(row)
    return [relationship[i][i] - 1 for i in range(len(herd))]


def find_offspring(herd):
    calves = [[] for _ in herd]
    descendants = [set() for _ in herd]
    for animal in reversed(herd[FOUNDERS:]):
        for parent in (animal.father, animal.mother):
            calves[parent.index].append(animal)
            descendants[parent.index] |= descendants[animal.index] | {animal.index}
    return calves, descendants


def founder_shares(herd):
    shares = [[float(i == j) for j in range(FOUNDERS)] for i in range(FOUNDERS)]
    for calf in herd[FOUNDERS:]:
        parents = zip(shares[calf.father.index], shares[calf.mother.index])
        shares.append([(f + m) / 2 for f, m in parents])
    return shares


def print_years(herd, inbreeding):
    for first in range(1, LAST_YEAR + 1, 4):
        last = first + 3
        born = [animal for animal in herd if first <= animal.year <= last]
        males = sum(animal.is_male for animal in born)
        values = [inbreeding[animal.index] * 100 for animal in born]
        average = sum(values) / len(values)
        print(
            f"years {first:2}-{last:2}{males:6}{len(born) - males:6}"
            f"{average:9.3f}%{max(values):9.3f}%"
        )


def main():
    herd = breed_herd(Random())
    inbreeding = compute_inbreeding(herd)
    calves, descendants = find_offspring(herd)
    shares = founder_shares(herd)
    last_calves = [animal for animal in herd if animal.year == LAST_YEAR]

    print(f"animals: {len(herd)}")
    print_years(herd, inbreeding)

    for animal in sorted(herd, key=lambda animal: -inbreeding[animal.index])[:4]:
        percent = inbreeding[animal.index] * 100
        print(f"{animal} from {animal.father} and {animal.mother}: {percent:.3f}%")

    for animal in sorted(herd, key=lambda animal: -len(calves[animal.index]))[:4]:
        print(
            f"{animal} born {animal.year}: {len(calves[animal.index])} calves, "
            f"{len(descendants[animal.index])} descendants"
        )

    gifts = [
        sum(shares[calf.index][founder] for calf in last_calves) / len(last_calves)
        for founder in range(FOUNDERS)
    ]
    for founder in sorted(range(FOUNDERS), key=lambda founder: -gifts[founder])[:5]:
        print(f"{herd[founder]} gave {gifts[founder] * 100:.3f}% of the last year")

    line = []
    animal = last_calves[0]
    while animal is not None:
        line.append(animal)
        animal = animal.father
    print("fathers:", *line)


if __name__ == "__main__":
    main()
