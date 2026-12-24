#include <stdio.h>

enum { WIDTH = 600, HEIGHT = 400, LIMIT = 200 };

int escape_time(double cx, double cy) {
    double x = 0, y = 0;
    for (int i = 0; i < LIMIT; i++) {
        double x2 = x * x;
        double y2 = y * y;
        if (x2 + y2 > 4) return i;
        y = 2 * x * y + cy;
        x = x2 - y2 + cx;
    }
    return LIMIT;
}

int main(void) {
    int inside = 0;
    int total = 0;
    for (int row = 0; row < HEIGHT; row++) {
        for (int col = 0; col < WIDTH; col++) {
            int n = escape_time(col * 3.0 / WIDTH - 2, row * 2.0 / HEIGHT - 1);
            total += n;
            if (n == LIMIT) inside++;
        }
    }
    printf("inside %d, total %d\n", inside, total);
}
