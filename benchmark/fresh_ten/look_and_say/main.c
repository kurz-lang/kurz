#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char *next_term(const char *term) {
    char *out = malloc(2 * strlen(term) + 1);
    size_t size = 0;
    while (*term) {
        const char *end = term;
        while (*end == *term) end++;
        out[size++] = '0' + (end - term);
        out[size++] = *term;
        term = end;
    }
    out[size] = '\0';
    return out;
}

int main(void) {
    char *term = strdup("1");
    for (int i = 0; i < 49; i++) {
        char *next = next_term(term);
        free(term);
        term = next;
    }
    int counts[4] = {0};
    for (char *p = term; *p; p++) counts[*p - '0']++;
    printf("length %zu\n", strlen(term));
    for (int digit = 1; digit <= 3; digit++) {
        printf("%d %d\n", digit, counts[digit]);
    }
    free(term);
}
