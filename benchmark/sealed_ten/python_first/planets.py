from dataclasses import dataclass
from itertools import combinations
from math import hypot, inf, sqrt

STEPS = 24000
STEP_LENGTH = 0.005
REPORT_INTERVAL = 8000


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


class Orbit:
    def __init__(self, body: Body, sun: Body) -> None:
        self.body = body
        self.sun = sun
        self.rounds = 0
        self.smallest = inf
        self.greatest = 0.0
        self.y = body.y - sun.y
        self.update()

    def update(self) -> None:
        y = self.body.y - self.sun.y
        distance = hypot(self.body.x - self.sun.x, y)
        self.smallest = min(self.smallest, distance)
        self.greatest = max(self.greatest, distance)
        if self.y < 0 <= y:
            self.rounds += 1
        self.y = y


def make_bodies() -> list[Body]:
    return [
        Body("Sun", 1000.0, 0.0, 0.0, 0.0, 0.0),
        Body("Ada", 0.5, 10.0, 0.0, 0.0, 10.5),
        Body("Bix", 1.0, 0.0, 20.0, -7.0, 0.0),
        Body("Cor", 0.2, -35.0, 0.0, 0.0, -5.0),
        Body("Dun", 2.0, 0.0, -60.0, 4.2, 0.0),
    ]


def balance_sun(sun: Body, planets: list[Body]) -> None:
    sun.vx = -sum(planet.mass * planet.vx for planet in planets) / sun.mass
    sun.vy = -sum(planet.mass * planet.vy for planet in planets) / sun.mass


def update_accelerations(bodies: list[Body]) -> None:
    for body in bodies:
        body.ax = body.ay = 0.0
    for first, second in combinations(bodies, 2):
        dx = second.x - first.x
        dy = second.y - first.y
        square = dx * dx + dy * dy
        cube = square * sqrt(square)
        first.ax += second.mass * dx / cube
        first.ay += second.mass * dy / cube
        second.ax -= first.mass * dx / cube
        second.ay -= first.mass * dy / cube


def update_speeds(bodies: list[Body], duration: float) -> None:
    for body in bodies:
        body.vx += duration * body.ax
        body.vy += duration * body.ay


def update_places(bodies: list[Body], duration: float) -> None:
    for body in bodies:
        body.x += duration * body.vx
        body.y += duration * body.vy


def total_energy(bodies: list[Body]) -> float:
    kinetic = sum(body.mass * (body.vx**2 + body.vy**2) / 2 for body in bodies)
    potential = sum(
        first.mass * second.mass / hypot(second.x - first.x, second.y - first.y)
        for first, second in combinations(bodies, 2)
    )
    return kinetic - potential


def main() -> None:
    bodies = make_bodies()
    sun, *planets = bodies
    balance_sun(sun, planets)
    orbits = [Orbit(planet, sun) for planet in planets]
    update_accelerations(bodies)
    print(f"{total_energy(bodies):.6f}")

    for step in range(1, STEPS + 1):
        update_speeds(bodies, STEP_LENGTH / 2)
        update_places(bodies, STEP_LENGTH)
        update_accelerations(bodies)
        update_speeds(bodies, STEP_LENGTH / 2)
        for orbit in orbits:
            orbit.update()
        if step % REPORT_INTERVAL == 0:
            print(f"{total_energy(bodies):.6f}")

    for orbit in orbits:
        body = orbit.body
        print(
            f"{body.name}: {orbit.rounds} rounds, "
            f"{orbit.smallest:.4f} to {orbit.greatest:.4f}, "
            f"at {body.x:.4f} {body.y:.4f}"
        )


if __name__ == "__main__":
    main()
