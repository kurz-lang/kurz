from dataclasses import dataclass
from itertools import combinations
from math import hypot, inf, sqrt

STEPS = 24000
STEP_LENGTH = 0.005
ENERGY_INTERVAL = 8000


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
    smallest: float = inf
    greatest: float = 0.0
    rounds: int = 0
    last_y: float = 0.0

    def observe(self):
        x = self.body.x - self.sun.x
        y = self.body.y - self.sun.y
        distance = hypot(x, y)
        self.smallest = min(self.smallest, distance)
        self.greatest = max(self.greatest, distance)
        if self.last_y < 0 <= y:
            self.rounds += 1
        self.last_y = y


def make_bodies():
    sun = Body("Sun", 1000.0, 0.0, 0.0, 0.0, 0.0)
    planets = [
        Body("Ada", 0.5, 10.0, 0.0, 0.0, 10.5),
        Body("Bix", 1.0, 0.0, 20.0, -7.0, 0.0),
        Body("Cor", 0.2, -35.0, 0.0, 0.0, -5.0),
        Body("Dun", 2.0, 0.0, -60.0, 4.2, 0.0),
    ]
    sun.vx = -sum(planet.mass * planet.vx for planet in planets) / sun.mass
    sun.vy = -sum(planet.mass * planet.vy for planet in planets) / sun.mass
    return sun, planets


def update_accelerations(bodies, pairs):
    for body in bodies:
        body.ax = 0.0
        body.ay = 0.0
    for a, b in pairs:
        dx = b.x - a.x
        dy = b.y - a.y
        squared = dx * dx + dy * dy
        cubed = squared * sqrt(squared)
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
    potential = sum(a.mass * b.mass / hypot(b.x - a.x, b.y - a.y) for a, b in pairs)
    return kinetic - potential


def main():
    sun, planets = make_bodies()
    bodies = [sun, *planets]
    pairs = list(combinations(bodies, 2))
    orbits = [Orbit(planet, sun) for planet in planets]
    for orbit in orbits:
        orbit.observe()

    print(f"{energy(bodies, pairs):.6f}")
    update_accelerations(bodies, pairs)
    for step in range(1, STEPS + 1):
        accelerate(bodies, STEP_LENGTH / 2)
        move(bodies, STEP_LENGTH)
        update_accelerations(bodies, pairs)
        accelerate(bodies, STEP_LENGTH / 2)
        for orbit in orbits:
            orbit.observe()
        if step % ENERGY_INTERVAL == 0:
            print(f"{energy(bodies, pairs):.6f}")

    for orbit in orbits:
        body = orbit.body
        print(
            f"{body.name}: {orbit.rounds} rounds, "
            f"{orbit.smallest:.4f} to {orbit.greatest:.4f}, "
            f"at {body.x:.4f} {body.y:.4f}"
        )


if __name__ == "__main__":
    main()
