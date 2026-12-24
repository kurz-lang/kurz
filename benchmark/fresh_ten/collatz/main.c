#include <stdio.h>

int main(void) {
    int best = 0;
    int best_start = 0;
    for (int start = 1; start <= 500000; start++) {
        long long n = start;
        int steps = 1;
        while (n != 1) {
            if (n % 2 == 0) {
                n /= 2;
            } else {
                n = 3 * n + 1;
            }
            steps++;
        }
        if (steps > best) {
            best = steps;
            best_start = start;
        }
    }
    printf("%d has %d steps\n", best_start, best);
}
