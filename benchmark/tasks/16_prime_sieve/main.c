#include <stdio.h>
#include <stdlib.h>

static int print_primes(int limit) {
    char *composite = calloc(limit + 1, 1);
    if (!composite) return 1;
    for (int n = 2; n <= limit; n++) {
        if (composite[n]) continue;
        printf(n == 2 ? "%d" : " %d", n);
        for (long long multiple = (long long)n * n; multiple <= limit; multiple += n) composite[multiple] = 1;
    }
    putchar('\n');
    free(composite);
    return 0;
}

int main(void) {
    return print_primes(50);
}
