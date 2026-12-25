from collections import deque
from dataclasses import dataclass, field

FLOORS = 20
CAPACITY = 4
OPEN_SECONDS = 3
ARRIVAL_SECONDS = 40000
REPORT_INTERVAL = 10000


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


@dataclass
class Person:
    goal: int
    arrived: int


@dataclass
class Statistics:
    people: int = 0
    total_travel: int = 0
    longest_wait: int = 0
    longest_travel: int = 0
    most_waiting: int = 0


type Queues = list[deque[Person]]


@dataclass
class Lift:
    floor: int
    passengers: list[Person] = field(default_factory=list)
    direction: int = 0
    open_until: int = -1
    carried: int = 0
    moved: int = 0
    opened: int = 0
    rested: int = 0

    @property
    def is_full(self) -> bool:
        return len(self.passengers) >= CAPACITY

    def act(self, second: int, queues: Queues, statistics: Statistics) -> None:
        if second <= self.open_until:
            return
        if self.should_open(queues):
            self.open_doors(second, queues[self.floor], statistics)
            return
        targets = self.find_targets(queues)
        if targets:
            self.move(targets)
        else:
            self.direction = 0
            self.rested += 1

    def should_open(self, queues: Queues) -> bool:
        if any(person.goal == self.floor for person in self.passengers):
            return True
        return bool(queues[self.floor]) and not self.is_full

    def open_doors(
        self, second: int, queue: deque[Person], statistics: Statistics
    ) -> None:
        self.opened += 1
        self.open_until = second + OPEN_SECONDS

        staying = []
        for person in self.passengers:
            if person.goal == self.floor:
                travel = second - person.arrived
                statistics.total_travel += travel
                statistics.longest_travel = max(statistics.longest_travel, travel)
                self.carried += 1
            else:
                staying.append(person)
        self.passengers = staying

        while queue and not self.is_full:
            person = queue.popleft()
            wait = second - person.arrived
            statistics.longest_wait = max(statistics.longest_wait, wait)
            self.passengers.append(person)

    def find_targets(self, queues: Queues) -> set[int]:
        targets = {person.goal for person in self.passengers}
        if not self.is_full:
            targets.update(floor for floor, queue in enumerate(queues) if queue)
        return targets

    def move(self, targets: set[int]) -> None:
        if self.direction == 0:
            nearest = min(targets, key=lambda floor: (abs(floor - self.floor), floor))
            self.direction = 1 if nearest > self.floor else -1
        elif not any((floor - self.floor) * self.direction > 0 for floor in targets):
            self.direction = -self.direction
        self.floor += self.direction
        self.moved += 1


def add_arrival(second: int, random: Random, queues: Queues) -> bool:
    if random.next(5) != 0:
        return False
    floor = random.next(FLOORS)
    goal = random.next(FLOORS - 1)
    if goal >= floor:
        goal += 1
    queues[floor].append(Person(goal, second))
    return True


def simulate(lifts: list[Lift], statistics: Statistics) -> int:
    random = Random()
    queues: Queues = [deque() for _ in range(FLOORS)]
    second = 0
    while True:
        if second < ARRIVAL_SECONDS:
            statistics.people += add_arrival(second, random, queues)
        for lift in lifts:
            lift.act(second, queues, statistics)
        second += 1

        waiting = sum(map(len, queues))
        statistics.most_waiting = max(statistics.most_waiting, waiting)
        if second % REPORT_INTERVAL == 0:
            places = ", ".join(
                f"{lift.floor} ({len(lift.passengers)})" for lift in lifts
            )
            print(f"{second}: {places}, waiting {waiting}")
        if (
            second >= ARRIVAL_SECONDS
            and waiting == 0
            and not any(lift.passengers for lift in lifts)
        ):
            return second


def main() -> None:
    lifts = [Lift(0), Lift(0), Lift(10)]
    statistics = Statistics()
    seconds = simulate(lifts, statistics)

    print(statistics.people, seconds)
    print(f"{statistics.total_travel / statistics.people:.2f}")
    print(statistics.longest_wait, statistics.longest_travel, statistics.most_waiting)
    for number, lift in enumerate(lifts, start=1):
        print(
            f"lift {number}: carried {lift.carried}, moved {lift.moved}, "
            f"opened {lift.opened}, rested {lift.rested}"
        )


if __name__ == "__main__":
    main()
