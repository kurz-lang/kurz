from collections.abc import Callable
from string import ascii_lowercase
from typing import NamedTuple

TOWNS = ["Quito", "Bergen", "Delhi", "Accra", "Kyoto", "Boston", "Lyon"]
PEOPLE_COUNT = 20000


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Person(NamedTuple):
    number: int
    name: str
    town: str
    year: int
    points: int


type ComesBefore = Callable[[Person, Person], bool]


class MergeSorter:
    def __init__(self, comes_before: ComesBefore) -> None:
        self.comes_before = comes_before
        self.comparisons = 0
        self.jumps = 0

    def sort(self, people: list[Person]) -> list[Person]:
        width = 1
        while width < len(people):
            merged: list[Person] = []
            for start in range(0, len(people), 2 * width):
                middle = start + width
                merged += self.merge(
                    people[start:middle], people[middle : middle + width]
                )
            people = merged
            width *= 2
        return people

    def merge(self, left: list[Person], right: list[Person]) -> list[Person]:
        merged = []
        i = j = 0
        while i < len(left) and j < len(right):
            self.comparisons += 1
            if self.comes_before(right[j], left[i]):
                self.jumps += len(left) - i
                merged.append(right[j])
                j += 1
            else:
                merged.append(left[i])
                i += 1
        return merged + left[i:] + right[j:]


def make_person(number: int, random: Random) -> Person:
    return Person(
        number=number,
        name="".join(ascii_lowercase[random.next(26)] for _ in range(4)),
        town=TOWNS[random.next(len(TOWNS))],
        year=1950 + random.next(60),
        points=random.next(1000),
    )


def has_more_points(first: Person, second: Person) -> bool:
    return first.points > second.points


def is_earlier_by_town(first: Person, second: Person) -> bool:
    return (first.town, -first.year, first.name) < (
        second.town,
        -second.year,
        second.name,
    )


def main() -> None:
    random = Random()
    people = [make_person(number, random) for number in range(1, PEOPLE_COUNT + 1)]
    for comes_before in (has_more_points, is_earlier_by_town, has_more_points):
        sorter = MergeSorter(comes_before)
        people = sorter.sort(people)
        print(sorter.comparisons, sorter.jumps)
        for person in people[:4] + people[-2:]:
            print(*person)


if __name__ == "__main__":
    main()
