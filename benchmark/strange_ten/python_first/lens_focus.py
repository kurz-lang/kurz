from math import sqrt
from typing import NamedTuple

THICKNESS = 8
FOCUS_DISTANCE = 100
RAY_COUNT = 600
EDGE_HEIGHT = 12
MIDDLE_HEIGHT = 0.01
GLASS_INDEX = 1.5168
COLOURS = {"red": 1.5143, "green": 1.5168, "blue": 1.5224}


class Lens(NamedTuple):
    c1: float
    c2: float
    focus: float
    blur: float


def refract(y, u, v, c, r):
    b = u - c * y * v
    t = c * y * y / (b + sqrt(b * b - c * c * y * y))
    x_hit = t * u
    y_hit = y + t * v
    p = 1 - c * x_hit
    q = -c * y_hit
    g = u * p + v * q
    k = sqrt(1 - r * r * (1 - g * g)) - r * g
    return x_hit, y_hit, r * u + k * p, r * v + k * q


def trace(height, c1, c2, n):
    x, y, u, v = refract(height, 1, 0, c1, 1 / n)
    y += (THICKNESS - x) * v / u
    x, y, u, v = refract(y, u, v, c2, n)
    slope = v / u
    return y - x * slope, slope


def find_second_curvature(c1, n):
    low, high = -0.03, 0.03
    for _ in range(50):
        middle = (low + high) / 2
        y, slope = trace(MIDDLE_HEIGHT, c1, middle, n)
        if y + slope * FOCUS_DISTANCE > 0:
            high = middle
        else:
            low = middle
    return (low + high) / 2


def measure(c1, c2, n):
    rays = [
        trace(EDGE_HEIGHT * j / RAY_COUNT, c1, c2, n) for j in range(1, RAY_COUNT + 1)
    ]
    focus = -sum(y * s for y, s in rays) / sum(s * s for _, s in rays)
    blur = sqrt(sum((y + s * focus) ** 2 for y, s in rays) / RAY_COUNT)
    return focus, blur


def design_lens(c1):
    c2 = find_second_curvature(c1, GLASS_INDEX)
    return Lens(c1, c2, *measure(c1, c2, GLASS_INDEX))


def crossing_distance(height, lens):
    y, slope = trace(height, lens.c1, lens.c2, GLASS_INDEX)
    return -y / slope


def main():
    lenses = [design_lens(i * 0.00025) for i in range(121)]
    print("    c1        c2       focus    blur")
    for lens in lenses[::10]:
        print(f"{lens.c1:8.5f}{lens.c2:10.5f}{lens.focus:10.3f}{lens.blur:9.5f}")

    best = min(lenses, key=lambda lens: lens.blur)
    print(f"best {best.c1:.5f} {best.c2:.5f}")
    for colour, n in COLOURS.items():
        focus, blur = measure(best.c1, best.c2, n)
        print(f"{colour} {focus:.3f} {blur:.5f}")
    edge = crossing_distance(EDGE_HEIGHT, best)
    middle = crossing_distance(MIDDLE_HEIGHT, best)
    print(f"edge ray {edge:.3f}, middle ray {middle:.3f}")


if __name__ == "__main__":
    main()
