from dataclasses import dataclass, field

FLOORS = 24
CAPACITY = 6


@dataclass
class Person:
    time: int
    start: int
    target: int


@dataclass
class Lift:
    floor: int
    direction: int = 0
    riders: list = field(default_factory=list)
    moved: int = 0


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


class Building:
    def __init__(self, lifts):
        self.waiting = [[] for _ in range(FLOORS)]
        self.lifts = [Lift(i * 5) for i in range(lifts)]
        self.waits = []
        self.trips = []

    # People get out, then others get in while there is room
    def stop(self, lift, time):
        for person in lift.riders:
            if person.target == lift.floor:
                self.trips.append(time - person.time)
        lift.riders = [person for person in lift.riders if person.target != lift.floor]
        queue = self.waiting[lift.floor]
        while queue and len(lift.riders) < CAPACITY:
            person = queue.pop(0)
            self.waits.append(time - person.time)
            lift.riders.append(person)

    # The floors where this lift has something to do
    def goals(self, lift):
        goals = [person.target for person in lift.riders]
        if len(lift.riders) < CAPACITY:
            goals += [floor for floor, queue in enumerate(self.waiting) if queue]
        return goals

    # It goes on in its direction while there is a goal, and otherwise to the nearest one
    def choose(self, lift):
        goals = self.goals(lift)
        if not goals:
            return 0
        if lift.direction and any((goal - lift.floor) * lift.direction > 0 for goal in goals):
            return lift.direction
        nearest = min(goals, key=lambda goal: (abs(goal - lift.floor), goal))
        return (nearest > lift.floor) - (nearest < lift.floor)

    def run(self, people):
        time = 0
        arrived = 0
        while len(self.trips) < len(people):
            while arrived < len(people) and people[arrived].time <= time:
                self.waiting[people[arrived].start].append(people[arrived])
                arrived += 1
            for lift in self.lifts:
                self.stop(lift, time)
                lift.direction = self.choose(lift)
                lift.floor += lift.direction
                lift.moved += abs(lift.direction)
            time += 1
        return time


def make_people(random, count):
    people = []
    time = 0
    for i in range(count):
        time += random.below(5)
        start = 0 if random.below(3) == 0 else random.below(FLOORS)
        target = (start + 1 + random.below(FLOORS - 1)) % FLOORS
        people.append(Person(time, start, target))
    return people


people = make_people(Random(5), 4000)
print(f"{len(people)} people, the last one comes at {people[-1].time}")
for count in range(2, 6):
    building = Building(count)
    end = building.run(people)
    waits = sorted(building.waits)
    print(f"{count} lifts: done at {end}")
    print(f"  wait: average {sum(waits) // len(waits)}, half below {waits[len(waits) // 2]}, longest {waits[-1]}")
    print(f"  trip: average {sum(building.trips) // len(building.trips)}, longest {max(building.trips)}")
    print(f"  floors moved: {' '.join(str(lift.moved) for lift in building.lifts)}")
