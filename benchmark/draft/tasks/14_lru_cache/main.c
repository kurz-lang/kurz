#include <stdio.h>
#include <string.h>

#define SIZE 2

typedef struct {
    const char *key;
    int value;
} Entry;

typedef struct {
    Entry entries[SIZE]; /* most recently used first */
    int count;
} Cache;

static int find(const Cache *cache, const char *key) {
    for (int i = 0; i < cache->count; i++)
        if (!strcmp(cache->entries[i].key, key)) return i;
    return -1;
}

static void move_to_front(Cache *cache, int from, Entry entry) {
    memmove(&cache->entries[1], &cache->entries[0], from * sizeof(Entry));
    cache->entries[0] = entry;
}

static const int *get(Cache *cache, const char *key) {
    int i = find(cache, key);
    if (i < 0) return NULL;
    move_to_front(cache, i, cache->entries[i]);
    return &cache->entries[0].value;
}

static void put(Cache *cache, const char *key, int value) {
    int i = find(cache, key);
    if (i < 0) i = cache->count < SIZE ? cache->count++ : SIZE - 1;
    move_to_front(cache, i, (Entry){key, value});
}

static void show(const int *value) {
    if (value) printf("%d\n", *value);
    else puts("none");
}

int main(void) {
    Cache cache = {0};
    put(&cache, "a", 1);
    put(&cache, "b", 2);
    show(get(&cache, "a"));
    put(&cache, "c", 3);
    show(get(&cache, "b"));
    show(get(&cache, "c"));
}
