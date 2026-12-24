#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char *data;
    size_t size, capacity;
} Buffer;

void reserve(Buffer *buffer, size_t extra) {
    if (buffer->size + extra + 1 > buffer->capacity) {
        buffer->capacity = (buffer->size + extra + 1) * 2;
        buffer->data = realloc(buffer->data, buffer->capacity);
    }
}

void append(Buffer *buffer, const char *format, ...) {
    va_list args;
    va_start(args, format);
    int size = vsnprintf(NULL, 0, format, args);
    va_end(args);
    reserve(buffer, size);
    va_start(args, format);
    vsnprintf(buffer->data + buffer->size, size + 1, format, args);
    va_end(args);
    buffer->size += size;
}

void append_char(Buffer *buffer, char letter) {
    reserve(buffer, 1);
    buffer->data[buffer->size++] = letter;
    buffer->data[buffer->size] = '\0';
}

int random_below(int limit) {
    static int seed = 42;
    seed = (seed * 3877 + 29573) % 139968;
    return (long long)seed * limit / 139968;
}

char *make_json(int count) {
    Buffer out = {0};
    append(&out, "[");
    for (int i = 0; i < count; i++) {
        append(&out, i > 0 ? ", {\"id\": %d, \"name\": " : "{\"id\": %d, \"name\": ", i);
        append(&out, i % 10 == 0 ? "\"the \\\"%d\\\"\"" : "\"user%d\"", i);
        append(&out, ", \"score\": %d, \"tags\": [", random_below(1000) - 500);
        int tags = random_below(4);
        for (int j = 0; j < tags; j++) append(&out, "%s\"t%d\"", j > 0 ? ", " : "", random_below(50));
        append(&out, "], \"active\": %s, \"boss\": ", random_below(2) == 1 ? "true" : "false");
        if (i % 3 == 0) {
            append(&out, "null}");
        } else {
            int id = random_below(i);
            append(&out, "{\"id\": %d, \"since\": %d}}", id, 1990 + random_below(30));
        }
    }
    append(&out, "]");
    return out.data;
}

typedef enum { NIL, BOOL, NUMBER, TEXT, LIST, OBJECT } Kind;

typedef struct Value {
    Kind kind;
    long long number;
    char *text;
    char **keys;
    struct Value *items;
    int size, capacity;
} Value;

typedef struct {
    const char *pos;
} Parser;

Value parse_value(Parser *p);

void skip_spaces(Parser *p) {
    while (*p->pos == ' ') p->pos++;
}

char *parse_string(Parser *p) {
    Buffer out = {0};
    reserve(&out, 8);
    out.data[0] = '\0';
    p->pos++;
    while (*p->pos != '"') {
        if (*p->pos == '\\') p->pos++;
        append_char(&out, *p->pos++);
    }
    p->pos++;
    return out.data;
}

void add_item(Value *parent, char *key, Value item) {
    if (parent->size == parent->capacity) {
        parent->capacity = parent->capacity ? parent->capacity * 2 : 4;
        parent->items = realloc(parent->items, parent->capacity * sizeof(Value));
        if (parent->kind == OBJECT) parent->keys = realloc(parent->keys, parent->capacity * sizeof(char *));
    }
    if (parent->kind == OBJECT) parent->keys[parent->size] = key;
    parent->items[parent->size++] = item;
}

Value parse_list(Parser *p) {
    Value list = {.kind = LIST};
    p->pos++;
    skip_spaces(p);
    while (*p->pos != ']') {
        add_item(&list, NULL, parse_value(p));
        skip_spaces(p);
        if (*p->pos == ',') p->pos++;
    }
    p->pos++;
    return list;
}

Value parse_object(Parser *p) {
    Value object = {.kind = OBJECT};
    p->pos++;
    skip_spaces(p);
    while (*p->pos != '}') {
        skip_spaces(p);
        char *key = parse_string(p);
        skip_spaces(p);
        p->pos++;
        add_item(&object, key, parse_value(p));
        skip_spaces(p);
        if (*p->pos == ',') p->pos++;
    }
    p->pos++;
    return object;
}

Value parse_number(Parser *p) {
    char *end;
    long long number = strtoll(p->pos, &end, 10);
    p->pos = end;
    return (Value){.kind = NUMBER, .number = number};
}

Value parse_value(Parser *p) {
    skip_spaces(p);
    switch (*p->pos) {
    case '[': return parse_list(p);
    case '{': return parse_object(p);
    case '"': return (Value){.kind = TEXT, .text = parse_string(p)};
    case 't': p->pos += 4; return (Value){.kind = BOOL, .number = true};
    case 'f': p->pos += 5; return (Value){.kind = BOOL, .number = false};
    case 'n': p->pos += 4; return (Value){.kind = NIL};
    default: return parse_number(p);
    }
}

typedef struct {
    long long values, total, letters, depth;
} Stats;

void add_stats(Stats *stats, const Value *value, int depth) {
    stats->values++;
    if (depth > stats->depth) stats->depth = depth;
    if (value->kind == NUMBER) stats->total += value->number;
    if (value->kind == TEXT) stats->letters += strlen(value->text);
    for (int i = 0; i < value->size; i++) add_stats(stats, &value->items[i], depth + 1);
}

void quote(Buffer *out, const char *text) {
    append_char(out, '"');
    for (; *text; text++) {
        if (*text == '"') append_char(out, '\\');
        append_char(out, *text);
    }
    append_char(out, '"');
}

void to_json(Buffer *out, const Value *value) {
    switch (value->kind) {
    case NIL: append(out, "null"); break;
    case BOOL: append(out, value->number ? "true" : "false"); break;
    case NUMBER: append(out, "%lld", value->number); break;
    case TEXT: quote(out, value->text); break;
    default:
        append_char(out, value->kind == LIST ? '[' : '{');
        for (int i = 0; i < value->size; i++) {
            if (i > 0) append(out, ", ");
            if (value->kind == OBJECT) {
                quote(out, value->keys[i]);
                append(out, ": ");
            }
            to_json(out, &value->items[i]);
        }
        append_char(out, value->kind == LIST ? ']' : '}');
    }
}

int main(void) {
    char *text = make_json(30000);
    Parser parser = {text};
    Value data = parse_value(&parser);
    Stats stats = {0};
    add_stats(&stats, &data, 1);
    printf("size %zu\n", strlen(text));
    printf("values %lld\n", stats.values);
    printf("depth %lld\n", stats.depth);
    printf("total %lld\n", stats.total);
    printf("letters %lld\n", stats.letters);
    Buffer one = {0}, all = {0};
    to_json(&one, &data.items[10]);
    printf("%s\n", one.data);
    to_json(&all, &data);
    printf("same %s\n", strcmp(all.data, text) == 0 ? "yes" : "no");
}
