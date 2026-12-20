#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char name[16];
    int count;
} Level;

static int by_name(const void *a, const void *b) {
    return strcmp(((const Level *)a)->name, ((const Level *)b)->name);
}

int main(void) {
    FILE *file = fopen("app.log", "r");
    if (!file) {
        perror("app.log");
        return 1;
    }
    Level levels[16];
    int count = 0, hours[24] = {0}, hour;
    char line[1024], name[16];
    while (fgets(line, sizeof line, file)) {
        if (sscanf(line, "%*s %2d:%*2d:%*2d %15s", &hour, name) != 2 || hour < 0 || hour > 23) continue;
        int i = 0;
        while (i < count && strcmp(levels[i].name, name)) i++;
        if (i == count) {
            if (count == 16) continue;
            strcpy(levels[count].name, name);
            levels[count++].count = 0;
        }
        levels[i].count++;
        if (!strcmp(name, "ERROR")) hours[hour]++;
    }
    fclose(file);
    qsort(levels, count, sizeof *levels, by_name);
    for (int i = 0; i < count; i++) printf("%s %d\n", levels[i].name, levels[i].count);
    for (int i = 0; i < 24; i++)
        if (hours[i]) printf("%02d:00 %d\n", i, hours[i]);
}
