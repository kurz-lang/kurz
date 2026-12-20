#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char region[64];
    double total;
} Total;

static int by_total(const void *a, const void *b) {
    double x = ((const Total *)a)->total, y = ((const Total *)b)->total;
    return (x < y) - (x > y);
}

int main(void) {
    FILE *file = fopen("sales.csv", "r");
    if (!file) {
        perror("sales.csv");
        return 1;
    }
    Total totals[100];
    int count = 0, units;
    char line[256], region[64];
    double price;
    fgets(line, sizeof line, file);
    while (fgets(line, sizeof line, file)) {
        if (sscanf(line, "%63[^,],%*[^,],%d,%lf", region, &units, &price) != 3) continue;
        int i = 0;
        while (i < count && strcmp(totals[i].region, region)) i++;
        if (i == count) {
            if (count == 100) break;
            strcpy(totals[count].region, region);
            totals[count++].total = 0;
        }
        totals[i].total += units * price;
    }
    fclose(file);
    qsort(totals, count, sizeof *totals, by_total);
    for (int i = 0; i < count; i++) printf("%s %.2f\n", totals[i].region, totals[i].total);
}
