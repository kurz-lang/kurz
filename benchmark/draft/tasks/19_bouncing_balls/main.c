#include <math.h>
#include <stdio.h>

#define WIDTH 100
#define HEIGHT 50

typedef struct {
    double x, y, dx, dy;
} Ball;

static void move(Ball *ball, double time) {
    ball->x += ball->dx * time;
    ball->y += ball->dy * time;
    if (ball->x < 0 || ball->x > WIDTH) {
        ball->x = fmin(fmax(ball->x, 0), WIDTH);
        ball->dx = -ball->dx;
    }
    if (ball->y < 0 || ball->y > HEIGHT) {
        ball->y = fmin(fmax(ball->y, 0), HEIGHT);
        ball->dy = -ball->dy;
    }
}

int main(void) {
    Ball balls[] = {{10, 10, 30, 20}, {90, 40, -25, 15}};
    for (int i = 0; i < 100; i++)
        for (int j = 0; j < 2; j++) move(&balls[j], 0.1);
    for (int j = 0; j < 2; j++) printf("%.2f %.2f\n", balls[j].x, balls[j].y);
}
