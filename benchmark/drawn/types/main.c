#include <ctype.h>
#include <setjmp.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MOST 32
#define LONGEST 24

static const char *SOURCE[] = {
    "fn add(a: int, b: int): int = a + b",
    "fn is_big(n: int): bool = n > 100",
    "fn pick(yes: bool, a: text, b: text): text = if yes then a else b",
    "let total = add(3, 4 * 5) - 1",
    "let name = pick(is_big(total), \"big\", \"small\")",
    "let bad = total + name",
    "let worse = add(1)",
    "let list = [1, 2, total]",
    "let first = list[0] + 1",
    "let mixed = [1, \"two\"]",
    "let odd = if total then 1 else 2",
    "let both = if is_big(3) and not (total == 4) then list else [5]",
    "let label = \"n\" + \"m\"",
    "fn twice(n: int): text = n * 2",
    "let lost = missing + 1",
    "let same = [is_big(1)] == [true]",
    "let deep = [[1], [2, 3]][1][0] * 2",
    "let end = )",
};
#define LINES (int)(sizeof SOURCE / sizeof *SOURCE)

static const char *LEVELS[5][6] = {{"or"}, {"and"}, {"==", "<", ">", "<=", ">="}, {"+", "-"}, {"*", "/"}};

typedef char Text[LONGEST];

typedef enum { KNOWN, NAME, NOT, LIST, INDEX, IF, CALL, BINARY } Kind;

typedef struct Node {
    Kind kind;
    Text text;    // the type, the name or the sign
    int count;
    struct Node *parts[8];
} Node;

typedef struct {
    Text name, type;
} Known;

typedef struct {
    Known items[MOST];
    int count;
} Names;

typedef struct {
    Text name, inputs[8], result;
    int count;
} Function;

typedef struct {
    Names names;
    Function functions[MOST];
    int count;
} Checker;

static jmp_buf stop;
static char problem[128];
static Text tokens[64];
static int pos, node_count;
static Node nodes[128];

static _Noreturn void mistake(const char *form, ...) {
    va_list values;
    va_start(values, form);
    vsnprintf(problem, sizeof problem, form, values);
    va_end(values);
    longjmp(stop, 1);
}

static void read_tokens(const char *line) {
    int count = 0;
    pos = node_count = 0;
    while (*line) {
        const char *end = line + 1;
        if (*line == ' ') {
            line++;
            continue;
        }
        if (isalnum((unsigned char)*line)) while (isalnum((unsigned char)*end) || *end == '_') end++;
        else if (*line == '"') end = strchr(end, '"') + 1;
        else if (strchr("=<>", *line) && *end == '=') end++;
        snprintf(tokens[count++], LONGEST, "%.*s", (int)(end - line), line);
        line = end;
    }
    tokens[count][0] = 0;
}

static bool same(const char *a, const char *b) { return strcmp(a, b) == 0; }
static const char *take(void) { return tokens[pos++]; }
static bool next_is(const char *token) { return same(tokens[pos], token); }

static void expect(const char *wanted) {
    const char *found = take();
    if (!same(found, wanted)) mistake("expected %s, found %s", wanted, *found ? found : "the end");
}

static void read_type(char *out) {
    const char *name = take();
    if (same(name, "[")) {
        Text inner;
        read_type(inner);
        expect("]");
        snprintf(out, LONGEST, "[%.20s]", inner);
        return;
    }
    if (!same(name, "int") && !same(name, "bool") && !same(name, "text")) mistake("unknown type %s", name);
    strcpy(out, name);
}

static Node *make(Kind kind, const char *text) {
    Node *node = &nodes[node_count++];
    node->kind = kind;
    node->count = 0;
    strcpy(node->text, text);
    return node;
}

static void add(Node *node, Node *part) { node->parts[node->count++] = part; }

static Node *binary(int level);

static Node *expression(void) {
    if (!next_is("if")) return binary(0);
    take();
    Node *node = make(IF, "");
    add(node, expression());
    expect("then");
    add(node, expression());
    expect("else");
    add(node, expression());
    return node;
}

static Node *many(Node *node, const char *end) {
    while (!next_is(end)) {
        if (node->count) expect(",");
        add(node, expression());
    }
    take();
    return node;
}

static Node *after(Node *value) {
    while (next_is("[")) {
        take();
        Node *node = make(INDEX, "");
        add(node, value);
        add(node, expression());
        expect("]");
        value = node;
    }
    return value;
}

static Node *value(void) {
    const char *token = take();
    if (isdigit((unsigned char)*token)) return make(KNOWN, "int");
    if (*token == '"') return make(KNOWN, "text");
    if (same(token, "true") || same(token, "false")) return make(KNOWN, "bool");
    if (same(token, "not")) {
        Node *node = make(NOT, "");
        add(node, after(value()));
        return node;
    }
    if (same(token, "[")) return many(make(LIST, ""), "]");
    if (same(token, "(")) {
        Node *inner = expression();
        expect(")");
        return inner;
    }
    if (!islower((unsigned char)*token)) mistake("expected a value, found %s", *token ? token : "the end");
    if (!next_is("(")) return make(NAME, token);
    take();
    return many(make(CALL, token), ")");
}

static bool is_sign(int level) {
    for (const char **sign = LEVELS[level]; *sign; sign++)
        if (next_is(*sign)) return true;
    return false;
}

static Node *binary(int level) {
    if (level == 5) return after(value());
    Node *left = binary(level + 1);
    while (is_sign(level)) {
        Node *node = make(BINARY, take());
        add(node, left);
        add(node, binary(level + 1));
        left = node;
    }
    return left;
}

static const char *look_up(const Names *names, const char *name) {
    for (int i = names->count - 1; i >= 0; i--)
        if (same(names->items[i].name, name)) return names->items[i].type;
    return NULL;
}

static void set(Names *names, const char *name, const char *type) {
    Known *known = &names->items[names->count++];
    strcpy(known->name, name);
    strcpy(known->type, type);
}

static void type_of(const Checker *checker, const Node *node, const Names *names, char *out);

static void want(const Checker *checker, const Node *node, const char *wanted, const char *place, const Names *names) {
    Text found;
    type_of(checker, node, names, found);
    if (!same(found, wanted)) mistake("%s must be %s, not %s", place, wanted, found);
}

static const Function *find_function(const Checker *checker, const char *name) {
    for (int i = checker->count - 1; i >= 0; i--)
        if (same(checker->functions[i].name, name)) return &checker->functions[i];
    mistake("unknown function %s", name);
}

static void type_of(const Checker *checker, const Node *node, const Names *names, char *out) {
    Node *const *parts = node->parts;
    Text type;
    char place[64];
    switch (node->kind) {
    case KNOWN:
        strcpy(out, node->text);
        break;
    case NAME: {
        const char *found = look_up(names, node->text);
        if (!found) mistake("unknown name %s", node->text);
        strcpy(out, found);
        break;
    }
    case NOT:
        want(checker, parts[0], "bool", "what follows not", names);
        strcpy(out, "bool");
        break;
    case LIST:
        if (!node->count) mistake("an empty list has no type");
        type_of(checker, parts[0], names, type);
        for (int i = 1; i < node->count; i++) want(checker, parts[i], type, "every item", names);
        snprintf(out, LONGEST, "[%.20s]", type);
        break;
    case INDEX:
        type_of(checker, parts[0], names, type);
        if (type[0] != '[') mistake("%s has no items", type);
        want(checker, parts[1], "int", "a position", names);
        type[strlen(type) - 1] = 0;
        strcpy(out, type + 1);
        break;
    case IF:
        want(checker, parts[0], "bool", "the test", names);
        type_of(checker, parts[1], names, out);
        want(checker, parts[2], out, "the else part", names);
        break;
    case CALL: {
        const Function *called = find_function(checker, node->text);
        if (node->count != called->count) mistake("%s needs %d inputs, not %d", node->text, called->count, node->count);
        for (int i = 0; i < node->count; i++) {
            sprintf(place, "input %d of %s", i + 1, node->text);
            want(checker, parts[i], called->inputs[i], place, names);
        }
        strcpy(out, called->result);
        break;
    }
    case BINARY: {
        const char *sign = node->text;
        type_of(checker, parts[0], names, type);
        if (same(sign, "and") || same(sign, "or")) {
            if (!same(type, "bool")) mistake("%s needs bool, not %s", sign, type);
        } else if (!same(sign, "==") && !same(type, "int") && !(same(sign, "+") && same(type, "text"))) {
            mistake("%s does not work with %s", sign, type);
        }
        sprintf(place, "the right side of %s", sign);
        want(checker, parts[1], type, place, names);
        strcpy(out, strchr("+-*/", *sign) ? type : "bool");
    }
    }
}

static void check_line(Checker *checker, const char *source, char *out) {
    read_tokens(source);
    bool is_let = same(take(), "let");
    const char *name = take();
    if (is_let) {
        Text type;
        expect("=");
        type_of(checker, expression(), &checker->names, type);
        set(&checker->names, name, type);
        sprintf(out, "%s: %s", name, type);
        return;
    }
    Function function = {0};
    Names known = checker->names;
    strcpy(function.name, name);
    expect("(");
    while (!next_is(")")) {
        if (function.count) expect(",");
        const char *input = take();
        expect(":");
        read_type(function.inputs[function.count]);
        set(&known, input, function.inputs[function.count++]);
    }
    take();
    expect(":");
    read_type(function.result);
    expect("=");
    checker->functions[checker->count++] = function;
    char place[64];
    sprintf(place, "the result of %s", name);
    want(checker, expression(), function.result, place, &known);
    out += sprintf(out, "%s: (", name);
    for (int i = 0; i < function.count; i++) out += sprintf(out, "%s%s", i ? ", " : "", function.inputs[i]);
    sprintf(out, ") to %s", function.result);
}

int main(void) {
    static Checker checker;
    static char out[256];
    for (int i = 0; i < LINES; i++) {
        if (setjmp(stop)) {
            printf("line %d: %s\n", i + 1, problem);
            continue;
        }
        check_line(&checker, SOURCE[i], out);
        puts(out);
    }
    static int lines, mistakes;
    for (int n = 0; n < 1500; n++) {
        checker = (Checker){0};
        for (int i = 0; i < LINES; i++) {
            lines++;
            if (setjmp(stop)) mistakes++;
            else check_line(&checker, SOURCE[i], out);
        }
    }
    printf("%d lines, %d mistakes\n", lines, mistakes);
}
