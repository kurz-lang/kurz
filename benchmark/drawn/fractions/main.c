#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MOST 8

typedef long long Int;

typedef struct {
    Int top, bottom;
} Fraction;

typedef struct {
    int height, width;
    Fraction at[MOST][MOST];
} Matrix;

static Fraction make(Int top, Int bottom) {
    Int a = llabs(top), b = llabs(bottom);
    while (b) {
        Int rest = a % b;
        a = b;
        b = rest;
    }
    if (bottom < 0) a = -a;
    return (Fraction){top / a, bottom / a};
}

static Fraction whole(Int x) { return (Fraction){x, 1}; }
static Fraction plus(Fraction a, Fraction b) { return make(a.top * b.bottom + b.top * a.bottom, a.bottom * b.bottom); }
static Fraction minus(Fraction a, Fraction b) { return make(a.top * b.bottom - b.top * a.bottom, a.bottom * b.bottom); }
static Fraction times(Fraction a, Fraction b) { return make(a.top * b.top, a.bottom * b.bottom); }
static Fraction divided(Fraction a, Fraction b) { return make(a.top * b.bottom, a.bottom * b.top); }

static char *text(char *out, Fraction x) {
    if (x.bottom == 1) sprintf(out, "%lld", x.top);
    else sprintf(out, "%lld/%lld", x.top, x.bottom);
    return out;
}

static long state = 21;

static int below(int limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

// Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
static Fraction reduce(Matrix *m) {
    Fraction determinant = whole(1);
    for (int i = 0; i < m->height; i++) {
        int pivot = i;
        while (pivot < m->height && m->at[pivot][i].top == 0) pivot++;
        if (pivot == m->height) return whole(0);
        if (pivot != i) {
            Fraction row[MOST];
            memcpy(row, m->at[i], sizeof row);
            memcpy(m->at[i], m->at[pivot], sizeof row);
            memcpy(m->at[pivot], row, sizeof row);
            determinant.top = -determinant.top;
        }
        Fraction first = m->at[i][i];
        determinant = times(determinant, first);
        for (int j = 0; j < m->width; j++) m->at[i][j] = divided(m->at[i][j], first);
        for (int r = 0; r < m->height; r++) {
            Fraction by = m->at[r][i];
            if (r == i || by.top == 0) continue;
            for (int j = 0; j < m->width; j++) m->at[r][j] = minus(m->at[r][j], times(by, m->at[i][j]));
        }
    }
    return determinant;
}

static Fraction solve(Matrix m, const Fraction *right, Fraction *answer) {
    for (int i = 0; i < m.height; i++) m.at[i][m.width] = right[i];
    m.width++;
    Fraction determinant = reduce(&m);
    for (int i = 0; i < m.height; i++) answer[i] = m.at[i][m.width - 1];
    return determinant;
}

static Fraction inverse(Matrix m, Matrix *result) {
    int size = m.height;
    for (int i = 0; i < size; i++)
        for (int j = 0; j < size; j++) m.at[i][size + j] = whole(i == j);
    m.width = 2 * size;
    Fraction determinant = reduce(&m);
    result->height = result->width = size;
    for (int i = 0; i < size; i++) memcpy(result->at[i], &m.at[i][size], size * sizeof(Fraction));
    return determinant;
}

static Matrix multiply(const Matrix *a, const Matrix *b) {
    Matrix result = {a->height, b->width};
    for (int i = 0; i < a->height; i++) {
        for (int j = 0; j < b->width; j++) {
            Fraction sum = whole(0);
            for (int k = 0; k < a->width; k++) sum = plus(sum, times(a->at[i][k], b->at[k][j]));
            result.at[i][j] = sum;
        }
    }
    return result;
}

static void show(const Matrix *m) {
    char out[48];
    int width = 0;
    for (int i = 0; i < m->height; i++) {
        for (int j = 0; j < m->width; j++) {
            int length = strlen(text(out, m->at[i][j]));
            if (length > width) width = length;
        }
    }
    for (int i = 0; i < m->height; i++) {
        printf(" ");
        for (int j = 0; j < m->width; j++) printf(" %*s", width, text(out, m->at[i][j]));
        printf("\n");
    }
}

static Matrix numbers(const char *source) {
    Matrix m = {1};
    int column = 0;
    for (const char *at = source; *at;) {
        char *end;
        m.at[m.height - 1][column++] = whole(strtoll(at, &end, 10));
        m.width = column;
        if (*end == '/') {
            m.height++;
            column = 0;
        }
        at = *end ? end + 1 : end;
    }
    return m;
}

int main(void) {
    char out[48];
    Fraction answer[MOST];
    Fraction determinant = solve(numbers("2 1 -1/-3 -1 2/-2 1 2"), (Fraction[]){{8, 1}, {-11, 1}, {-3, 1}}, answer);
    printf("determinant %s, answer", text(out, determinant));
    for (int i = 0; i < 3; i++) printf(" %s", text(out, answer[i]));
    printf("\n");
    Matrix matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2"), other;
    determinant = inverse(matrix, &other);
    printf("determinant %s, inverse:\n", text(out, determinant));
    show(&other);
    printf("times the matrix:\n");
    Matrix product = multiply(&matrix, &other);
    show(&product);
    determinant = solve(numbers("1 2/2 4"), (Fraction[]){{1, 1}, {2, 1}}, answer);
    printf("determinant %s\n", text(out, determinant));

    Fraction total = whole(0);
    int singular = 0;
    Int largest = 0;
    for (int n = 0; n < 3000; n++) {
        Matrix made = {4, 4};
        Fraction right[4];
        for (int i = 0; i < 4; i++)
            for (int j = 0; j < 4; j++) made.at[i][j] = whole(below(9) - 4);
        for (int i = 0; i < 4; i++) right[i] = whole(below(9));
        determinant = solve(made, right, answer);
        if (determinant.top == 0) {
            singular++;
            continue;
        }
        for (int i = 0; i < 4; i++)
            if (answer[i].bottom > largest) largest = answer[i].bottom;
        determinant.top = llabs(determinant.top);
        total = plus(total, determinant);
    }
    printf("%d without an answer, largest denominator %lld, determinants together %s\n", singular, largest, text(out, total));
}
