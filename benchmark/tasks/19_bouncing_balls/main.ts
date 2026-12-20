const WIDTH = 100;
const HEIGHT = 50;

type Ball = { x: number; y: number; dx: number; dy: number };

function move(ball: Ball, time: number) {
  ball.x += ball.dx * time;
  ball.y += ball.dy * time;
  if (ball.x < 0 || ball.x > WIDTH) {
    ball.x = Math.min(Math.max(ball.x, 0), WIDTH);
    ball.dx = -ball.dx;
  }
  if (ball.y < 0 || ball.y > HEIGHT) {
    ball.y = Math.min(Math.max(ball.y, 0), HEIGHT);
    ball.dy = -ball.dy;
  }
}

const balls: Ball[] = [
  { x: 10, y: 10, dx: 30, dy: 20 },
  { x: 90, y: 40, dx: -25, dy: 15 },
];
for (let i = 0; i < 100; i++) balls.forEach((ball) => move(ball, 0.1));
for (const ball of balls) console.log(`${ball.x.toFixed(2)} ${ball.y.toFixed(2)}`);
