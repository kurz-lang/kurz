from dataclasses import dataclass

WIDTH, HEIGHT = 100, 50


@dataclass
class Ball:
    x: float
    y: float
    dx: float
    dy: float

    def move(self, time):
        self.x += self.dx * time
        self.y += self.dy * time
        if not 0 <= self.x <= WIDTH:
            self.x, self.dx = min(max(self.x, 0), WIDTH), -self.dx
        if not 0 <= self.y <= HEIGHT:
            self.y, self.dy = min(max(self.y, 0), HEIGHT), -self.dy


balls = [Ball(10, 10, 30, 20), Ball(90, 40, -25, 15)]
for _ in range(100):
    for ball in balls:
        ball.move(0.1)
for ball in balls:
    print(f"{ball.x:.2f} {ball.y:.2f}")
