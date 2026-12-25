from dataclasses import dataclass, field

FOUNDERS = 24
YEARS = 28
CALVES_PER_YEAR = 45
BREEDING_YEARS = 4


class Random:
    def __init__(self):
        self.seed = 42

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass
class Animal:
    index: int
    male: bool
    year: int
    father: Animal | None = None
    mother: Animal | None = None
    calves: int = 0
    inbreeding: float = 0.0
    descendants: set[int] = field(default_factory=set)

    @property
    def name(self):
        return f"{'M' if self.male else 'F'}{self.index + 1}"


def breed_herd(random):
    herd = [Animal(index, index % 2 == 0, 0) for index in range(FOUNDERS)]
    for year in range(1, YEARS + 1):
        parents = [animal for animal in herd if animal.year >= year - BREEDING_YEARS]
        males = [animal for animal in parents if animal.male]
        females = [animal for animal in parents if not animal.male]
        for _ in range(CALVES_PER_YEAR):
            father = males[random.next(random.next(len(males)) + 1)]
            mother = females[random.next(len(females))]
            male = random.next(2) == 0
            father.calves += 1
            mother.calves += 1
            herd.append(Animal(len(herd), male, year, father, mother))
    return herd


def set_inbreeding(herd):
    relationships = [
        [float(row == column) for column in range(FOUNDERS)] for row in range(FOUNDERS)
    ]
    for calf in herd[FOUNDERS:]:
        father_row = relationships[calf.father.index]
        mother_row = relationships[calf.mother.index]
        calf.inbreeding = father_row[calf.mother.index] / 2
        calf_row = [(f + m) / 2 for f, m in zip(father_row, mother_row)]
        for row, value in zip(relationships, calf_row):
            row.append(value)
        calf_row.append(1 + calf.inbreeding)
        relationships.append(calf_row)


def set_descendants(herd):
    for calf in reversed(herd[FOUNDERS:]):
        for parent in (calf.father, calf.mother):
            parent.descendants |= calf.descendants
            parent.descendants.add(calf.index)


def founder_shares(herd):
    blood = [
        [float(founder == index) for founder in range(FOUNDERS)]
        for index in range(FOUNDERS)
    ]
    for calf in herd[FOUNDERS:]:
        father_blood = blood[calf.father.index]
        mother_blood = blood[calf.mother.index]
        blood.append([(f + m) / 2 for f, m in zip(father_blood, mother_blood)])
    last_year = blood[-CALVES_PER_YEAR:]
    return [sum(parts) / CALVES_PER_YEAR for parts in zip(*last_year)]


def print_years(herd):
    for first in range(1, YEARS + 1, 4):
        last = first + 3
        calves = [animal for animal in herd if first <= animal.year <= last]
        males = sum(calf.male for calf in calves)
        inbreeding = [calf.inbreeding * 100 for calf in calves]
        print(
            f"years {first:2}-{last:2}{males:6}{len(calves) - males:6}"
            f"{sum(inbreeding) / len(calves):9.3f}%{max(inbreeding):9.3f}%"
        )


def male_line(animal):
    while animal:
        yield animal
        animal = animal.father


def main():
    herd = breed_herd(Random())
    set_inbreeding(herd)
    set_descendants(herd)

    print(f"animals: {len(herd)}")
    print_years(herd)
    for animal in sorted(herd, key=lambda animal: -animal.inbreeding)[:4]:
        print(
            f"{animal.name} from {animal.father.name} and {animal.mother.name}: "
            f"{animal.inbreeding * 100:.3f}%"
        )
    for animal in sorted(herd, key=lambda animal: -animal.calves)[:4]:
        print(
            f"{animal.name} born {animal.year}: {animal.calves} calves, "
            f"{len(animal.descendants)} descendants"
        )
    shares = founder_shares(herd)
    for founder in sorted(herd[:FOUNDERS], key=lambda animal: -shares[animal.index])[:5]:
        print(f"{founder.name} gave {shares[founder.index] * 100:.3f}% of the last year")
    print("fathers:", *(animal.name for animal in male_line(herd[-CALVES_PER_YEAR])))


if __name__ == "__main__":
    main()
