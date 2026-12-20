package main

import "fmt"

const width, height = 100, 50

type Ball struct{ x, y, dx, dy float64 }

func (b *Ball) move(time float64) {
	b.x += b.dx * time
	b.y += b.dy * time
	if b.x < 0 || b.x > width {
		b.x, b.dx = min(max(b.x, 0), width), -b.dx
	}
	if b.y < 0 || b.y > height {
		b.y, b.dy = min(max(b.y, 0), height), -b.dy
	}
}

func main() {
	balls := []Ball{{10, 10, 30, 20}, {90, 40, -25, 15}}
	for range 100 {
		for i := range balls {
			balls[i].move(0.1)
		}
	}
	for _, ball := range balls {
		fmt.Printf("%.2f %.2f\n", ball.x, ball.y)
	}
}
