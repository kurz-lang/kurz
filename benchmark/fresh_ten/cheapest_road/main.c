#include <stdio.h>
#include <stdlib.h>

enum { SIZE = 700, CELLS = SIZE * SIZE };

typedef struct {
    long long *items;
    int size, capacity;
} Heap;

void push(Heap *heap, long long item) {
    if (heap->size == heap->capacity) {
        heap->capacity = heap->capacity ? heap->capacity * 2 : 16;
        heap->items = realloc(heap->items, heap->capacity * sizeof(long long));
    }
    int i = heap->size++;
    while (i > 0) {
        int parent = (i - 1) / 2;
        if (heap->items[parent] <= item) break;
        heap->items[i] = heap->items[parent];
        i = parent;
    }
    heap->items[i] = item;
}

long long pop(Heap *heap) {
    long long *items = heap->items;
    long long top = items[0];
    long long last = items[--heap->size];
    int i = 0;
    while (2 * i + 1 < heap->size) {
        int child = 2 * i + 1;
        if (child + 1 < heap->size && items[child + 1] < items[child]) child++;
        if (items[child] >= last) break;
        items[i] = items[child];
        i = child;
    }
    items[i] = last;
    return top;
}

static int costs[CELLS], distance[CELLS], previous[CELLS];

void make_costs(void) {
    int seed = 42;
    for (int i = 0; i < CELLS; i++) {
        seed = (seed * 3877 + 29573) % 139968;
        costs[i] = 1 + seed % 9;
    }
}

int neighbours(int cell, int *found) {
    int row = cell / SIZE;
    int col = cell % SIZE;
    int count = 0;
    if (row > 0) found[count++] = cell - SIZE;
    if (row < SIZE - 1) found[count++] = cell + SIZE;
    if (col > 0) found[count++] = cell - 1;
    if (col < SIZE - 1) found[count++] = cell + 1;
    return count;
}

int find_road(void) {
    for (int i = 0; i < CELLS; i++) distance[i] = previous[i] = -1;
    distance[0] = costs[0];
    Heap heap = {0};
    push(&heap, (long long)costs[0] * CELLS);
    int settled = 0;
    while (heap.size > 0) {
        long long key = pop(&heap);
        int dist = key / CELLS;
        int cell = key % CELLS;
        if (dist > distance[cell]) continue;
        settled++;
        if (cell == CELLS - 1) break;
        int others[4];
        int count = neighbours(cell, others);
        for (int i = 0; i < count; i++) {
            int other = others[i];
            int next = dist + costs[other];
            if (distance[other] == -1 || next < distance[other]) {
                distance[other] = next;
                previous[other] = cell;
                push(&heap, (long long)next * CELLS + other);
            }
        }
    }
    free(heap.items);
    return settled;
}

int main(void) {
    make_costs();
    int settled = find_road();
    int length = 0, turns = 0, last_move = 0;
    for (int cell = CELLS - 1; cell != -1; cell = previous[cell]) {
        length++;
        if (previous[cell] != -1) {
            int move = cell - previous[cell];
            if (last_move != 0 && move != last_move) turns++;
            last_move = move;
        }
    }
    printf("cost %d\n", distance[CELLS - 1]);
    printf("cells %d\n", length);
    printf("turns %d\n", turns);
    printf("settled %d\n", settled);
}
