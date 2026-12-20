#include <stdio.h>
#include <string.h>

#define SIZE 6

static void step(char grid[SIZE][SIZE + 1]) {
    char next[SIZE][SIZE + 1];
    memcpy(next, grid, sizeof next);
    for (int y = 0; y < SIZE; y++)
        for (int x = 0; x < SIZE; x++) {
            int count = 0;
            for (int dy = -1; dy <= 1; dy++)
                for (int dx = -1; dx <= 1; dx++)
                    count += grid[(y + dy + SIZE) % SIZE][(x + dx + SIZE) % SIZE] == '#';
            next[y][x] = count == 3 || (count == 4 && grid[y][x] == '#') ? '#' : '.';
        }
    memcpy(grid, next, sizeof next);
}

int main(void) {
    char grid[SIZE][SIZE + 1] = {".#....", "..#...", "###...", "......", "......", "......"};
    for (int i = 0; i < 4; i++) step(grid);
    for (int y = 0; y < SIZE; y++) puts(grid[y]);
}
