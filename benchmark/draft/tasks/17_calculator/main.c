#include <stdio.h>
#include <stdlib.h>

static double sum(const char **text);

static char peek(const char **text) {
    while (**text == ' ') (*text)++;
    return **text;
}

static double factor(const char **text) {
    char c = peek(text);
    if (c == '-') {
        (*text)++;
        return -factor(text);
    }
    if (c == '(') {
        (*text)++;
        double value = sum(text);
        if (peek(text) == ')') (*text)++;
        return value;
    }
    char *end;
    double value = strtod(*text, &end);
    *text = end;
    return value;
}

static double product(const char **text) {
    double value = factor(text);
    for (char c; (c = peek(text)) == '*' || c == '/';) {
        (*text)++;
        if (c == '*') value *= factor(text);
        else value /= factor(text);
    }
    return value;
}

static double sum(const char **text) {
    double value = product(text);
    for (char c; (c = peek(text)) == '+' || c == '-';) {
        (*text)++;
        if (c == '+') value += product(text);
        else value -= product(text);
    }
    return value;
}

int main(void) {
    const char *texts[] = {"2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2"};
    for (int i = 0; i < 3; i++) printf("%.2f\n", sum(&texts[i]));
}
