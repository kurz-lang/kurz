#include <sqlite3.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>

typedef sqlite3_int64 int64;

static sqlite3 *db;
static char error[256];

static bool fail(const char *format, ...) {
    va_list args;
    va_start(args, format);
    vsnprintf(error, sizeof error, format, args);
    va_end(args);
    return false;
}

static bool run(const char *sql) {
    return sqlite3_exec(db, sql, NULL, NULL, NULL) == SQLITE_OK || fail("%s", sqlite3_errmsg(db));
}

static sqlite3_stmt *prepare(const char *sql) {
    sqlite3_stmt *statement;
    if (sqlite3_prepare_v2(db, sql, -1, &statement, NULL) != SQLITE_OK) {
        fprintf(stderr, "%s\n", sqlite3_errmsg(db));
        exit(1);
    }
    return statement;
}

static bool finish(sqlite3_stmt *statement) {
    sqlite3_step(statement);
    return sqlite3_finalize(statement) == SQLITE_OK || fail("%s", sqlite3_errmsg(db));
}

static int64 open_account(const char *owner) {
    sqlite3_stmt *insert = prepare("INSERT INTO accounts (owner) VALUES (?)");
    sqlite3_bind_text(insert, 1, owner, -1, SQLITE_TRANSIENT);
    return finish(insert) ? sqlite3_last_insert_rowid(db) : 0;
}

static bool post(int64 account, int64 amount, const char *note) {
    sqlite3_stmt *update = prepare("UPDATE accounts SET balance = balance + ? WHERE id = ? RETURNING balance");
    sqlite3_bind_int64(update, 1, amount);
    sqlite3_bind_int64(update, 2, account);
    bool found = sqlite3_step(update) == SQLITE_ROW;
    int64 balance = found ? sqlite3_column_int64(update, 0) : 0;
    if (!finish(update)) return false;
    if (!found) return fail("no account %lld", account);
    if (balance < 0) return fail("not enough money");
    sqlite3_stmt *insert = prepare("INSERT INTO entries VALUES (?, ?, ?)");
    sqlite3_bind_int64(insert, 1, account);
    sqlite3_bind_int64(insert, 2, amount);
    sqlite3_bind_text(insert, 3, note, -1, SQLITE_TRANSIENT);
    return finish(insert);
}

static bool begin(int64 amount) {
    return amount > 0 ? run("BEGIN IMMEDIATE") : fail("amount must be positive");
}

static bool end(bool ok) {
    if (ok && run("COMMIT")) return true;
    sqlite3_exec(db, "ROLLBACK", NULL, NULL, NULL);
    return false;
}

static bool deposit(int64 account, int64 amount) {
    return begin(amount) && end(post(account, amount, "deposit"));
}

static bool withdraw(int64 account, int64 amount) {
    return begin(amount) && end(post(account, -amount, "withdrawal"));
}

static bool transfer(int64 source, int64 target, int64 amount) {
    char to[40], from[40];
    snprintf(to, sizeof to, "to account %lld", target);
    snprintf(from, sizeof from, "from account %lld", source);
    return begin(amount) && end(post(source, -amount, to) && post(target, amount, from));
}

static void report(bool ok) {
    if (!ok) printf("error: %s\n", error);
}

int main(void) {
    if (sqlite3_open("bank.db", &db) != SQLITE_OK ||
        !run("CREATE TABLE IF NOT EXISTS accounts ("
             "id INTEGER PRIMARY KEY, owner TEXT NOT NULL, balance INTEGER NOT NULL DEFAULT 0);"
             "CREATE TABLE IF NOT EXISTS entries ("
             "account INTEGER NOT NULL REFERENCES accounts(id), amount INTEGER NOT NULL, note TEXT NOT NULL);")) {
        fprintf(stderr, "%s\n", sqlite3_errmsg(db));
        return 1;
    }
    int64 ana = open_account("Ana"), bo = open_account("Bo");
    report(deposit(ana, 10000));
    report(withdraw(ana, 2550));
    report(transfer(ana, bo, 3000));
    report(withdraw(bo, 5000));
    report(transfer(ana, 9, 100));
    report(deposit(ana, -500));
    sqlite3_stmt *accounts = prepare("SELECT id, owner, balance FROM accounts ORDER BY id");
    while (sqlite3_step(accounts) == SQLITE_ROW) {
        printf("%s %.2f\n", (const char *)sqlite3_column_text(accounts, 1), sqlite3_column_int64(accounts, 2) / 100.0);
        sqlite3_stmt *entries = prepare("SELECT amount, note FROM entries WHERE account = ? ORDER BY rowid");
        sqlite3_bind_int64(entries, 1, sqlite3_column_int64(accounts, 0));
        while (sqlite3_step(entries) == SQLITE_ROW)
            printf("  %+.2f %s\n", sqlite3_column_int64(entries, 0) / 100.0, (const char *)sqlite3_column_text(entries, 1));
        sqlite3_finalize(entries);
    }
    sqlite3_finalize(accounts);
    sqlite3_close(db);
}
