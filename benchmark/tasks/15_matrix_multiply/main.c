#include <stdio.h>

static void multiply(int n, int m, int p, const int a[n][m], const int b[m][p], int result[n][p]) {
    for (int i = 0; i < n; i++)
        for (int j = 0; j < p; j++) {
            result[i][j] = 0;
            for (int k = 0; k < m; k++) result[i][j] += a[i][k] * b[k][j];
        }
}

int main(void) {
    const int a[2][3] = {{1, 2, 3}, {4, 5, 6}};
    const int b[3][2] = {{7, 8}, {9, 10}, {11, 12}};
    int result[2][2];
    multiply(2, 3, 2, a, b, result);
    for (int i = 0; i < 2; i++) printf("%d %d\n", result[i][0], result[i][1]);
}
