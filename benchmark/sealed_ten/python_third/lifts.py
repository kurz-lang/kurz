from collections import deque
from dataclasses import dataclass, field

FLOOR_COUNT = 20
CAPACITY = 4
DOOR_SECONDS = 3
ARRIVAL_SECONDS = 40000
REPORT_INTERVAL = 10000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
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


@dataclass
class Lift:
    floor: int
    direction: int = 0
    door_seconds: int = 0
    passengers: list[Person] = field(default_factory=list)
    carried: int = 0
    moved: int = 0
    opened: int = 0
    rested: int = 0

    def is_full(self):
        return len(self.passengers) == CAPACITY

    def act(self, now, queues, statistics):
        if self.door_seconds > 0:
            self.door_seconds -= 1
        elif self.should_open(queues):
            self.open_doors(now, queues[self.floor], statistics)
        elif targets := self.find_targets(queues):
            self.move(targets)
        else:
            self.direction = 0
            self.rested += 1

    def should_open(self, queues):
        if any(person.goal == self.floor for person in self.passengers):
            return True
        return bool(queues[self.floor]) and not self.is_full()

    def open_doors(self, now, queue, statistics):
        self.opened += 1
        self.door_seconds = DOOR_SECONDS

        staying = []
        for person in self.passengers:
            if person.goal == self.floor:
                travel = now - person.arrived
                statistics.total_travel += travel
                statistics.longest_travel = max(statistics.longest_travel, travel)
                self.carried += 1
            else:
                staying.append(person)
        self.passengers = staying

        while queue and not self.is_full():
            person = queue.popleft()
            statistics.longest_wait = max(statistics.longest_wait, now - person.arrived)
            self.passengers.append(person)

    def find_targets(self, queues):
        targets = {person.goal for person in self.passengers}
        if not self.is_full():
            targets.update(floor for floor, queue in enumerate(queues) if queue)
        return targets

    def move(self, targets):
        if self.direction == 0:
            nearest = min(targets, key=lambda floor: (abs(floor - self.floor), floor))
            self.direction = 1 if nearest > self.floor else -1
        elif not any((floor - self.floor) * self.direction > 0 for floor in targets):
            self.direction = -self.direction
        self.floor += self.direction
        self.moved += 1


def add_arrival(now, random, queues, statistics):
    if random.next(5) != 0:
        return
    floor = random.next(FLOOR_COUNT)
    goal = random.next(FLOOR_COUNT - 1)
    if goal >= floor:
        goal += 1
    queues[floor].append(Person(goal, now))
    statistics.people += 1


def simulate(lifts, statistics):
    random = Random()
    queues = [deque() for _ in range(FLOOR_COUNT)]
    now = 0
    while True:
        if now < ARRIVAL_SECONDS:
            add_arrival(now, random, queues, statistics)
        for lift in lifts:
            lift.act(now, queues, statistics)
        now += 1

        waiting = sum(map(len, queues))
        statistics.most_waiting = max(statistics.most_waiting, waiting)
        if now % REPORT_INTERVAL == 0:
            positions = ", ".join(f"{lift.floor} ({len(lift.passengers)})" for lift in lifts)
            print(f"{now}: {positions}, waiting {waiting}")
        if (
            now >= ARRIVAL_SECONDS
            and waiting == 0
            and not any(lift.passengers for lift in lifts)
        ):
            return now


def main():
    lifts = [Lift(floor=0), Lift(floor=0), Lift(floor=10)]
    statistics = Statistics()
    seconds = simulate(lifts, statistics)

    print(statistics.people, seconds)
    print(f"{statistics.total_travel / statistics.people:.2f}")
    print(statistics.longest_wait, statistics.longest_travel, statistics.most_waiting)
    for number, lift in enumerate(lifts, 1):
        print(
            f"lift {number}: carried {lift.carried}, moved {lift.moved}, "
            f"opened {lift.opened}, rested {lift.rested}"
        )


if __name__ == "__main__":
    main()
