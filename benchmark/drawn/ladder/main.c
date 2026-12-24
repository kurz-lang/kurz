#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define SLOTS 65536
#define MOST 6000
#define LONGEST 8

static const char WORDS[] =
    "cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold "
    "goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp "
    "limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll "
    "pole hole hope rope ripe wipe wise rise rose nose zebu onyx";

typedef struct {
    int *items, count, room;
} List;

static void add(List *list, int item) {
    if (list->count == list->room) {
        list->room = list->room ? list->room * 2 : 4;
        list->items = realloc(list->items, list->room * sizeof(int));
    }
    list->items[list->count++] = item;
}

// A map from a text to a list of word numbers
typedef struct {
    char key[LONGEST];
    List list;
} Slot;

static List *look_up(Slot *map, const char *key) {
    unsigned hash = 2166136261u;
    for (const char *c = key; *c; c++) hash = (hash ^ (unsigned char)*c) * 16777619u;
    unsigned i = hash % SLOTS;
    while (map[i].key[0] && strcmp(map[i].key, key) != 0) i = (i + 1) % SLOTS;
    if (!map[i].key[0]) strcpy(map[i].key, key);
    return &map[i].list;
}

typedef struct {
    char words[MOST][LONGEST];
    int count;
    List near[MOST];
} Graph;

static Graph *sorting;

static int by_word(const void *a, const void *b) {
    return strcmp(sorting->words[*(const int *)a], sorting->words[*(const int *)b]);
}

// The words that differ in one letter, for each word
static void find_neighbours(Graph *graph) {
    Slot *groups = calloc(SLOTS, sizeof(Slot));
    for (int w = 0; w < graph->count; w++) {
        for (int i = 0; graph->words[w][i]; i++) {
            char key[LONGEST];
            strcpy(key, graph->words[w]);
            key[i] = '_';
            add(look_up(groups, key), w);
        }
    }
    for (int s = 0; s < SLOTS; s++) {
        List *group = &groups[s].list;
        for (int i = 0; i < group->count; i++)
            for (int j = 0; j < group->count; j++)
                if (i != j) add(&graph->near[group->items[i]], group->items[j]);
        free(group->items);
    }
    free(groups);
    sorting = graph;
    for (int w = 0; w < graph->count; w++) qsort(graph->near[w].items, graph->near[w].count, sizeof(int), by_word);
}

// Fills the word before each word that can be reached (-1 for the others), and the words in order; gives how many
static int explore(const Graph *graph, int start, int *before, int *queue) {
    int end = 1;
    for (int w = 0; w < graph->count; w++) before[w] = -1;
    before[start] = start;
    queue[0] = start;
    for (int i = 0; i < end; i++) {
        const List *near = &graph->near[queue[i]];
        for (int j = 0; j < near->count; j++) {
            int other = near->items[j];
            if (before[other] < 0) {
                before[other] = queue[i];
                queue[end++] = other;
            }
        }
    }
    return end;
}

static int ladder(const int *before, int word, int *path) {
    int length = 1;
    for (int w = word; before[w] != w; w = before[w]) length++;
    for (int i = length - 1; i >= 0; i--, word = before[word]) path[i] = word;
    return length;
}

static void print_path(const Graph *graph, const int *path, int length) {
    for (int i = 0; i < length; i++) printf(" %s", graph->words[path[i]]);
    printf("\n");
}

static int find(const Graph *graph, const char *word) {
    for (int w = 0; w < graph->count; w++)
        if (strcmp(graph->words[w], word) == 0) return w;
    return -1;
}

static void show(const Graph *graph, const char *start, const char *end) {
    int before[MOST], queue[MOST], path[MOST];
    explore(graph, find(graph, start), before, queue);
    int last = find(graph, end);
    if (before[last] < 0) {
        printf("%s to %s: no way\n", start, end);
        return;
    }
    int length = ladder(before, last, path);
    printf("%s to %s in %d:", start, end, length - 1);
    print_path(graph, path, length);
}

static long state = 3;

static int below(int limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

static int falling(const void *a, const void *b) {
    return *(const int *)b - *(const int *)a;
}

int main(void) {
    static Graph known, made;
    static int before[MOST], queue[MOST], path[MOST], longest[MOST];
    int used;
    for (const char *at = WORDS; sscanf(at, "%7s%n", known.words[known.count], &used) == 1; at += used) known.count++;
    find_neighbours(&known);
    show(&known, "cold", "warm");
    show(&known, "lead", "gold");
    show(&known, "wise", "fool");
    show(&known, "zebu", "onyx");
    bool seen[MOST] = {false};
    int sizes[MOST], groups = 0;
    for (int w = 0; w < known.count; w++) {
        if (seen[w]) continue;
        int size = explore(&known, w, before, queue);
        for (int i = 0; i < size; i++) seen[queue[i]] = true;
        sizes[groups++] = size;
    }
    qsort(sizes, groups, sizeof(int), falling);
    printf("groups:");
    for (int i = 0; i < groups; i++) printf(" %d", sizes[i]);
    printf("\n");

    Slot *all = calloc(SLOTS, sizeof(Slot));
    for (int n = 0; n < 6000; n++) {
        char word[LONGEST] = "";
        for (int i = 0; i < 5; i++) word[i] = "aeiolnrst"[below(9)];
        List *same = look_up(all, word);
        if (same->count == 0) {
            add(same, made.count);
            strcpy(made.words[made.count++], word);
        }
    }
    find_neighbours(&made);
    int links = 0, best = 0;
    for (int w = 0; w < made.count; w++) links += made.near[w].count;
    printf("%d made words, %d pairs\n", made.count, links / 2);
    for (int w = 0; w < 40; w++) {
        int size = explore(&made, w, before, queue);
        int length = ladder(before, queue[size - 1], path);
        if (length > best) {
            best = length;
            memcpy(longest, path, length * sizeof(int));
        }
    }
    printf("longest:");
    print_path(&made, longest, best);
}
