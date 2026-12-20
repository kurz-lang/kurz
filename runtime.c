/* Support code for compiled AIPL programs. Clang turns it into LLVM code, which is joined to each program. */
#include <errno.h>
#include <inttypes.h>
#include <math.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#ifdef _WIN32
#include <windows.h>
#endif

typedef const char *Text;

#define RARE __attribute__((noreturn, cold, noinline))

/* snprintf. On Windows this calls the function underneath it, from the library the other output uses. */
static int write_text(char *buffer, size_t size, Text format, ...) {
    va_list values;
    va_start(values, format);
#ifdef _WIN32
    int length = __stdio_common_vsprintf(2 /* behave like standard C */, buffer, size, format, NULL, values);
#else
    int length = vsnprintf(buffer, size, format, values);
#endif
    va_end(values);
    return length;
}

RARE void rt_fail(Text message, int line) {
    fflush(stdout);
    char number[16];
    write_text(number, sizeof number, "%d", line);
    fputs("error on line ", stderr);
    fputs(number, stderr);
    fputs(": ", stderr);
    fputs(message, stderr);
    fputs("\n", stderr);
    _Exit(1);
}

void rt_start(void) {
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
    SetConsoleCP(CP_UTF8);
#endif
}

void rt_end(void) {
    fflush(stdout);
}

/* Whole numbers: every operation is checked, so a result is never silently wrong. */
int64_t rt_add(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_add_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

int64_t rt_sub(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_sub_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

int64_t rt_mul(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_mul_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

/* // and % round down, so -7 // 2 is -4 and -7 % 2 is 1. */
int64_t rt_floordiv(int64_t a, int64_t b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    if (b == -1) return rt_sub(0, a, line);
    return a / b - (a % b != 0 && (a % b < 0) != (b < 0));
}

int64_t rt_mod(int64_t a, int64_t b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    if (b == -1) return 0;
    int64_t rest = a % b;
    return rest != 0 && (rest < 0) != (b < 0) ? rest + b : rest;
}

double rt_div(double a, double b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    return a / b;
}

/* Text. Memory for new text is not released yet. */
char *rt_alloc(size_t size) {
    char *memory = malloc(size);
    if (!memory) {
        fputs("error: out of memory\n", stderr);
        _Exit(1);
    }
    return memory;
}

Text rt_join(Text a, Text b) {
    size_t first = strlen(a), second = strlen(b);
    char *result = rt_alloc(first + second + 1);
    memcpy(result, a, first);
    memcpy(result + first, b, second + 1);
    return result;
}

Text rt_copy(Text text) {
    return rt_join(text, "");
}

/* The shortest form that reads back as the same number. */
static void rt_write_dec(char *buffer, size_t size, double x) {
    for (int digits = 15; digits <= 17; digits++) {
        write_text(buffer, size, "%.*g", digits, x);
        if (strtod(buffer, NULL) == x) break;
    }
    if (__builtin_isfinite(x) && !strpbrk(buffer, ".e")) strcat(buffer, ".0");
}

Text rt_int_text(int64_t x) {
    char buffer[32];
    write_text(buffer, sizeof buffer, "%" PRId64, x);
    return rt_copy(buffer);
}

Text rt_dec_text(double x) {
    char buffer[40];
    rt_write_dec(buffer, sizeof buffer, x);
    return rt_copy(buffer);
}

Text rt_format(Text format, double x) {
    int size = write_text(NULL, 0, format, x) + 1;
    char *result = rt_alloc(size);
    write_text(result, size, format, x);
    return result;
}

int64_t rt_compare(Text a, Text b) {
    return strcmp(a, b);
}

/* Output */
void rt_print(Text text) {
    fputs(text, stdout);
}

void rt_print_int(int64_t x) {
    char buffer[32];
    write_text(buffer, sizeof buffer, "%" PRId64, x);
    fputs(buffer, stdout);
}

void rt_print_format(Text format, double x) {
    Text text = rt_format(format, x);
    fputs(text, stdout);
    free((void *)text);
}

void rt_print_dec(double x) {
    char buffer[40];
    rt_write_dec(buffer, sizeof buffer, x);
    fputs(buffer, stdout);
}

/* Input */
Text rt_ask(Text prompt, int line) {
    size_t size = 64, length = 0;
    char *answer = rt_alloc(size);
    int c;
    fputs(prompt, stdout);
    fflush(stdout);
    while ((c = getchar()) != EOF && c != '\n') {
        if (length + 1 == size) {
            answer = realloc(answer, size *= 2);
            if (!answer) rt_fail("out of memory", line);
        }
        answer[length++] = (char)c;
    }
    if (c == EOF && length == 0) rt_fail("the input ended before an answer was given", line);
    if (length && answer[length - 1] == '\r') length--;
    answer[length] = '\0';
    return answer;
}

int64_t rt_ask_number(Text prompt, int line) {
    for (;;) {
        Text answer = rt_ask(prompt, line);
        char *end;
        errno = 0;
        long long number = strtoll(answer, &end, 10);
        bool valid = end != answer && errno == 0 && end[strspn(end, " \t")] == '\0';
        free((void *)answer);
        if (valid) return number;
        puts("Please enter a whole number");
    }
}

/* Random numbers for games, not for passwords or security. */
uint64_t rt_random_bits(void) {
    static uint64_t state;
    if (!state) {
        struct timespec now;
        timespec_get(&now, TIME_UTC);
        state = ((uint64_t)now.tv_sec << 30) ^ (uint64_t)now.tv_nsec ^ (uint64_t)(uintptr_t)&now;
    }
    uint64_t z = (state += 0x9E3779B97F4A7C15u);
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9u;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBu;
    return z ^ (z >> 31);
}

int64_t rt_random(int64_t low, int64_t high, int line) {
    if (low > high) rt_fail("random needs the smaller number first", line);
    uint64_t count = (uint64_t)high - (uint64_t)low + 1;
    if (count == 0) return (int64_t)rt_random_bits();
    uint64_t limit = UINT64_MAX - UINT64_MAX % count, bits;
    do bits = rt_random_bits(); while (bits >= limit);
    return (int64_t)((uint64_t)low + bits % count);
}
