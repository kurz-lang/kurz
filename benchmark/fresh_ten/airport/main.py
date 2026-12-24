import heapq
from collections import deque

FLIGHTS = 60000
RUNWAYS = 2
GATES = 22
AIRLINES = ["Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"]

class Random:
    def __init__(self):
        self.seed = 42

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968

class Flight:
    def __init__(self, airline, arrival, fuel, heavy):
        self.airline = airline
        self.arrival = arrival
        self.deadline = arrival + fuel
        self.heavy = heavy
        self.landing = True
        self.ready = 0

class Airline:
    def __init__(self, name):
        self.name = name
        self.landed = 0
        self.diverted = 0
        self.departed = 0
        self.delay = 0

    def average_delay(self):
        return self.delay * 100 // max(1, self.landed)

class Airport:
    def __init__(self):
        self.events = []
        self.order = 0
        self.landing = []
        self.leaving = deque()
        self.runways = RUNWAYS
        self.gates = GATES
        self.airlines = [Airline(name) for name in AIRLINES]
        self.longest_queue = 0
        self.time = 0

    def schedule(self, time, kind, flight=None):
        heapq.heappush(self.events, (time, self.order, kind, flight))
        self.order += 1

    def use_runway(self, flight, landing):
        self.runways -= 1
        flight.landing = landing
        self.schedule(self.time + (3 if flight.heavy else 2), "runway free", flight)

    def runway_free(self, flight):
        self.runways += 1
        if flight.landing:
            self.schedule(self.time + (65 if flight.heavy else 40), "ready", flight)
        else:
            self.airlines[flight.airline].departed += 1

    def divert(self):
        waiting = []
        for flight in self.landing:
            if flight.deadline < self.time:
                self.airlines[flight.airline].diverted += 1
            else:
                waiting.append(flight)
        self.landing = waiting

    def land_next(self):
        flight = min(self.landing, key=lambda f: f.deadline)
        self.landing.remove(flight)
        self.gates -= 1
        airline = self.airlines[flight.airline]
        airline.landed += 1
        airline.delay += self.time - flight.arrival
        self.use_runway(flight, True)

    def leave_next(self):
        flight = self.leaving.popleft()
        self.gates += 1
        self.airlines[flight.airline].delay += self.time - flight.ready
        self.use_runway(flight, False)

    def assign(self):
        self.divert()
        self.longest_queue = max(self.longest_queue, len(self.landing))
        if self.time % 1000 < 50:
            return
        while self.runways > 0:
            if self.landing and self.gates > 0:
                self.land_next()
            elif self.leaving:
                self.leave_next()
            else:
                break

    def run(self):
        while self.events:
            self.time, _, kind, flight = heapq.heappop(self.events)
            if kind == "arrive":
                self.landing.append(flight)
            elif kind == "runway free":
                self.runway_free(flight)
            elif kind == "ready":
                flight.ready = self.time
                self.leaving.append(flight)
            self.assign()

random = Random()
airport = Airport()
time = 0
for _ in range(FLIGHTS):
    time += random.next(6)
    airline = random.next(6)
    fuel = 20 + random.next(40)
    airport.schedule(time, "arrive", Flight(airline, time, fuel, random.next(5) == 0))
for storm in range(time // 1000 + 2):
    airport.schedule(storm * 1000 + 50, "storm over")
airport.run()
print(f"{'airline':<10}{'landed':>8}{'diverted':>10}{'departed':>10}{'delay':>8}")
for a in sorted(airport.airlines, key=lambda a: (a.average_delay(), a.name)):
    print(f"{a.name:<10}{a.landed:>8}{a.diverted:>10}{a.departed:>10}{a.average_delay() / 100:>8.2f}")
print("longest queue", airport.longest_queue)
print("end", airport.time)
