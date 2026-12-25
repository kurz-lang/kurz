from math import sqrt
from typing import NamedTuple

THICKNESS = 8
APERTURE = 12
RAY_COUNT = 600
FOCAL_DISTANCE = 100
MIDDLE_HEIGHT = 0.01
GREEN = 1.5168
COLOURS = {"red": 1.5143, "green": GREEN, "blue": 1.5224}


class Lens(NamedTuple):
    c1: float
    c2: float


def refract(y, u, v, c, r):
    b = u - c * y * v
    t = c * y * y / (b + sqrt(b * b - c * c * y * y))
    x = t * u
    y += t * v
    p = 1 - c * x
    q = -c * y
    g = u * p + v * q
    k = sqrt(1 - r * r * (1 - g * g)) - r * g
    return x, y, r * u + k * p, r * v + k * q


def trace(lens, n, height):
    x, y, u, v = refract(height, 1, 0, lens.c1, 1 / n)
    y += (THICKNESS - x) * v / u
    x, y, u, v = refract(y, u, v, lens.c2, n)
    slope = v / u
    return y - x * slope, slope


def fit_lens(c1):
    low, high = -0.03, 0.03
    for _ in range(50):
        middle = (low + high) / 2
        y, slope = trace(Lens(c1, middle), GREEN, MIDDLE_HEIGHT)
        if y + slope * FOCAL_DISTANCE > 0:
            high = middle
        else:
            low = middle
    return Lens(c1, (low + high) / 2)


def measure(lens, n):
    rays = [trace(lens, n, APERTURE * j / RAY_COUNT) for j in range(1, RAY_COUNT + 1)]
    focus = -sum(y * slope for y, slope in rays) / sum(slope * slope for _, slope in rays)
    blur = sqrt(sum((y + slope * focus) ** 2 for y, slope in rays) / RAY_COUNT)
    return focus, blur


def crossing_distance(lens, height):
    y, slope = trace(lens, GREEN, height)
    return -y / slope


def main():
    lenses = [fit_lens(i * 0.00025) for i in range(121)]
    results = [measure(lens, GREEN) for lens in lenses]

    print("    c1        c2       focus    blur")
    for lens, (focus, blur) in list(zip(lenses, results))[::10]:
        print(f"{lens.c1:8.5f}{lens.c2:10.5f}{focus:10.3f}{blur:9.5f}")

    best, _ = min(zip(lenses, results), key=lambda item: item[1][1])
    print(f"best {best.c1:.5f} {best.c2:.5f}")
    for colour, n in COLOURS.items():
        focus, blur = measure(best, n)
        print(f"{colour} {focus:.3f} {blur:.5f}")
    edge = crossing_distance(best, APERTURE)
    middle = crossing_distance(best, MIDDLE_HEIGHT)
    print(f"edge ray {edge:.3f}, middle ray {middle:.3f}")


if __name__ == "__main__":
    main()
