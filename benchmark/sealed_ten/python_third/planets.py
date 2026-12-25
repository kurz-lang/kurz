import math
from dataclasses import dataclass
from itertools import combinations

STEPS = 24000
REPORT_INTERVAL = 8000
STEP_LENGTH = 0.005


@dataclass(slots=True)
class Body:
    name: str
    mass: float
    x: float
    y: float
    vx: float
    vy: float
    ax: float = 0.0
    ay: float = 0.0


@dataclass
class Orbit:
    body: Body
    sun: Body
    rounds: int = 0

    def __post_init__(self):
        self.nearest = self.farthest = self.distance()
        self.was_below = self.is_below()

    def distance(self):
        return math.hypot(self.body.x - self.sun.x, self.body.y - self.sun.y)

    def is_below(self):
        return self.body.y - self.sun.y < 0

    def update(self):
        distance = self.distance()
        self.nearest = min(self.nearest, distance)
        self.farthest = max(self.farthest, distance)
        below = self.is_below()
        if self.was_below and not below:
            self.rounds += 1
        self.was_below = below


def make_bodies():
    return [
        Body("Sun", 1000.0, 0.0, 0.0, 0.0, 0.0),
        Body("Ada", 0.5, 10.0, 0.0, 0.0, 10.5),
        Body("Bix", 1.0, 0.0, 20.0, -7.0, 0.0),
        Body("Cor", 0.2, -35.0, 0.0, 0.0, -5.0),
        Body("Dun", 2.0, 0.0, -60.0, 4.2, 0.0),
    ]


def balance_momentum(sun, planets):
    sun.vx = -sum(planet.mass * planet.vx for planet in planets) / sun.mass
    sun.vy = -sum(planet.mass * planet.vy for planet in planets) / sun.mass


def update_accelerations(bodies, pairs):
    for body in bodies:
        body.ax = body.ay = 0.0
    for a, b in pairs:
        dx = b.x - a.x
        dy = b.y - a.y
        squared = dx * dx + dy * dy
        cubed = squared * math.sqrt(squared)
        a.ax += b.mass * dx / cubed
        a.ay += b.mass * dy / cubed
        b.ax -= a.mass * dx / cubed
        b.ay -= a.mass * dy / cubed


def accelerate(bodies, duration):
    for body in bodies:
        body.vx += duration * body.ax
        body.vy += duration * body.ay


def move(bodies, duration):
    for body in bodies:
        body.x += duration * body.vx
        body.y += duration * body.vy


def energy(bodies, pairs):
    kinetic = sum(body.mass * (body.vx**2 + body.vy**2) / 2 for body in bodies)
    potential = sum(a.mass * b.mass / math.hypot(a.x - b.x, a.y - b.y) for a, b in pairs)
    return kinetic - potential


def main():
    bodies = make_bodies()
    sun, *planets = bodies
    pairs = list(combinations(bodies, 2))
    balance_momentum(sun, planets)
    orbits = [Orbit(planet, sun) for planet in planets]

    print(f"{energy(bodies, pairs):.6f}")
    update_accelerations(bodies, pairs)
    for step in range(1, STEPS + 1):
        accelerate(bodies, STEP_LENGTH / 2)
        move(bodies, STEP_LENGTH)
        update_accelerations(bodies, pairs)
        accelerate(bodies, STEP_LENGTH / 2)
        for orbit in orbits:
            orbit.update()
        if step % REPORT_INTERVAL == 0:
            print(f"{energy(bodies, pairs):.6f}")

    for orbit in orbits:
        body = orbit.body
        print(
            f"{body.name}: {orbit.rounds} rounds, "
            f"{orbit.nearest:.4f} to {orbit.farthest:.4f}, "
            f"at {body.x:.4f} {body.y:.4f}"
        )


if __name__ == "__main__":
    main()
