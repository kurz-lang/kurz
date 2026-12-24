// Solves sudokus: always tries the empty cell with the fewest possible digits
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

typedef struct {
    int cells[81];
    bool rows[9][10], columns[9][10], boxes[9][10];
    int tries;
    char solution[82];
} Sudoku;

static void put(Sudoku *sudoku, int cell, int digit, bool is_there) {
    int row = cell / 9, column = cell % 9;
    sudoku->cells[cell] = is_there ? digit : 0;
    sudoku->rows[row][digit] = sudoku->columns[column][digit] = sudoku->boxes[row / 3 * 3 + column / 3][digit] = is_there;
}

// Fills digits and gives how many there are
static int find_possible(const Sudoku *sudoku, int cell, int digits[9]) {
    int row = cell / 9, column = cell % 9, length = 0;
    const bool *in_row = sudoku->rows[row], *in_column = sudoku->columns[column], *in_box = sudoku->boxes[row / 3 * 3 + column / 3];
    for (int d = 1; d < 10; d++) {
        if (!(in_row[d] || in_column[d] || in_box[d])) digits[length++] = d;
    }
    return length;
}

// How many solutions there are, but at most 2
static int solve(Sudoku *sudoku) {
    int best_cell = -1, best[9], best_length = 10;
    for (int cell = 0; cell < 81 && best_length > 1; cell++) {
        if (sudoku->cells[cell]) continue;
        int digits[9], length = find_possible(sudoku, cell, digits);
        if (length < best_length) {
            best_cell = cell;
            best_length = length;
            memcpy(best, digits, sizeof best);
        }
    }
    if (best_cell < 0) {
        for (int i = 0; i < 81; i++) sudoku->solution[i] = (char)('0' + sudoku->cells[i]);
        return 1;
    }
    int found = 0;
    for (int i = 0; i < best_length && found < 2; i++) {
        sudoku->tries++;
        put(sudoku, best_cell, best[i], true);
        found += solve(sudoku);
        put(sudoku, best_cell, best[i], false);
    }
    return found;
}

int main(int count, char **arguments) {
    FILE *file = count > 1 ? fopen(arguments[1], "r") : NULL;
    if (!file) return 1;
    char line[128];
    int total = 0;
    for (int number = 1; fgets(line, sizeof line, file); number++) {
        Sudoku sudoku = {0};
        for (int cell = 0; cell < 81; cell++) {
            if (line[cell] != '0') put(&sudoku, cell, line[cell] - '0', true);
        }
        int found = solve(&sudoku);
        total += sudoku.tries;
        if (number == 1) {
            for (int row = 0; row < 9; row++) {
                if (row == 3 || row == 6) puts("------+-------+------");
                const char *d = sudoku.solution + row * 9;
                printf("%c %c %c | %c %c %c | %c %c %c\n", d[0], d[1], d[2], d[3], d[4], d[5], d[6], d[7], d[8]);
            }
        }
        printf("%2d %s %s, %d tries\n", number, sudoku.solution, found == 1 ? "one solution" : "more solutions", sudoku.tries);
    }
    fclose(file);
    printf("%d tries\n", total);
    return 0;
}
