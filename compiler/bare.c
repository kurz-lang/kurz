/* Support code for a program without Kurz's runtime: kurz build kernel.kurz bare-x64. It only has what whole numbers need,
   and no library is there to help. When a number is too large, it calls kurz_stopped with the line, which the program or
   whatever it is linked with must have. */
#include <stddef.h>
#include <stdint.h>

extern _Noreturn void kurz_stopped(int line);

int64_t rt_add(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_add_overflow(a, b, &result)) kurz_stopped(line);
    return result;
}

int64_t rt_sub(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_sub_overflow(a, b, &result)) kurz_stopped(line);
    return result;
}

/* Without the builtin, which needs a library on processors with 32 bits */
int64_t rt_mul(int64_t a, int64_t b, int line) {
    int64_t result = (int64_t)((uint64_t)a * (uint64_t)b);
    if (a == (int32_t)a && b == (int32_t)b) return result;
    if (a && (result / a != b || (a == -1 && b == INT64_MIN))) kurz_stopped(line);
    return result;
}

void rt_too_large(int64_t is_too_large, int line) {
    if (is_too_large) kurz_stopped(line);
}

int64_t rt_shift_left(int64_t a, int64_t b, int line) {
    if (b < 0) kurz_stopped(line);
    int64_t result = b > 63 ? 0 : (int64_t)((uint64_t)a << b);
    if (a && (b > 62 || result >> b != a)) kurz_stopped(line);
    return result;
}

int64_t rt_shift_low_bits(int64_t a, int64_t b, int line) {
    if (b < 0) kurz_stopped(line);
    return b > 63 ? 0 : (int64_t)((uint64_t)a << b);
}

int64_t rt_shift_right(int64_t a, int64_t b, int line) {
    if (b < 0) kurz_stopped(line);
    return a >> (b > 63 ? 63 : b);
}

int64_t rt_floordiv(int64_t a, int64_t b, int line) {
    if (b == 0) kurz_stopped(line);
    if (b == -1) return rt_sub(0, a, line);
    return a / b - (a % b != 0 && (a % b < 0) != (b < 0));
}

int64_t rt_mod(int64_t a, int64_t b, int line) {
    if (b == 0) kurz_stopped(line);
    if (b == -1) return 0;
    int64_t rest = a % b;
    return rest != 0 && (rest < 0) != (b < 0) ? rest + b : rest;
}

double rt_div(double a, double b, int line) {
    if (b == 0) kurz_stopped(line);
    return a / b;
}

/* LLVM calls these three by itself. A C library that is linked in goes first. The empty assembly keeps LLVM from turning
   the loops into calls to these very functions. */
__attribute__((weak)) void *memset(void *to, int value, size_t size) {
    for (size_t i = 0; i < size; i++) {
        ((uint8_t *)to)[i] = (uint8_t)value;
        __asm__ volatile("");
    }
    return to;
}

__attribute__((weak)) void *memmove(void *to, const void *from, size_t size) {
    for (size_t i = 0; i < size; i++) {
        size_t j = (uintptr_t)to < (uintptr_t)from ? i : size - 1 - i;
        ((uint8_t *)to)[j] = ((const uint8_t *)from)[j];
        __asm__ volatile("");
    }
    return to;
}

__attribute__((weak)) void *memcpy(void *to, const void *from, size_t size) { return memmove(to, from, size); }

void rt_clear(void *memory, int64_t size) { memset(memory, 0, (size_t)size); }
void rt_move(void *to, const void *from, int64_t size) { memmove(to, from, (size_t)size); }
