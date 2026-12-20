#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PRODUCTS 5
#define CUSTOMERS 1000
#define CITIES 4

typedef struct {
    const char *name;
    int64_t price;
    int64_t stock;
    int64_t sold;
    int64_t revenue;
} Product;

typedef struct {
    char name[32];
    const char *city;
    int64_t spent;
} Customer;

typedef struct {
    const char *name;
    int64_t total;
} City;

// The next number in a fixed series that looks random
static int64_t next_number(int64_t seed) {
    return seed * 16807 % 2147483647;
}

// Orders of 100.00 or more get 10% off. Prices are in cents.
static int64_t order_total(int64_t price, int64_t amount) {
    int64_t total = price * amount;
    if (total >= 10000) {
        total = total * 90 / 100;
    }
    return total;
}

static double money(int64_t cents) {
    return cents / 100.0;
}

static City *find_city(City *cities, const char *name) {
    for (int i = 0; i < CITIES; i++) {
        if (strcmp(cities[i].name, name) == 0) {
            return &cities[i];
        }
    }
    return NULL;
}

static int by_revenue(const void *a, const void *b) {
    const Product *first = a, *second = b;
    return (second->revenue > first->revenue) - (second->revenue < first->revenue);
}

static int by_spent(const void *a, const void *b) {
    const Customer *first = a, *second = b;
    return (second->spent > first->spent) - (second->spent < first->spent);
}

static int by_name(const void *a, const void *b) {
    const City *first = a, *second = b;
    return strcmp(first->name, second->name);
}

int main(void) {
    Product products[PRODUCTS] = {
        {"Lamp", 2599, 500},
        {"Chair", 4950, 500},
        {"Desk", 12900, 500},
        {"Mug", 799, 500},
        {"Clock", 1825, 500},
    };
    City cities[CITIES] = {{"Lahore", 0}, {"Oslo", 0}, {"Lima", 0}, {"Cairo", 0}};
    static Customer customers[CUSTOMERS];
    for (int i = 0; i < CUSTOMERS; i++) {
        snprintf(customers[i].name, sizeof customers[i].name, "Customer %d", i);
        customers[i].city = cities[i % CITIES].name;
    }
    int64_t refused = 0;
    int64_t seed = 42;

    for (int i = 0; i < 5000000; i++) {
        seed = next_number(seed);
        Customer *customer = &customers[seed % CUSTOMERS];
        seed = next_number(seed);
        Product *product = &products[seed % PRODUCTS];
        seed = next_number(seed);
        int64_t amount = seed % 5 + 1;

        if (product->stock < amount) {
            refused++;
            product->stock += 500;
        } else {
            int64_t total = order_total(product->price, amount);
            product->stock -= amount;
            product->sold += amount;
            product->revenue += total;
            customer->spent += total;
            find_city(cities, customer->city)->total += total;
        }
    }

    printf("Products\n");
    qsort(products, PRODUCTS, sizeof products[0], by_revenue);
    for (int i = 0; i < PRODUCTS; i++) {
        printf("%s: %lld sold, %.2f\n", products[i].name, (long long)products[i].sold, money(products[i].revenue));
    }

    printf("Cities\n");
    qsort(cities, CITIES, sizeof cities[0], by_name);
    for (int i = 0; i < CITIES; i++) {
        printf("%s: %.2f\n", cities[i].name, money(cities[i].total));
    }

    printf("Best customers\n");
    qsort(customers, CUSTOMERS, sizeof customers[0], by_spent);
    for (int i = 0; i < 3; i++) {
        printf("%s from %s: %.2f\n", customers[i].name, customers[i].city, money(customers[i].spent));
    }

    printf("Refused orders: %lld\n", (long long)refused);
    return 0;
}
