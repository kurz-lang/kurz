// A small Lisp: numbers, true and false, symbols, lists, functions that remember their variables
// Values are never freed: the programs are short, and freeing would need a garbage collector
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct Value Value;
typedef struct Scope Scope;

struct Value {
    enum { NUMBER, BOOL, SYMBOL, EMPTY, PAIR, FUNCTION, BUILT_IN } kind;
    union {
        long long number;
        const char *name; // the same text has the same address
        struct { const Value *first, *rest; };
        struct { const Value *names, *body; Scope *scope; };
        const Value *(*run)(const Value **inputs, int length);
    };
};

// One variable, and those before it
struct Scope {
    const char *name;
    const Value *value;
    Scope *outer;
};

static const Value empty = {EMPTY}, yes = {BOOL, .number = 1}, no = {BOOL};
static const char *QUOTE, *IF, *DEFINE, *LAMBDA;

static void *make(size_t size) {
    static char *block;
    static size_t left;
    if (size > left) {
        left = 1 << 20;
        block = malloc(left);
        if (!block) abort();
    }
    left -= size;
    return block + left;
}

static const Value *new_value(Value value) {
    Value *result = make(sizeof value);
    *result = value;
    return result;
}

static void stop(const char *problem, const char *name) {
    fprintf(stderr, "%s%s\n", name, problem);
    exit(1);
}

static const char *intern(const char *text, size_t length) {
    static struct Name { struct Name *next; char text[]; } *names;
    for (struct Name *n = names; n; n = n->next) {
        if (strlen(n->text) == length && !memcmp(n->text, text, length)) return n->text;
    }
    struct Name *new = malloc(sizeof *new + length + 1);
    if (!new) abort();
    memcpy(new->text, text, length);
    new->text[length] = 0;
    new->next = names;
    names = new;
    return new->text;
}

static const Value *truth(int test) { return test ? &yes : &no; }
static const Value *number(long long n) { return new_value((Value){NUMBER, .number = n}); }
static const Value *pair(const Value *first, const Value *rest) { return new_value((Value){PAIR, .first = first, .rest = rest}); }

static const Value *add(const Value **x, int n) { (void)n; return number(x[0]->number + x[1]->number); }
static const Value *subtract(const Value **x, int n) { (void)n; return number(x[0]->number - x[1]->number); }
static const Value *multiply(const Value **x, int n) { (void)n; return number(x[0]->number * x[1]->number); }
static const Value *divide(const Value **x, int n) { (void)n; return number(x[0]->number / x[1]->number); }
static const Value *mod(const Value **x, int n) { (void)n; return number(x[0]->number % x[1]->number); }
static const Value *less(const Value **x, int n) { (void)n; return truth(x[0]->number < x[1]->number); }
static const Value *equal(const Value **x, int n) { (void)n; return truth(x[0]->number == x[1]->number); }
static const Value *not(const Value **x, int n) { (void)n; return truth(x[0] == &no); }
static const Value *cons(const Value **x, int n) { (void)n; return pair(x[0], x[1]); }
static const Value *first(const Value **x, int n) { (void)n; return x[0]->first; }
static const Value *rest(const Value **x, int n) { (void)n; return x[0]->rest; }
static const Value *is_empty(const Value **x, int n) { (void)n; return truth(x[0]->kind == EMPTY); }

static const Value *list(const Value **x, int n) {
    const Value *result = &empty;
    while (n) result = pair(x[--n], result);
    return result;
}

static const struct { const char *name; const Value *(*run)(const Value **, int); } BUILT_INS[] = {
    {"+", add}, {"-", subtract}, {"*", multiply}, {"/", divide}, {"mod", mod}, {"<", less}, {"=", equal},
    {"not", not}, {"cons", cons}, {"first", first}, {"rest", rest}, {"empty?", is_empty}, {"list", list},
};

static const char *source;

static void skip_spaces(void) {
    while (isspace((unsigned char)*source)) source++;
}

static const Value *parse(void) {
    skip_spaces();
    if (*source == '(') {
        const Value *values[64];
        int length = 0;
        source++;
        for (skip_spaces(); *source != ')'; skip_spaces()) {
            if (!*source || length == 64) stop("this list is not right", "");
            values[length++] = parse();
        }
        source++;
        return list(values, length);
    }
    size_t length = strcspn(source, "() \t\r\n");
    const char *token = intern(source, length);
    source += length;
    if (!strcmp(token, "true")) return &yes;
    if (!strcmp(token, "false")) return &no;
    return isdigit((unsigned char)*token) ? number(atoll(token)) : new_value((Value){SYMBOL, .name = token});
}

static Scope *define(const char *name, const Value *value, Scope *outer) {
    Scope *scope = make(sizeof *scope);
    *scope = (Scope){name, value, outer};
    return scope;
}

static Scope *top; // looked at last, so that functions find what is defined after them

static const Value *look_up(const char *name, const Scope *scope) {
    for (; scope; scope = scope->outer) if (scope->name == name) return scope->value;
    for (scope = top; scope; scope = scope->outer) if (scope->name == name) return scope->value;
    stop(" is not defined", name);
    return NULL;
}

static const Value *evaluate(const Value *code, Scope *scope) {
    for (;;) { // a call in the last place goes round again instead of deeper
        if (code->kind == SYMBOL) return look_up(code->name, scope);
        if (code->kind != PAIR) return code;
        const Value *rest = code->rest;
        const char *name = code->first->kind == SYMBOL ? code->first->name : NULL;
        if (name == QUOTE) return rest->first;
        if (name == IF) {
            code = evaluate(rest->first, scope) != &no ? rest->rest->first : rest->rest->rest->first;
            continue;
        }
        if (name == DEFINE) {
            top = define(rest->first->name, evaluate(rest->rest->first, scope), top);
            return &empty;
        }
        if (name == LAMBDA) return new_value((Value){FUNCTION, .names = rest->first, .body = rest->rest->first, .scope = scope});
        const Value *called = evaluate(code->first, scope), *inputs[16];
        int length = 0;
        for (; rest->kind == PAIR && length < 16; rest = rest->rest) inputs[length++] = evaluate(rest->first, scope);
        if (called->kind == BUILT_IN) return called->run(inputs, length);
        if (called->kind != FUNCTION) stop("this is not a function", "");
        scope = called->scope;
        const Value *names = called->names;
        for (int i = 0; names->kind == PAIR; names = names->rest) scope = define(names->first->name, inputs[i++], scope);
        code = called->body;
    }
}

static void show(const Value *value) {
    if (value->kind == NUMBER) printf("%lld", value->number);
    else if (value->kind == BOOL) printf(value->number ? "true" : "false");
    else if (value->kind == SYMBOL) printf("%s", value->name);
    else {
        putchar('(');
        for (; value->kind == PAIR; value = value->rest) {
            show(value->first);
            if (value->rest->kind == PAIR) putchar(' ');
        }
        putchar(')');
    }
}

int main(int count, char **arguments) {
    FILE *file = count > 1 ? fopen(arguments[1], "r") : NULL;
    if (!file) return 1;
    static char text[1 << 16];
    fread(text, 1, sizeof text - 1, file);
    fclose(file);
    source = text;
    QUOTE = intern("quote", 5), IF = intern("if", 2), DEFINE = intern("define", 6), LAMBDA = intern("lambda", 6);
    for (size_t i = 0; i < sizeof BUILT_INS / sizeof *BUILT_INS; i++) {
        const char *name = BUILT_INS[i].name;
        top = define(intern(name, strlen(name)), new_value((Value){BUILT_IN, .run = BUILT_INS[i].run}), top);
    }
    for (skip_spaces(); *source; skip_spaces()) {
        const Value *code = parse(), *result = evaluate(code, NULL);
        if (code->kind == PAIR && code->first->kind == SYMBOL && code->first->name == DEFINE) continue;
        show(result);
        putchar('\n');
    }
    return 0;
}
