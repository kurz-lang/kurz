from dataclasses import dataclass
from string import ascii_lowercase

TOWNS = ["Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon"]
PEOPLE_COUNT = 20000


@dataclass(frozen=True, slots=True)
class Person:
    number: int
    name: str
    town: str
    year: int
    points: int

    def __str__(self):
        return f"{self.number} {self.name} {self.town} {self.year} {self.points}"


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_person(random, number):
    name = "".join(ascii_lowercase[random.next(26)] for _ in range(4))
    town = TOWNS[random.next(len(TOWNS))]
    year = 1950 + random.next(60)
    points = random.next(1000)
    return Person(number, name, town, year, points)


def has_more_points(first, second):
    return first.points > second.points


def precedes_by_town(first, second):
    if first.town != second.town:
        return first.town < second.town
    if first.year != second.year:
        return first.year > second.year
    return first.name < second.name


def merge(left, right, comes_before):
    merged = []
    comparisons = 0
    jumps = 0
    i = j = 0
    while i < len(left) and j < len(right):
        comparisons += 1
        if comes_before(right[j], left[i]):
            merged.append(right[j])
            j += 1
            jumps += len(left) - i
        else:
            merged.append(left[i])
            i += 1
    merged += left[i:]
    merged += right[j:]
    return merged, comparisons, jumps


def merge_sort(items, comes_before):
    comparisons = 0
    jumps = 0
    width = 1
    while width < len(items):
        merged_items = []
        for start in range(0, len(items), 2 * width):
            middle = start + width
            merged, new_comparisons, new_jumps = merge(
                items[start:middle], items[middle : middle + width], comes_before
            )
            merged_items += merged
            comparisons += new_comparisons
            jumps += new_jumps
        items = merged_items
        width *= 2
    return items, comparisons, jumps


def main():
    random = Random()
    people = [make_person(random, number) for number in range(1, PEOPLE_COUNT + 1)]
    for comes_before in (has_more_points, precedes_by_town, has_more_points):
        people, comparisons, jumps = merge_sort(people, comes_before)
        print(comparisons, jumps)
        for person in people[:4] + people[-2:]:
            print(person)


if __name__ == "__main__":
    main()
