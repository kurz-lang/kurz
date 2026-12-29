/* What a system without Kurz's runtime gives tests/bare/chip.kurz */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#pragma pack(push, 1)
struct Port { uint8_t data, ready; struct Port *next; };
#pragma pack(pop)
int32_t start(struct Port *port, int32_t count);
int64_t squares(int64_t n), both(int64_t n), called(void), too_large(int64_t x);
double halved(double x);
void put_letter(uint8_t letter) { putchar(letter); }
_Noreturn void kurz_stopped(int line) { printf("stopped on line %d\n", line); exit(3); }
int main(void) {
    struct Port port = {0, 1, 0};
    printf("%d\n", start(&port, 5));
    printf("%d %d\n", (int)squares(10), (int)both(10));
    printf("%d %g %g\n", (int)called(), halved(5), halved(2));
    printf("%d\n", (int)too_large(2));
    printf("%d\n", (int)too_large(INT64_MAX / 5));
}
