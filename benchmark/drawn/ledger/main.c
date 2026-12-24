#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ACCOUNTS 40
#define DAILY_LIMIT 90000

typedef struct {
    int day;
    char text[16];
    long amount, balance;
} Move;

typedef struct {
    char name[8];
    long overdraft, balance, sent_today;
    int last_day, count, room;
    Move *moves;
} Account;

static Account accounts[ACCOUNTS];

static long state = 7;

static long below(long limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

static Account *find(const char *name) {
    for (int i = 0; i < ACCOUNTS; i++)
        if (strcmp(accounts[i].name, name) == 0) return &accounts[i];
    return NULL;
}

static void add_move(Account *account, int day, const char *way, const char *other, long amount) {
    if (account->count == account->room) {
        account->room = account->room ? account->room * 2 : 16;
        account->moves = realloc(account->moves, account->room * sizeof(Move));
    }
    Move *move = &account->moves[account->count++];
    move->day = day;
    snprintf(move->text, sizeof move->text, "%s %s", way, other);
    move->amount = amount;
    move->balance = account->balance;
}

// Gives why it was refused, or NULL
static const char *transfer(int day, const char *source, const char *target, long amount) {
    Account *a = find(source), *b = find(target);
    if (!a || !b) return "unknown account";
    if (a == b) return "same account";
    if (a->balance - amount < -a->overdraft) return "not enough money";
    if (a->last_day != day) {
        a->last_day = day;
        a->sent_today = 0;
    }
    if (a->sent_today + amount > DAILY_LIMIT) return "daily limit";
    a->sent_today += amount;
    a->balance -= amount;
    b->balance += amount;
    add_move(a, day, "to", target, -amount);
    add_move(b, day, "from", source, amount);
    return NULL;
}

static char *money(char *out, long cents) {
    sprintf(out, "%s%ld.%02ld", cents < 0 ? "-" : "", labs(cents) / 100, labs(cents) % 100);
    return out;
}

static void statement(const Account *account, int count) {
    char a[24], b[24];
    printf("Statement for %s\n", account->name);
    for (int i = account->count - count; i < account->count; i++) {
        const Move *move = &account->moves[i];
        printf("  day %-4d%-12s%10s%12s\n", move->day, move->text, money(a, move->amount), money(b, move->balance));
    }
    long received = 0, sent = 0;
    for (int i = 0; i < account->count; i++) {
        long amount = account->moves[i].amount;
        if (amount > 0) received += amount;
        else sent -= amount;
    }
    printf("  %d moves, received %s, sent %s\n", account->count, money(a, received), money(b, sent));
}

static long total(void) {
    long sum = 0;
    for (int i = 0; i < ACCOUNTS; i++) sum += accounts[i].balance;
    return sum;
}

static int richer(const void *a, const void *b) {
    const Account *x = a, *y = b;
    if (x->balance != y->balance) return x->balance < y->balance ? 1 : -1;
    return strcmp(x->name, y->name);
}

int main(void) {
    static const char *reasons[] = {"daily limit", "not enough money", "same account", "unknown account"};
    int refused[4] = {0}, done = 0;
    for (int i = 0; i < ACCOUNTS; i++) {
        sprintf(accounts[i].name, "acc%d", i);
        accounts[i].overdraft = below(5) * 10000;
        accounts[i].balance = 50000 + below(100000);
    }
    long start = total();
    for (int i = 0; i < 200000; i++) {
        char source[8], target[8];
        sprintf(source, "acc%ld", below(41));
        sprintf(target, "acc%ld", below(40));
        const char *problem = transfer(i / 400 + 1, source, target, below(30000) + 1);
        if (!problem) done++;
        else
            for (int r = 0; r < 4; r++) refused[r] += strcmp(problem, reasons[r]) == 0;
    }
    printf("%d transfers done\n", done);
    for (int r = 0; r < 4; r++)
        if (refused[r]) printf("%6d refused: %s\n", refused[r], reasons[r]);
    statement(find("acc7"), 5);
    statement(find("acc12"), 3);
    qsort(accounts, ACCOUNTS, sizeof(Account), richer);
    printf("richest: ");
    for (int i = 0; i < 3; i++) {
        char out[24];
        printf("%s%s %s", i ? ", " : "", accounts[i].name, money(out, accounts[i].balance));
    }
    printf("\nmoney is %s\n", total() == start ? "all there" : "lost");
}
