// A stock exchange: matches orders by price, then by time, and keeps the traders' accounts
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

enum { ORDERS = 60000, TRADERS = 40, BIG = 1000000 };

typedef struct {
    int trader, price, left;
    bool is_buy;
} Order;

typedef struct {
    long long cash, worth;
    int shares, trades, number;
} Trader;

typedef struct {
    int open, high, low, close, volume;
} Candle;

typedef struct {
    long long items[ORDERS]; // price * BIG + number, where buys use the negative price
    int length;
} Heap;

static Order orders[ORDERS];
static int order_count;
static Heap buys, sells;
static Trader traders[TRADERS];
static int trades, volume, last = 1000;
static Candle candle = {1000, 1000, 1000, 1000, 0};

static int min(int a, int b) { return a < b ? a : b; }
static int max(int a, int b) { return a > b ? a : b; }

static int below(int limit) {
    static long long state = 42;
    state = state * 16807 % 2147483647;
    return (int)(state % limit);
}

static void push(Heap *heap, long long value) {
    int i = heap->length++;
    for (; i > 0 && heap->items[(i - 1) / 2] > value; i = (i - 1) / 2) heap->items[i] = heap->items[(i - 1) / 2];
    heap->items[i] = value;
}

static void pop(Heap *heap) {
    long long value = heap->items[--heap->length];
    int i = 0;
    for (int child; (child = i * 2 + 1) < heap->length; i = child) {
        if (child + 1 < heap->length && heap->items[child + 1] < heap->items[child]) child++;
        if (heap->items[child] >= value) break;
        heap->items[i] = heap->items[child];
    }
    heap->items[i] = value;
}

// The best order that is still open, or NULL
static Order *best(Heap *heap) {
    while (heap->length) {
        Order *order = &orders[heap->items[0] % BIG];
        if (order->left > 0) return order;
        pop(heap);
    }
    return NULL;
}

static void change(Order *order, int amount, int price) {
    Trader *account = &traders[order->trader];
    int shares = order->is_buy ? amount : -amount;
    order->left -= amount;
    account->cash -= (long long)shares * price;
    account->shares += shares;
    account->trades++;
}

static void trade(Order *order, Order *other) {
    int amount = min(order->left, other->left), price = other->price;
    change(order, amount, price);
    change(other, amount, price);
    trades++;
    volume += amount;
    last = price;
    candle.high = max(candle.high, price);
    candle.low = min(candle.low, price);
    candle.close = price;
    candle.volume += amount;
}

static Order *add_order(Order new) {
    long long number = order_count++;
    Order *order = &orders[number], *other;
    *order = new;
    while (order->left > 0 && (other = best(order->is_buy ? &sells : &buys))) {
        if (order->is_buy ? order->price < other->price : order->price > other->price) break;
        trade(order, other);
    }
    if (order->left > 0) {
        if (order->is_buy) push(&buys, (long long)(BIG - order->price) * BIG + number);
        else push(&sells, (long long)order->price * BIG + number);
    }
    return order;
}

static int by_worth(const void *a, const void *b) {
    const Trader *x = a, *y = b;
    return x->worth != y->worth ? (x->worth < y->worth) - (x->worth > y->worth) : x->number - y->number;
}

int main(void) {
    int cancelled = 0;
    puts("  open  high   low close  volume");
    for (int i = 1; i <= ORDERS; i++) {
        int kind = below(10);
        if (kind == 0 && order_count) {
            Order *order = &orders[below(order_count)];
            if (order->left > 0) {
                order->left = 0;
                cancelled++;
            }
        } else {
            bool is_buy = below(2) == 0;
            int price = last + below(41) - 20;
            if (kind == 1) price = is_buy ? BIG - 1 : 1; // at any price
            int trader = below(TRADERS);
            Order *order = add_order((Order){trader, max(price, 1), below(100) + 1, is_buy});
            if (kind == 1) order->left = 0;
        }
        if (i % 5000 == 0) {
            printf("%6d%6d%6d%6d%8d\n", candle.open, candle.high, candle.low, candle.close, candle.volume);
            candle = (Candle){candle.close, candle.close, candle.close, candle.close, 0};
        }
    }
    printf("%d trades, %d shares, %d cancelled\n", trades, volume, cancelled);
    Order *buy = best(&buys), *sell = best(&sells);
    if (buy && sell) printf("best buy %d, best sell %d, last %d\n", buy->price, sell->price, last);
    long long total = 0;
    for (int i = 0; i < TRADERS; i++) {
        traders[i].number = i;
        traders[i].worth = traders[i].cash + (long long)traders[i].shares * last;
        total += traders[i].worth;
    }
    qsort(traders, TRADERS, sizeof *traders, by_worth);
    for (int i = 0; i < 5; i++) {
        Trader *t = &traders[i];
        printf("trader %2d: %9lld, %6d shares, %5d trades\n", t->number, t->worth, t->shares, t->trades);
    }
    printf("total %lld\n", total);
    return 0;
}
