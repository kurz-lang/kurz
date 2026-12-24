// Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { LIMIT = 2, LONGEST = 64, MOST_WRONG = 10000 };

typedef struct {
    int next[26]; // 0 is no node
    int used;     // how often the word that ends here is used
} Node;

typedef struct {
    int distance, used;
    char word[LONGEST];
} Suggestion;

typedef struct {
    char word[LONGEST];
    int count;
} Wrong;

static Node *nodes;
static int node_count, node_room;
static Suggestion *found;
static int found_count, found_room;

static void *grow(void *memory, int length, int *room, size_t size) {
    if (length < *room) return memory;
    *room = *room ? *room * 2 : 64;
    memory = realloc(memory, *room * size);
    if (!memory) abort();
    return memory;
}

static int add_node(void) {
    nodes = grow(nodes, node_count, &node_room, sizeof *nodes);
    nodes[node_count] = (Node){0};
    return node_count++;
}

static void add_word(const char *word, int used) {
    int node = 0;
    for (; *word; word++) {
        if (!nodes[node].next[*word - 'a']) {
            int child = add_node();
            nodes[node].next[*word - 'a'] = child;
        }
        node = nodes[node].next[*word - 'a'];
    }
    nodes[node].used = used;
}

static int has_word(const char *word) {
    int node = 0;
    for (; *word; word++) {
        node = nodes[node].next[*word - 'a'];
        if (!node) return 0;
    }
    return nodes[node].used > 0;
}

// row has the distances between the text of this node and each start of the word
static void visit(int node, char *text, int depth, const char *word, int length, const int *row) {
    if (nodes[node].used && row[length] <= LIMIT) {
        found = grow(found, found_count, &found_room, sizeof *found);
        Suggestion *new = &found[found_count++];
        new->distance = row[length];
        new->used = nodes[node].used;
        text[depth] = 0;
        strcpy(new->word, text);
    }
    for (int letter = 0; letter < 26; letter++) {
        int child = nodes[node].next[letter];
        if (!child) continue;
        int below[LONGEST + 1], nearest = below[0] = row[0] + 1;
        for (int i = 0; i < length; i++) {
            int distance = row[i] + (word[i] - 'a' != letter);
            if (row[i + 1] + 1 < distance) distance = row[i + 1] + 1;
            if (below[i] + 1 < distance) distance = below[i] + 1;
            below[i + 1] = distance;
            if (distance < nearest) nearest = distance;
        }
        if (nearest <= LIMIT) {
            text[depth] = (char)('a' + letter);
            visit(child, text, depth + 1, word, length, below);
        }
    }
}

static int compare_suggestions(const void *a, const void *b) {
    const Suggestion *x = a, *y = b;
    if (x->distance != y->distance) return x->distance - y->distance;
    if (x->used != y->used) return y->used - x->used;
    return strcmp(x->word, y->word);
}

static int compare_wrong(const void *a, const void *b) {
    const Wrong *x = a, *y = b;
    return x->count != y->count ? y->count - x->count : strcmp(x->word, y->word);
}

static void suggest(const char *word) {
    int length = (int)strlen(word), row[LONGEST + 1];
    char text[LONGEST];
    for (int i = 0; i <= length; i++) row[i] = i;
    found_count = 0;
    visit(0, text, 0, word, length, row);
    qsort(found, found_count, sizeof *found, compare_suggestions);
    if (!found_count) printf("no idea");
    for (int i = 0; i < 3 && i < found_count; i++) printf("%s%s", i ? ", " : "", found[i].word);
    putchar('\n');
}

int main(int count, char **arguments) {
    FILE *file = count > 1 ? fopen(arguments[1], "r") : NULL;
    if (!file) return 1;
    add_node();
    char line[1024], word[LONGEST];
    int used;
    while (fgets(line, sizeof line, file) && sscanf(line, "%63s %d", word, &used) == 2) add_word(word, used);

    static Wrong wrong[MOST_WRONG];
    static int slots[MOST_WRONG * 2]; // numbers in wrong plus 1; the place comes from the letters
    int total = 0, all_wrong = 0, different = 0;
    for (int number = 1; fgets(line, sizeof line, file); number++) {
        for (char *part = strtok(line, " \r\n"); part; part = strtok(NULL, " \r\n")) {
            total++;
            if (has_word(part)) continue;
            all_wrong++;
            unsigned place = 0;
            for (const char *c = part; *c; c++) place = place * 31 + (unsigned char)*c;
            for (place %= MOST_WRONG * 2; slots[place] && strcmp(wrong[slots[place] - 1].word, part); place = (place + 1) % (MOST_WRONG * 2)) {}
            if (!slots[place]) {
                if (different == MOST_WRONG || strlen(part) >= LONGEST) abort();
                strcpy(wrong[different].word, part);
                slots[place] = ++different;
                printf("line %d: %s -> ", number, part);
                suggest(part);
            }
            wrong[slots[place] - 1].count++;
        }
    }
    fclose(file);
    printf("%d words, %d wrong, %d different, %d nodes\n", total, all_wrong, different, node_count);
    qsort(wrong, different, sizeof *wrong, compare_wrong);
    for (int i = 0; i < 5 && i < different; i++) printf("  %s %d\n", wrong[i].word, wrong[i].count);
    return 0;
}
