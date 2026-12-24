#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const char *SYLLABLES[] = {"ka", "lo", "mi", "ne", "ru", "ta", "shi", "po", "ve", "da",
                                  "gu", "ri", "so", "be", "fa", "no", "li", "tu", "ma", "ze"};

typedef struct Node {
    struct Node *children[26];
    int count;
} Node;

typedef struct {
    char word[16];
    int count;
} Match;

typedef struct {
    Match *items;
    int size, capacity;
} Matches;

int random_below(int limit) {
    static int seed = 42;
    seed = (seed * 3877 + 29573) % 139968;
    return (long long)seed * limit / 139968;
}

void make_word(char *word) {
    int length = 2 + random_below(3);
    word[0] = '\0';
    for (int i = 0; i < length; i++) strcat(word, SYLLABLES[random_below(20)]);
}

void insert(Node *root, const char *word) {
    Node *node = root;
    for (; *word; word++) {
        Node **child = &node->children[*word - 'a'];
        if (!*child) *child = calloc(1, sizeof(Node));
        node = *child;
    }
    node->count++;
}

void collect(const Node *node, char *word, int length, Matches *found) {
    if (node->count > 0) {
        if (found->size == found->capacity) {
            found->capacity = found->capacity ? found->capacity * 2 : 16;
            found->items = realloc(found->items, found->capacity * sizeof(Match));
        }
        Match *match = &found->items[found->size++];
        word[length] = '\0';
        strcpy(match->word, word);
        match->count = node->count;
    }
    for (int i = 0; i < 26; i++) {
        if (node->children[i]) {
            word[length] = 'a' + i;
            collect(node->children[i], word, length + 1, found);
        }
    }
}

int compare(const void *a, const void *b) {
    const Match *x = a, *y = b;
    if (x->count != y->count) return y->count - x->count;
    return strcmp(x->word, y->word);
}

void complete(const Node *root, const char *prefix, Matches *found) {
    const Node *node = root;
    found->size = 0;
    for (const char *p = prefix; *p; p++) {
        node = node->children[*p - 'a'];
        if (!node) return;
    }
    char word[16];
    strcpy(word, prefix);
    collect(node, word, strlen(prefix), found);
    qsort(found->items, found->size, sizeof(Match), compare);
}

int main(void) {
    Node *root = calloc(1, sizeof(Node));
    char word[16];
    for (int i = 0; i < 100000; i++) {
        make_word(word);
        insert(root, word);
    }
    Matches found = {0};
    int matches = 0, best_total = 0;
    for (int i = 0; i < 3000; i++) {
        make_word(word);
        word[4] = '\0';
        complete(root, word, &found);
        matches += found.size;
        if (i < 5) printf("%s: ", word);
        for (int j = 0; j < 3 && j < found.size; j++) {
            Match *match = &found.items[j];
            best_total += match->count;
            if (i < 5) printf("%s%s %d", j ? ", " : "", match->word, match->count);
        }
        if (i < 5) printf("\n");
    }
    printf("matches %d\n", matches);
    printf("best %d\n", best_total);
}
