#include <ctype.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { ROWS = 200, COLUMNS = 26, BUCKETS = 16384 };

typedef enum { NEW, BUSY, BAD, DONE } State;

typedef struct Cell {
    char name[8];
    char formula[48];
    State state;
    long long value;
    struct Cell *next;
} Cell;

typedef struct {
    Cell *buckets[BUCKETS];
    Cell *order[ROWS * COLUMNS];
    int size;
} Sheet;

typedef struct {
    Sheet *sheet;
    const char *pos;
    bool bad;
} Parser;

long long parse_sum(Parser *p);

unsigned hash(const char *name) {
    unsigned h = 2166136261u;
    for (; *name; name++) h = (h ^ (unsigned char)*name) * 16777619u;
    return h % BUCKETS;
}

Cell *find(Sheet *sheet, const char *name) {
    Cell *cell = sheet->buckets[hash(name)];
    while (cell && strcmp(cell->name, name) != 0) cell = cell->next;
    return cell;
}

void set(Sheet *sheet, const char *name, const char *formula) {
    Cell *cell = find(sheet, name);
    if (!cell) {
        cell = calloc(1, sizeof(Cell));
        strcpy(cell->name, name);
        unsigned bucket = hash(name);
        cell->next = sheet->buckets[bucket];
        sheet->buckets[bucket] = cell;
        sheet->order[sheet->size++] = cell;
    }
    strcpy(cell->formula, formula);
    cell->state = NEW;
}

void clear(Sheet *sheet) {
    for (int i = 0; i < sheet->size; i++) sheet->order[i]->state = NEW;
}

Cell *get(Sheet *sheet, const char *name) {
    Cell *cell = find(sheet, name);
    if (cell->state == NEW) {
        cell->state = BUSY;
        Parser parser = {sheet, cell->formula, false};
        cell->value = parse_sum(&parser);
        cell->state = parser.bad ? BAD : DONE;
    } else if (cell->state == BUSY) {
        cell->state = BAD;
    }
    return cell;
}

void parse_word(Parser *p, char *word) {
    while (isalnum((unsigned char)*p->pos)) *word++ = *p->pos++;
    *word = '\0';
}

long long read_cell(Parser *p, const char *name) {
    Cell *cell = get(p->sheet, name);
    if (cell->state == BAD) p->bad = true;
    return cell->value;
}

long long parse_call(Parser *p, const char *function) {
    char first[8], last[8];
    parse_word(p, first);
    p->pos++;
    parse_word(p, last);
    p->pos++;
    long long result = 0;
    bool started = false;
    for (char column = first[0]; column <= last[0]; column++) {
        for (int row = atoi(first + 1); row <= atoi(last + 1); row++) {
            char name[16];
            snprintf(name, sizeof name, "%c%d", column, row);
            long long value = read_cell(p, name);
            if (!started) {
                result = value;
            } else if (strcmp(function, "SUM") == 0) {
                result += value;
            } else if (strcmp(function, "MAX") == 0) {
                if (value > result) result = value;
            } else if (value < result) {
                result = value;
            }
            started = true;
        }
    }
    return result;
}

long long parse_atom(Parser *p) {
    if (*p->pos == '(') {
        p->pos++;
        long long value = parse_sum(p);
        p->pos++;
        return value;
    }
    char word[24];
    parse_word(p, word);
    if (isdigit((unsigned char)word[0])) return atoll(word);
    if (*p->pos == '(') {
        p->pos++;
        return parse_call(p, word);
    }
    return read_cell(p, word);
}

long long parse_product(Parser *p) {
    long long total = parse_atom(p);
    while (*p->pos == '*') {
        p->pos++;
        total *= parse_atom(p);
    }
    return total;
}

long long parse_sum(Parser *p) {
    long long total = parse_product(p);
    while (*p->pos == '+' || *p->pos == '-') {
        char sign = *p->pos++;
        long long value = parse_product(p);
        total += sign == '+' ? value : -value;
    }
    return total;
}

void make_formula(int column, int row, char *out, size_t size) {
    char before = 'A' + column - 1;
    int kind = (column + row) % 4;
    if (column == 0) {
        snprintf(out, size, "%d", row * 37 % 101);
    } else if (kind == 0 && row > 1) {
        snprintf(out, size, "%c%d+%c%d", before, row, before, row - 1);
    } else if (kind == 1) {
        snprintf(out, size, "MAX(A%d:%c%d)-MIN(A%d:%c%d)+%d", row, before, row, row, before, row, column);
    } else if (kind == 2) {
        snprintf(out, size, "SUM(A1:A%d)-%c%d", row, before, row);
    } else {
        snprintf(out, size, "(%c%d+3)*2-A%d", before, row, row);
    }
}

int main(void) {
    static Sheet sheet;
    char name[16], formula[48];
    for (int column = 0; column < COLUMNS; column++) {
        for (int row = 1; row <= ROWS; row++) {
            snprintf(name, sizeof name, "%c%d", 'A' + column, row);
            make_formula(column, row, formula, sizeof formula);
            set(&sheet, name, formula);
        }
    }
    set(&sheet, "X9", "Y9+1");
    set(&sheet, "Y9", "X9*2");
    long long checksum = 0, total = 0;
    int errors = 0;
    for (int round = 0; round < 30; round++) {
        snprintf(formula, sizeof formula, "%d", round * 10);
        set(&sheet, "A1", formula);
        clear(&sheet);
        total = 0;
        errors = 0;
        for (int i = 0; i < sheet.size; i++) {
            Cell *cell = get(&sheet, sheet.order[i]->name);
            if (cell->state == BAD) {
                errors++;
            } else {
                total += cell->value;
            }
        }
        checksum = (checksum * 31 + llabs(total)) % 1000007;
    }
    printf("last total %lld\n", total);
    printf("errors %d\n", errors);
    printf("checksum %lld\n", checksum);
    const char *names[] = {"A1", "E7", "M100", "Z200", "X9", "Z9"};
    for (int i = 0; i < 6; i++) {
        Cell *cell = get(&sheet, names[i]);
        if (cell->state == BAD) {
            printf("%s CYCLE\n", names[i]);
        } else {
            printf("%s %lld\n", names[i], cell->value);
        }
    }
}
