import heapq
from collections import deque
from dataclasses import dataclass
from enum import Enum, auto

AIRLINE_NAMES = ["Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"]
RUNWAY_COUNT = 2
GATE_COUNT = 22
FLIGHT_COUNT = 60_000
STORM_INTERVAL = 1000
STORM_LENGTH = 50


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class EventKind(Enum):
    ARRIVAL = auto()
    LANDED = auto()
    READY = auto()
    TAKEN_OFF = auto()
    STORM_OVER = auto()


@dataclass
class Airline:
    name: str
    landed: int = 0
    diverted: int = 0
    departed: int = 0
    delay: int = 0

    @property
    def average_delay(self):
        return self.delay * 100 // max(self.landed, 1)


@dataclass
class Flight:
    number: int
    airline: Airline
    arrival: int
    deadline: int
    is_heavy: bool
    ready: int = 0

    @property
    def runway_time(self):
        return 3 if self.is_heavy else 2

    @property
    def gate_time(self):
        return 65 if self.is_heavy else 40


class Airport:
    def __init__(self):
        self.airlines = [Airline(name) for name in AIRLINE_NAMES]
        self.events = []
        self.event_count = 0
        self.now = 0
        self.free_runways = RUNWAY_COUNT
        self.free_gates = GATE_COUNT
        self.landing_queue = []
        self.departure_queue = deque()
        self.longest_queue = 0

    def schedule(self, time, kind, flight=None):
        heapq.heappush(self.events, (time, self.event_count, kind, flight))
        self.event_count += 1

    def schedule_flights(self, random):
        time = 0
        for number in range(FLIGHT_COUNT):
            time += random.next(6)
            airline = self.airlines[random.next(len(self.airlines))]
            deadline = time + 20 + random.next(40)
            is_heavy = random.next(5) == 0
            flight = Flight(number, airline, time, deadline, is_heavy)
            self.schedule(time, EventKind.ARRIVAL, flight)
        for n in range(time // STORM_INTERVAL + 2):
            self.schedule(n * STORM_INTERVAL + STORM_LENGTH, EventKind.STORM_OVER)

    def run(self):
        while self.events:
            self.now, _, kind, flight = heapq.heappop(self.events)
            self.handle(kind, flight)
            self.divert_flights()
            self.longest_queue = max(self.longest_queue, len(self.landing_queue))
            if self.now % STORM_INTERVAL >= STORM_LENGTH:
                self.use_runways()

    def handle(self, kind, flight):
        match kind:
            case EventKind.ARRIVAL:
                heapq.heappush(self.landing_queue, (flight.deadline, flight.number, flight))
            case EventKind.LANDED:
                self.free_runways += 1
                self.schedule(self.now + flight.gate_time, EventKind.READY, flight)
            case EventKind.READY:
                flight.ready = self.now
                self.departure_queue.append(flight)
            case EventKind.TAKEN_OFF:
                self.free_runways += 1
                flight.airline.departed += 1

    def divert_flights(self):
        while self.landing_queue and self.landing_queue[0][0] < self.now:
            _, _, flight = heapq.heappop(self.landing_queue)
            flight.airline.diverted += 1

    def use_runways(self):
        while self.free_runways:
            if self.landing_queue and self.free_gates:
                self.land()
            elif self.departure_queue:
                self.take_off()
            else:
                break

    def land(self):
        _, _, flight = heapq.heappop(self.landing_queue)
        self.free_gates -= 1
        self.free_runways -= 1
        flight.airline.landed += 1
        flight.airline.delay += self.now - flight.arrival
        self.schedule(self.now + flight.runway_time, EventKind.LANDED, flight)

    def take_off(self):
        flight = self.departure_queue.popleft()
        self.free_gates += 1
        self.free_runways -= 1
        flight.airline.delay += self.now - flight.ready
        self.schedule(self.now + flight.runway_time, EventKind.TAKEN_OFF, flight)

    def print_report(self):
        print(f"{'airline':<10}{'landed':>8}{'diverted':>10}{'departed':>10}{'delay':>8}")
        for airline in sorted(self.airlines, key=lambda a: (a.average_delay, a.name)):
            print(
                f"{airline.name:<10}{airline.landed:>8}{airline.diverted:>10}"
                f"{airline.departed:>10}{airline.average_delay / 100:>8.2f}"
            )
        print("longest queue", self.longest_queue)
        print("end", self.now)


def main():
    airport = Airport()
    airport.schedule_flights(Random())
    airport.run()
    airport.print_report()


if __name__ == "__main__":
    main()
