// Report about a web server log: status codes, paths, addresses, hours, sessions
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { SESSION_GAP = 1800, SLOTS = 4096 };

typedef struct {
    int *items, length, room;
} List;

// What is counted for a status, a path or an address
typedef struct {
    char name[64];
    long long count;
    List times;
    int last_seen, session;
} Entry;

typedef struct {
    Entry *slots[SLOTS]; // the place comes from the letters of the name
    Entry *entries[SLOTS];
    int length;
} Table;

static void push(List *list, int item) {
    if (list->length == list->room) {
        list->room = list->room ? list->room * 2 : 16;
        list->items = realloc(list->items, list->room * sizeof *list->items);
        if (!list->items) abort();
    }
    list->items[list->length++] = item;
}

// The entry with a name, which is made if it is missing
static Entry *find(Table *table, const char *name) {
    unsigned place = 0;
    for (const char *c = name; *c; c++) place = place * 31 + (unsigned char)*c;
    for (place %= SLOTS; table->slots[place]; place = (place + 1) % SLOTS) {
        if (!strcmp(table->slots[place]->name, name)) return table->slots[place];
    }
    Entry *entry = calloc(1, sizeof *entry);
    if (!entry || table->length == SLOTS - 1) abort();
    snprintf(entry->name, sizeof entry->name, "%s", name);
    entry->last_seen = -1;
    table->slots[place] = table->entries[table->length++] = entry;
    return entry;
}

static int compare_numbers(const void *a, const void *b) {
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

static int by_name(const void *a, const void *b) {
    return strcmp((*(Entry *const *)a)->name, (*(Entry *const *)b)->name);
}

static int by_count(const void *a, const void *b) {
    long long x = (*(Entry *const *)a)->count, y = (*(Entry *const *)b)->count;
    return x != y ? (x < y) - (x > y) : by_name(a, b);
}

static void sort_entries(Table *table, int (*compare)(const void *, const void *)) {
    qsort(table->entries, table->length, sizeof *table->entries, compare);
}

static int percentile(const List *list, int percent) {
    return list->items[(list->length - 1) * percent / 100];
}

static int seconds(const char *time) {
    return ((atoi(time + 8) * 24 + atoi(time + 11)) * 60 + atoi(time + 14)) * 60 + atoi(time + 17);
}

int main(int count, char **arguments) {
    FILE *file = count > 1 ? fopen(arguments[1], "r") : NULL;
    if (!file) return 1;
    static Table statuses, paths, visitors;
    List everything = {0};
    int broken = 0, sessions = 0, longest = 0, hours[24] = {0}, most = 0;
    char line[512];
    while (fgets(line, sizeof line, file)) {
        char *parts[8];
        int length = 0;
        for (char *part = strtok(line, " \r\n"); part && length < 8; part = strtok(NULL, " \r\n")) parts[length++] = part;
        if (length != 7) {
            broken++;
            continue;
        }
        char *time = parts[0], *path = parts[3];
        int took = atoi(parts[6]), now = seconds(time);
        find(&statuses, parts[4])->count++;
        hours[atoi(time + 11)]++;
        path[strcspn(path, "?")] = 0;
        push(&find(&paths, path)->times, took);
        push(&everything, took);
        Entry *visitor = find(&visitors, parts[1]);
        visitor->count += atoi(parts[5]);
        if (visitor->last_seen < 0 || now - visitor->last_seen > SESSION_GAP) {
            sessions++;
            visitor->session = 0;
        }
        visitor->last_seen = now;
        if (++visitor->session > longest) longest = visitor->session;
    }
    fclose(file);

    qsort(everything.items, everything.length, sizeof(int), compare_numbers);
    printf("%d requests, %d broken lines\n", everything.length, broken);
    sort_entries(&statuses, by_name);
    for (int i = 0; i < statuses.length; i++) printf("  %s %7lld\n", statuses.entries[i]->name, statuses.entries[i]->count);
    printf("time taken: 50%% %d ms, 90%% %d ms, 99%% %d ms\n", percentile(&everything, 50), percentile(&everything, 90), percentile(&everything, 99));
    puts("most used paths");
    for (int i = 0; i < paths.length; i++) paths.entries[i]->count = paths.entries[i]->times.length;
    sort_entries(&paths, by_count);
    for (int i = 0; i < 10 && i < paths.length; i++) {
        Entry *path = paths.entries[i];
        long long sum = 0;
        for (int k = 0; k < path->times.length; k++) sum += path->times.items[k];
        printf("  %-18s%7lld%6lld ms\n", path->name, path->count, sum / path->count);
    }
    puts("slowest paths");
    for (int i = 0; i < paths.length; i++) {
        List *times = &paths.entries[i]->times;
        qsort(times->items, times->length, sizeof(int), compare_numbers);
        paths.entries[i]->count = times->length >= 100 ? percentile(times, 95) : 0;
    }
    sort_entries(&paths, by_count);
    for (int i = 0; i < 5 && i < paths.length && paths.entries[i]->count; i++) printf("  %-18s%7lld ms\n", paths.entries[i]->name, paths.entries[i]->count);
    puts("most data");
    sort_entries(&visitors, by_count);
    for (int i = 0; i < 5 && i < visitors.length; i++) printf("  %-16s%8lld KB\n", visitors.entries[i]->name, visitors.entries[i]->count / 1024);
    puts("hours");
    for (int hour = 0; hour < 24; hour++) if (hours[hour] > most) most = hours[hour];
    for (int hour = 0; hour < 24; hour++) {
        printf("  %02d ", hour);
        for (int i = 0; i < hours[hour] * 40 / most; i++) putchar('#');
        printf(" %d\n", hours[hour]);
    }
    printf("%d sessions, the longest has %d requests\n", sessions, longest);
    return 0;
}
