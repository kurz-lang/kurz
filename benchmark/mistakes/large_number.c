#include <stdio.h>
int main(void) { long long x = 9223372036854775807LL; for (int i = 1; i < 2; i++) x += i; printf("%lld\n", x); }
