#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char word[64];
    int count;
} Entry;

static int by_count(const void *a, const void *b) {
    const Entry *x = a, *y = b;
    return x->count != y->count ? y->count - x->count : strcmp(x->word, y->word);
}

int main(void) {
    FILE *file = fopen("text.txt", "r");
    if (!file) {
        perror("text.txt");
        return 1;
    }
    Entry *entries = NULL;
    int count = 0, capacity = 0, length = 0, c;
    char word[64];
    do {
        c = fgetc(file);
        if (c != EOF && isalpha(c)) {
            if (length < 63) word[length++] = tolower(c);
            continue;
        }
        if (!length) continue;
        word[length] = '\0';
        length = 0;
        int i = 0;
        while (i < count && strcmp(entries[i].word, word)) i++;
        if (i == count) {
            if (count == capacity) {
                capacity = capacity ? capacity * 2 : 64;
                entries = realloc(entries, capacity * sizeof *entries);
                if (!entries) return 1;
            }
            strcpy(entries[count].word, word);
            entries[count++].count = 0;
        }
        entries[i].count++;
    } while (c != EOF);
    fclose(file);
    qsort(entries, count, sizeof *entries, by_count);
    for (int i = 0; i < count && i < 5; i++) printf("%s %d\n", entries[i].word, entries[i].count);
    free(entries);
}
