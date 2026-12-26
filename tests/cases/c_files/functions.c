#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

static char text[100];

static void put(const char *format, ...) {
    va_list values;
    va_start(values, format);
    vsnprintf(text, sizeof text, format, values);
    va_end(values);
}

const char *shown(int64_t number, double part) {
    __asm__ volatile("nop");
    put("%lld and %.2f", (long long)number, part);
    return text;
}

static _Thread_local int64_t calls;

int64_t count_calls(void) {
    return ++calls;
}

void say(const char *words) {
    printf("C says %s\n", words);
    fflush(stdout);
}
