#include <stdio.h>

enum { SIZE = 200, STEPS = 500 };
typedef double Plate[SIZE][SIZE];

void step(Plate plate, Plate next) {
    for (int r = 1; r < SIZE - 1; r++) {
        for (int c = 1; c < SIZE - 1; c++) {
            next[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4;
        }
    }
}

int main(void) {
    static Plate a, b;
    double (*plate)[SIZE] = a;
    double (*next)[SIZE] = b;
    for (int c = 0; c < SIZE; c++) plate[0][c] = next[0][c] = 100;
    for (int i = 0; i < STEPS; i++) {
        step(plate, next);
        double (*old)[SIZE] = plate;
        plate = next;
        next = old;
    }
    double total = 0;
    for (int r = 0; r < SIZE; r++) {
        double row_total = 0;
        for (int c = 0; c < SIZE; c++) row_total += plate[r][c];
        total += row_total;
    }
    printf("total %.3f\n", total);
    int rows[] = {1, 10, 50, 100};
    for (int i = 0; i < 4; i++) {
        printf("row %d: %.4f\n", rows[i], plate[rows[i]][SIZE / 2]);
    }
}
