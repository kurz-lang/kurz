#include <stdbool.h>
#include <stdint.h>
#include <string.h>

int64_t total(const int64_t *numbers, int64_t count) {
    int64_t sum = 0;
    for (int64_t i = 0; i < count; i++) sum += numbers[i];
    return sum;
}

void squares(int64_t *numbers, int64_t count) {
    for (int64_t i = 0; i < count; i++) numbers[i] = i * i * 1000000;
}

void halve(double *samples, int64_t count) {
    for (int64_t i = 0; i < count; i++) samples[i] /= 2;
}

void invert(uint8_t *bytes, int64_t count) {
    for (int64_t i = 0; i < count; i++) bytes[i] = 255 - bytes[i];
}

void flip(bool *flags, int64_t count) {
    for (int64_t i = 0; i < count; i++) flags[i] = !flags[i];
}

int64_t letters(const char *const *words, int64_t count) {
    int64_t sum = 0;
    for (int64_t i = 0; i < count; i++) sum += (int64_t)strlen(words[i]);
    return sum;
}

int64_t both(const int64_t *a, const uint8_t *b) {
    return a[0] + b[0];
}

void halve_32(float *samples, int64_t count) {
    for (int64_t i = 0; i < count; i++) samples[i] /= 2;
}
