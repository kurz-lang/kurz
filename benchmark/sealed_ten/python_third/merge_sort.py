from dataclasses import dataclass
from string import ascii_lowercase

TOWNS = ["Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon"]
PEOPLE_COUNT = 20000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass(slots=True)
class Person:
    number: int
    name: str
    town: str
    year: int
    points: int

    def __str__(self):
        return f"{self.number} {self.name} {self.town} {self.year} {self.points}"


def make_person(number, random):
    return Person(
        number=number,
        name="".join(ascii_lowercase[random.next(26)] for _ in range(4)),
        town=TOWNS[random.next(len(TOWNS))],
        year=1950 + random.next(60),
        points=random.next(1000),
    )


def has_more_points(a, b):
    return a.points > b.points


def comes_before_by_town(a, b):
    if a.town != b.town:
        return a.town < b.town
    if a.year != b.year:
        return a.year > b.year
    return a.name < b.name


def merge(left, right, comes_before):
    merged = []
    comparisons = 0
    jumps = 0
    left_index = right_index = 0
    while left_index < len(left) and right_index < len(right):
        comparisons += 1
        if comes_before(right[right_index], left[left_index]):
            merged.append(right[right_index])
            right_index += 1
            jumps += len(left) - left_index
        else:
            merged.append(left[left_index])
            left_index += 1
    merged.extend(left[left_index:])
    merged.extend(right[right_index:])
    return merged, comparisons, jumps


def merge_sort(items, comes_before):
    total_comparisons = 0
    total_jumps = 0
    width = 1
    while width < len(items):
        result = []
        for start in range(0, len(items), 2 * width):
            middle = start + width
            merged, comparisons, jumps = merge(
                items[start:middle], items[middle : middle + width], comes_before
            )
            result.extend(merged)
            total_comparisons += comparisons
            total_jumps += jumps
        items = result
        width *= 2
    return items, total_comparisons, total_jumps


def main():
    random = Random()
    people = [make_person(number, random) for number in range(1, PEOPLE_COUNT + 1)]
    for comes_before in (has_more_points, comes_before_by_town, has_more_points):
        people, comparisons, jumps = merge_sort(people, comes_before)
        print(comparisons, jumps)
        for person in people[:4] + people[-2:]:
            print(person)


if __name__ == "__main__":
    main()
