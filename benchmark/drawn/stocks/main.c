#include <stdio.h>
#include <stdlib.h>

#define STOCKS 6
#define DAYS 60000
#define WIDTH 60

typedef struct {
    int bought, sold;
    long profit;
} Trade;

typedef struct {
    const char *name;
    long prices[DAYS];
    Trade *trades;
    int count;
    long profit;
} Stock;

static Stock stocks[STOCKS] = {{"AMBR"}, {"BOLT"}, {"CRUX"}, {"DUNE"}, {"ECHO"}, {"FLUX"}};

static long state = 17;

static long below(long limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

static long min(long a, long b) { return a < b ? a : b; }
static long max(long a, long b) { return a > b ? a : b; }

static void make_prices(long *prices) {
    long price = 5000 + below(5000);
    for (int i = 0; i < DAYS; i++) {
        price = max(100, price + below(201) - 100);
        prices[i] = price;
    }
}

// The average of the last days, for each day; 0 while there are too few
static void averages(const long *prices, int days, long *result) {
    long total = 0;
    for (int i = 0; i < DAYS; i++) {
        total += prices[i];
        if (i >= days) total -= prices[i - days];
        result[i] = i >= days - 1 ? total / days : 0;
    }
}

// Buys when the short average goes above the long one, and sells when it falls below
static void trade(Stock *stock, const long *fast, const long *slow) {
    int bought = -1, room = 0;
    for (int i = 1; i < DAYS; i++) {
        if (!slow[i - 1]) continue;
        if (bought < 0 && fast[i - 1] <= slow[i - 1] && fast[i] > slow[i]) {
            bought = i;
        } else if (bought >= 0 && fast[i] < slow[i]) {
            if (stock->count == room) {
                room = room ? room * 2 : 64;
                stock->trades = realloc(stock->trades, room * sizeof(Trade));
            }
            stock->trades[stock->count++] = (Trade){bought, i, stock->prices[i] - stock->prices[bought]};
            bought = -1;
        }
    }
}

// The largest fall from a high, in thousandths
static long largest_fall(const long *prices) {
    long high = 0, fall = 0;
    for (int i = 0; i < DAYS; i++) {
        high = max(high, prices[i]);
        fall = max(fall, (high - prices[i]) * 1000 / high);
    }
    return fall;
}

static char *money(char *out, long cents) {
    sprintf(out, "%s%ld.%02ld", cents < 0 ? "-" : "", labs(cents) / 100, labs(cents) % 100);
    return out;
}

static void find_range(const long *numbers, int count, long *low, long *high) {
    *low = *high = numbers[0];
    for (int i = 1; i < count; i++) {
        *low = min(*low, numbers[i]);
        *high = max(*high, numbers[i]);
    }
}

static void show_sparkline(const Stock *stock) {
    long points[WIDTH], low, high;
    int step = DAYS / WIDTH;
    for (int i = 0; i < WIDTH; i++) find_range(&stock->prices[i * step], step, &low, &points[i]);
    find_range(points, WIDTH, &low, &high);
    printf("%s ", stock->name);
    for (int i = 0; i < WIDTH; i++) putchar("_.-=*#"[(points[i] - low) * 5 / max(1, high - low)]);
    printf("\n");
}

int main(void) {
    static long fast[DAYS], slow[DAYS], index[DAYS];
    char a[24], b[24], c[24], d[24], e[24];
    for (int s = 0; s < STOCKS; s++) make_prices(stocks[s].prices);
    printf("%-7s%9s%9s%9s%9s%8s%8s%6s%11s\n", "stock", "first", "last", "low", "high", "fall", "trades", "won", "profit");
    Stock *top = &stocks[0];
    for (int s = 0; s < STOCKS; s++) {
        Stock *stock = &stocks[s];
        averages(stock->prices, 20, fast);
        averages(stock->prices, 50, slow);
        trade(stock, fast, slow);
        int won = 0;
        for (int i = 0; i < stock->count; i++) {
            won += stock->trades[i].profit > 0;
            stock->profit += stock->trades[i].profit;
        }
        if (stock->profit > top->profit) top = stock;
        long low, high, fall = largest_fall(stock->prices);
        find_range(stock->prices, DAYS, &low, &high);
        char percent[16];
        sprintf(percent, "%ld.%ld%%", fall / 10, fall % 10);
        printf("%-7s%9s%9s%9s%9s%8s%8d%5d%%%11s\n", stock->name, money(a, stock->prices[0]), money(b, stock->prices[DAYS - 1]), money(c, low),
               money(d, high), percent, stock->count, won * 100 / stock->count, money(e, stock->profit));
    }
    for (int s = 0; s < STOCKS; s++) show_sparkline(&stocks[s]);
    const Trade *best = &top->trades[0];
    for (int i = 1; i < top->count; i++)
        if (top->trades[i].profit > best->profit) best = &top->trades[i];
    printf("best: %s, with %s from day %d to %d\n", top->name, money(a, best->profit), best->bought, best->sold);
    for (int i = 0; i < DAYS; i++) {
        long sum = 0;
        for (int s = 0; s < STOCKS; s++) sum += stocks[s].prices[i];
        index[i] = sum / STOCKS;
    }
    printf("index: %s to %s, largest fall %ld%%\n", money(a, index[0]), money(b, index[DAYS - 1]), largest_fall(index) / 10);
}
