#include <math.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define COLUMNS 4
#define GROUPS 16

static char SETTINGS[] =
    "; what the columns of the file must hold\n"
    "[report]\ntitle = Orders of the week\ngroup = city\nsum = total\n\n"
    "[column id]\ntype = int\nmin = 1\n\n"
    "[column city]\ntype = text\nrequired = yes\n\n"
    "[column item]\ntype = text\n\n"
    "[column total]\ntype = decimal\nmin = 0\nmax = 500\n";
static const char DATA[] =
    "id,city,item,total\n1,Oslo,\"Lamp, small\",19.90\n2,Lima,Desk,120\nx3,Oslo,Chair,45.5\n4,,Pen,0.50\n"
    "5,Lima,\"The \"\"big\"\" one\",700\n6,Oslo,Cup,-3\n7,Rome,Map\n8,Oslo,Radio,60.25\n";

typedef struct {
    char name[32], type[16];
    bool required;
    double low, high;
} Column;

typedef struct {
    char title[64], group[32], sum[32];
    Column columns[COLUMNS];
    int count;
} Settings;

typedef struct {
    char **items;
    int count, room;
} List;

typedef struct {
    char *values[COLUMNS];
} Row;

typedef struct {
    Row *rows;
    int count, room;
    char *names[COLUMNS];
    List problems;
} Result;

static void add(List *list, const char *text) {
    if (list->count == list->room) {
        list->room = list->room ? list->room * 2 : 16;
        list->items = realloc(list->items, list->room * sizeof(char *));
    }
    list->items[list->count++] = strdup(text);
}

static Settings read_settings(char *text) {
    Settings settings = {0};
    Column *column = NULL;
    for (char *line = strtok(text, "\n"); line; line = strtok(NULL, "\n")) {
        char name[32], value[64];
        if (sscanf(line, "[column %31[^]]", name) == 1) {
            column = &settings.columns[settings.count++];
            *column = (Column){.low = -INFINITY, .high = INFINITY};
            strcpy(column->name, name);
        } else if (line[0] != ';' && sscanf(line, "%31s = %63[^\n]", name, value) == 2) {
            if (strcmp(name, "title") == 0) strcpy(settings.title, value);
            else if (strcmp(name, "group") == 0) snprintf(settings.group, sizeof settings.group, "%s", value);
            else if (strcmp(name, "sum") == 0) snprintf(settings.sum, sizeof settings.sum, "%s", value);
            else if (strcmp(name, "type") == 0) snprintf(column->type, sizeof column->type, "%s", value);
            else if (strcmp(name, "required") == 0) column->required = strcmp(value, "yes") == 0;
            else if (strcmp(name, "min") == 0) column->low = atof(value);
            else if (strcmp(name, "max") == 0) column->high = atof(value);
        }
    }
    return settings;
}

// Splits a line in place; a value in quotes can hold commas, and "" for a quote. Gives how many values there are
static int split_row(char *line, char **values) {
    int count = 0;
    bool quoted = false;
    char *to = line, *start = line;
    for (char *at = line;; at++) {
        if (*at == '"' && quoted && at[1] == '"') *to++ = *at++;
        else if (*at == '"') quoted = !quoted;
        else if (!*at || (*at == ',' && !quoted)) {
            bool last = !*at;
            *to++ = 0;
            if (count < COLUMNS) values[count] = start;
            count++;
            start = to;
            if (last) return count;
        } else *to++ = *at;
    }
}

// Writes what is wrong with a value, and gives whether there was something
static bool problem_with(const Column *column, const char *value, char *out) {
    const char *name = column->name;
    char *end;
    if (!*value) {
        if (column->required) sprintf(out, "%s is empty", name);
        return column->required;
    }
    if (strcmp(column->type, "text") == 0) return false;
    bool whole = strcmp(column->type, "int") == 0;
    double number = whole ? strtoll(value, &end, 10) : strtod(value, &end);
    if (*end) sprintf(out, "%s is not %s: %.40s", name, whole ? "a whole number" : "a number", value);
    else if (number < column->low) sprintf(out, "%s is below %g: %.40s", name, column->low, value);
    else if (number > column->high) sprintf(out, "%s is above %g: %.40s", name, column->high, value);
    else return false;
    return true;
}

static const Column *find_column(const Settings *settings, const char *name) {
    for (int i = 0; i < settings->count; i++)
        if (strcmp(settings->columns[i].name, name) == 0) return &settings->columns[i];
    return NULL;
}

// Keeps parts of the text
static Result check(char *text, const Settings *settings) {
    Result result = {0};
    const Column *columns[COLUMNS];
    int names = 0, number = 0;
    for (char *line = text, *next; *line; line = next) {
        next = line + strcspn(line, "\n");
        if (*next) *next++ = 0;
        number++;
        char *values[COLUMNS], problem[512], all[512] = "";
        int count = split_row(line, values);
        if (number == 1) {
            names = count;
            for (int i = 0; i < names; i++) {
                result.names[i] = values[i];
                columns[i] = find_column(settings, values[i]);
            }
            continue;
        }
        if (count != names) {
            sprintf(problem, "line %d: %d values instead of %d", number, count, names);
            add(&result.problems, problem);
            continue;
        }
        int used = 0;
        for (int i = 0; i < names; i++)
            if (problem_with(columns[i], values[i], problem)) used += sprintf(all + used, "%s%s", used ? "; " : "", problem);
        if (used) {
            snprintf(problem, sizeof problem, "line %d: %.480s", number, all);
            add(&result.problems, problem);
            continue;
        }
        if (result.count == result.room) {
            result.room = result.room ? result.room * 2 : 16;
            result.rows = realloc(result.rows, result.room * sizeof(Row));
        }
        memcpy(result.rows[result.count++].values, values, sizeof values);
    }
    return result;
}

static int position(const Result *result, const char *name) {
    int i = 0;
    while (strcmp(result->names[i], name) != 0) i++;
    return i;
}

typedef struct {
    const char *name;
    int count;
    double sum;
} Group;

static int by_name(const void *a, const void *b) {
    return strcmp(((const Group *)a)->name, ((const Group *)b)->name);
}

static void report(const Result *result, const Settings *settings) {
    Group groups[GROUPS];
    int count = 0, group = position(result, settings->group), sum = position(result, settings->sum);
    puts(settings->title);
    for (const char *c = settings->title; *c; c++) putchar('-');
    putchar('\n');
    for (int i = 0; i < result->count; i++) {
        const char *name = result->rows[i].values[group];
        int g = 0;
        while (g < count && strcmp(groups[g].name, name) != 0) g++;
        if (g == count) groups[count++] = (Group){name, 0, 0};
        groups[g].count++;
        groups[g].sum += atof(result->rows[i].values[sum]);
    }
    qsort(groups, count, sizeof(Group), by_name);
    for (int g = 0; g < count; g++) printf("%-8s%6d%14.2f\n", groups[g].name, groups[g].count, groups[g].sum);
}

static long state = 9;

static int below(int limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

int main(void) {
    static const char *CITIES[] = {"Oslo", "Lima", "Rome", "Bonn", ""};
    Settings settings = read_settings(SETTINGS);
    Result result = check(strdup(DATA), &settings);
    report(&result, &settings);
    for (int i = 0; i < result.problems.count; i++) puts(result.problems.items[i]);
    int item = position(&result, "item");
    printf("items: ");
    for (int i = 0; i < result.count; i++) printf("%s%s", i ? " / " : "", result.rows[i].values[item]);
    printf("\n");

    char *text = malloc(60001 * 48), *to = text;
    to += sprintf(to, "id,city,item,total\n");
    for (int i = 1; i <= 60000; i++) {
        const char *city = CITIES[below(5)];
        int thing = below(100);
        to += sprintf(to, "%d,%s,\"Thing \"\"%d\"\", new\",%d.25\n", i, city, thing, below(60000) / 100);
    }
    result = check(text, &settings);
    report(&result, &settings);
    printf("%d good rows, %d problems, the last one: %s\n", result.count, result.problems.count, result.problems.items[result.problems.count - 1]);
}
