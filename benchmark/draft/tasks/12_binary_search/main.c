#include <stdio.h>

static int search(const int *items, int count, int target) {
    int low = 0, high = count - 1;
    while (low <= high) {
        int middle = low + (high - low) / 2;
        if (items[middle] == target) return middle;
        if (items[middle] < target) low = middle + 1;
        else high = middle - 1;
    }
    return -1;
}

int main(void) {
    int items[] = {1, 3, 5, 7, 9, 11};
    int count = sizeof items / sizeof *items;
    printf("%d\n", search(items, count, 7));
    printf("%d\n", search(items, count, 4));
}
