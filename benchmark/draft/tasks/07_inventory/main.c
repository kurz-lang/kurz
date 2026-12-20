#include <stdio.h>
#include <string.h>

#define MAX_ITEMS 100

typedef struct {
    const char *name;
    int amount;
} Item;

typedef struct {
    Item items[MAX_ITEMS];
    int count;
} Inventory;

static Item *find(Inventory *inv, const char *name) {
    for (int i = 0; i < inv->count; i++)
        if (!strcmp(inv->items[i].name, name)) return &inv->items[i];
    return NULL;
}

static int add(Inventory *inv, const char *name, int amount) {
    Item *item = find(inv, name);
    if (item) {
        item->amount += amount;
        return 1;
    }
    if (inv->count == MAX_ITEMS) return 0;
    inv->items[inv->count++] = (Item){name, amount};
    return 1;
}

static int take(Inventory *inv, const char *name, int amount, char *error, size_t size) {
    Item *item = find(inv, name);
    if (!item) {
        snprintf(error, size, "unknown item: %s", name);
        return 0;
    }
    if (item->amount < amount) {
        snprintf(error, size, "not enough %s: have %d, need %d", name, item->amount, amount);
        return 0;
    }
    item->amount -= amount;
    return 1;
}

int main(void) {
    Inventory shop = {0};
    add(&shop, "apple", 5);
    add(&shop, "pear", 2);
    Item removals[] = {{"apple", 3}, {"pear", 5}, {"kiwi", 1}};
    char error[128];
    for (int i = 0; i < 3; i++)
        if (!take(&shop, removals[i].name, removals[i].amount, error, sizeof error))
            printf("error: %s\n", error);
    for (int i = 0; i < shop.count; i++)
        printf("%s %d\n", shop.items[i].name, shop.items[i].amount);
}
