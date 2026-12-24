// Compares two texts line by line and shows the changes like diff -u
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { CONTEXT = 3, SLOTS = 16384 };

typedef struct {
    char sign;
    const char *line;
} Change;

static void *need(void *memory) {
    if (!memory) abort();
    return memory;
}

static int min(int a, int b) { return a < b ? a : b; }
static int max(int a, int b) { return a > b ? a : b; }

// The same number for the same line
static int number_of(const char *line) {
    static const char *slots[SLOTS];
    unsigned place = 0;
    for (const char *c = line; *c; c++) place = place * 31 + (unsigned char)*c;
    for (place %= SLOTS; slots[place] && strcmp(slots[place], line); place = (place + 1) % SLOTS) {}
    slots[place] = line;
    return (int)place;
}

static int *number_lines(char **lines, int length) {
    int *result = need(malloc((length + 1) * sizeof *result));
    for (int i = 0; i < length; i++) result[i] = number_of(lines[i]);
    return result;
}

// Fills changes and gives how many there are
static int compare(char **old, int old_length, char **new, int new_length, Change *changes) {
    int *a = number_lines(old, old_length), *b = number_lines(new, new_length);
    int width = new_length + 1, length = 0;
    // table[i * width + j] is the length of the longest common part of old from i and new from j
    int *table = need(calloc((size_t)(old_length + 1) * width, sizeof *table));
    for (int i = old_length - 1; i >= 0; i--) {
        int *row = table + i * width, *below = row + width;
        for (int j = new_length - 1; j >= 0; j--) row[j] = a[i] == b[j] ? below[j + 1] + 1 : max(below[j], row[j + 1]);
    }
    int i = 0, j = 0;
    while (i < old_length || j < new_length) {
        if (i < old_length && j < new_length && a[i] == b[j]) {
            changes[length++] = (Change){' ', old[i++]};
            j++;
        } else if (j == new_length || (i < old_length && table[(i + 1) * width + j] >= table[i * width + j + 1])) {
            changes[length++] = (Change){'-', old[i++]};
        } else {
            changes[length++] = (Change){'+', new[j++]};
        }
    }
    free(table);
    free(a);
    free(b);
    return length;
}

static int count(const Change *changes, int start, int end, char sign) {
    int result = 0;
    for (int i = start; i < end; i++) result += changes[i].sign == sign;
    return result;
}

// The next change from a place on, or the length
static int next_change(const Change *changes, int length, int at) {
    while (at < length && changes[at].sign == ' ') at++;
    return at;
}

// Prints each group of changes with the lines around it
static int show(const Change *changes, int length) {
    int groups = 0, old_line = 1, new_line = 1, at = 0;
    int next = next_change(changes, length, 0);
    while (next < length) {
        int start = max(next - CONTEXT, 0), last;
        do {
            last = next;
            next = next_change(changes, length, last + 1);
        } while (next < length && next - last <= 2 * CONTEXT);
        int end = min(last + CONTEXT + 1, length);
        old_line += start - at;
        new_line += start - at;
        int old_count = end - start - count(changes, start, end, '+'), new_count = end - start - count(changes, start, end, '-');
        printf("@@ -%d,%d +%d,%d @@\n", old_line, old_count, new_line, new_count);
        for (int i = start; i < end; i++) printf("%c%s\n", changes[i].sign, changes[i].line);
        old_line += old_count;
        new_line += new_count;
        at = end;
        groups++;
    }
    return groups;
}

int main(int argument_count, char **arguments) {
    FILE *file = argument_count > 1 ? fopen(arguments[1], "rb") : NULL;
    if (!file) return 1;
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    rewind(file);
    char *text = need(malloc(size + 1));
    text[fread(text, 1, size, file)] = 0;
    fclose(file);
    char **lines = need(malloc((size + 1) * sizeof *lines));
    int length = 0, middle = 0;
    for (char *at = text; *at;) {
        size_t line_length = strcspn(at, "\n");
        char *next = at + line_length + (at[line_length] == '\n');
        at[line_length] = 0;
        if (!strcmp(at, "=====")) middle = length;
        lines[length++] = at;
        at = next;
    }
    Change *changes = need(malloc(length * sizeof *changes));
    int change_count = compare(lines, middle, lines + middle + 1, length - middle - 1, changes);
    int groups = show(changes, change_count);
    int added = count(changes, 0, change_count, '+'), removed = count(changes, 0, change_count, '-');
    printf("%d groups, %d lines added, %d removed, %d the same\n", groups, added, removed, change_count - added - removed);
    free(changes);
    free(lines);
    free(text);
    return 0;
}
