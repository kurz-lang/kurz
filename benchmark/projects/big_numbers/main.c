// Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { BASE = 10000 };

// Each function gives a new number, which has to be freed
typedef struct {
    int length;
    int parts[];
} Big;

static Big *new_big(int length) {
    Big *big = calloc(1, sizeof *big + length * sizeof *big->parts);
    if (!big) abort();
    big->length = length;
    return big;
}

static Big *small_big(int number) {
    Big *big = new_big(1);
    big->parts[0] = number;
    return big;
}

static Big *trim(Big *a) {
    while (a->length > 1 && a->parts[a->length - 1] == 0) a->length--;
    return a;
}

// Puts a new number in the place of an old one
static void replace(Big **place, Big *new) {
    free(*place);
    *place = new;
}

static Big *add(const Big *a, const Big *b) {
    if (a->length < b->length) return add(b, a);
    Big *result = new_big(a->length + 1);
    int carry = 0;
    for (int i = 0; i < a->length; i++) {
        carry += a->parts[i] + (i < b->length ? b->parts[i] : 0);
        result->parts[i] = carry % BASE;
        carry /= BASE;
    }
    result->parts[a->length] = carry;
    return trim(result);
}

// a - b, where a is not smaller than b
static Big *subtract(const Big *a, const Big *b) {
    Big *result = new_big(a->length);
    int borrow = 0;
    for (int i = 0; i < a->length; i++) {
        int part = a->parts[i] - borrow - (i < b->length ? b->parts[i] : 0);
        borrow = part < 0;
        result->parts[i] = part + BASE * borrow;
    }
    return trim(result);
}

static Big *multiply(const Big *a, const Big *b) {
    Big *result = new_big(a->length + b->length);
    for (int i = 0; i < a->length; i++) {
        int carry = 0;
        for (int j = 0; j < b->length; j++) {
            carry += result->parts[i + j] + a->parts[i] * b->parts[j];
            result->parts[i + j] = carry % BASE;
            carry /= BASE;
        }
        result->parts[i + b->length] = carry;
    }
    return trim(result);
}

static Big *multiply_small(const Big *a, int number) {
    Big *b = small_big(number), *result = multiply(a, b);
    free(b);
    return result;
}

static Big *divide(const Big *a, int small) {
    Big *result = new_big(a->length);
    long long rest = 0;
    for (int i = a->length - 1; i >= 0; i--) {
        rest = rest * BASE + a->parts[i];
        result->parts[i] = (int)(rest / small);
        rest %= small;
    }
    return trim(result);
}

static bool is_zero(const Big *a) {
    return a->length == 1 && a->parts[0] == 0;
}

static bool is_same(const Big *a, const Big *b) {
    return a->length == b->length && !memcmp(a->parts, b->parts, a->length * sizeof *a->parts);
}

static Big *power(int number, int times) {
    Big *result = small_big(1), *a = small_big(number);
    for (; times; times /= 2) {
        if (times % 2) replace(&result, multiply(result, a));
        replace(&a, multiply(a, a));
    }
    free(a);
    return result;
}

static char *to_text(Big *a) {
    char *text = malloc(a->length * 4 + 1);
    if (!text) abort();
    int length = sprintf(text, "%d", a->parts[a->length - 1]);
    for (int i = a->length - 2; i >= 0; i--) length += sprintf(text + length, "%04d", a->parts[i]);
    free(a);
    return text;
}

static Big *factorial(int n) {
    Big *result = small_big(1);
    for (int i = 2; i <= n; i++) replace(&result, multiply_small(result, i));
    return result;
}

static Big *fibonacci(int n) {
    Big *a = small_big(0), *b = small_big(1);
    for (int i = 0; i < n; i++) {
        Big *sum = add(a, b);
        replace(&a, b);
        b = sum;
    }
    free(b);
    return a;
}

// The arctangent of 1/x, times one
static Big *arctangent(int x, const Big *one) {
    Big *term = divide(one, x), *total = divide(one, x);
    bool is_minus = false;
    for (int n = 3; !is_zero(term); n += 2) {
        replace(&term, divide(term, x * x));
        is_minus = !is_minus;
        Big *part = divide(term, n);
        replace(&total, is_minus ? subtract(total, part) : add(total, part));
        free(part);
    }
    free(term);
    return total;
}

static char *pi(int digits) {
    Big *one = power(10, digits + 8), *a = arctangent(5, one), *b = arctangent(239, one);
    replace(&a, multiply_small(a, 16));
    replace(&b, multiply_small(b, 4));
    char *text = to_text(subtract(a, b));
    text[digits + 1] = 0;
    free(one);
    free(a);
    free(b);
    return text;
}

static void show(const char *name, char *number) {
    int length = (int)strlen(number), sum = 0;
    for (int i = 0; i < length; i++) sum += number[i] - '0';
    printf("%s: %d digits, sum %d, %.20s...%s\n", name, length, sum, number, number + length - 20);
    free(number);
}

int main(void) {
    show("900!", to_text(factorial(900)));
    show("fibonacci 6000", to_text(fibonacci(6000)));
    show("7^3000", to_text(power(7, 3000)));
    show("pi", pi(1000));
    char *digits = pi(300);
    for (int i = 1; i <= 300; i += 10) printf("%.10s%c", digits + i, (i + 9) % 50 ? ' ' : '\n');
    free(digits);
    Big *a = factorial(60), *b = power(3, 100), *c = fibonacci(300);
    Big *left = multiply(a, b), *less = subtract(left, c), *right = add(less, c);
    char *text = to_text(divide(left, 9999));
    printf("%s %s\n", is_same(left, right) ? "same" : "different", text);
    free(a), free(b), free(c), free(left), free(less), free(right), free(text);
    return 0;
}
