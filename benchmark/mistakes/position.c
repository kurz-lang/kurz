#include <stdio.h>
#include <stdlib.h>
int main(void) { int *items = malloc(12); for (int i = 0; i < 3; i++) items[i] = i + 1; for (int i = 0; i < 4; i++) printf("%d\n", items[i]); }
