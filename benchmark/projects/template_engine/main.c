// A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
#include <ctype.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { MOST = 8 }; // of names in a path, filters and fields

typedef struct Value {
    enum { TEXT, LIST, FIELDS } kind;
    char *text;
    struct Value *items; // of a list, or the fields
    const char *names[MOST];
    int length;
} Value;

typedef struct {
    char *names[MOST];
    int length;
} Names;

typedef struct Node {
    enum { SHOW_TEXT, SHOW_VALUE, FOR, IF } kind;
    char *text; // or the name of the variable in a loop
    Names path, filters;
    struct Node *body, *other, *next;
} Node;

typedef struct {
    enum { PART_TEXT, PART_VALUE, PART_TAG } kind;
    char *text;
} Part;

// The variables of a loop, and those around it
typedef struct Scope {
    const char *name;
    const Value *item;
    Value index;
    const struct Scope *outer;
} Scope;

typedef struct {
    char *text;
    size_t length, room;
} Buffer;

static void *need(void *memory) {
    if (!memory) abort();
    return memory;
}

static char *copy(const char *text, size_t length) {
    char *result = need(malloc(length + 1));
    memcpy(result, text, length);
    result[length] = 0;
    return result;
}

static void append(Buffer *out, const char *text, size_t length) {
    if (out->length + length >= out->room) {
        out->room = (out->length + length + 64) * 2;
        out->text = need(realloc(out->text, out->room));
    }
    memcpy(out->text + out->length, text, length);
    out->length += length;
    out->text[out->length] = 0;
}

static Names split(char *text, const char *signs) {
    Names result = {0};
    for (char *part = strtok(text, signs); part && result.length < MOST; part = strtok(NULL, signs)) result.names[result.length++] = part;
    return result;
}

static Part *split_parts(const char *source, int *length) {
    Part *parts = need(calloc(strlen(source) + 1, sizeof *parts));
    *length = 0;
    while (*source) {
        const char *start = source;
        while (*start && !(start[0] == '{' && (start[1] == '{' || start[1] == '%'))) start++;
        if (start > source) parts[(*length)++] = (Part){PART_TEXT, copy(source, start - source)};
        source = start;
        if (*source) {
            int is_value = source[1] == '{';
            const char *end = need(strstr(source, is_value ? "}}" : "%}"));
            const char *first = source + 2, *last = end;
            while (isspace((unsigned char)*first)) first++;
            while (last > first && isspace((unsigned char)last[-1])) last--;
            parts[(*length)++] = (Part){is_value ? PART_VALUE : PART_TAG, copy(first, last - first)};
            source = end + 2;
        }
    }
    return parts;
}

static Part *parts;
static int part_count, pos;

static int at_tag(const char *text) {
    return pos < part_count && parts[pos].kind == PART_TAG && !strcmp(parts[pos].text, text);
}

// The nodes up to an else, an end, or the end of the template
static Node *block(void) {
    Node *first = NULL, **last = &first;
    while (pos < part_count && !at_tag("else") && !at_tag("end")) {
        Part part = parts[pos++];
        Node *node = need(calloc(1, sizeof *node));
        if (part.kind == PART_TEXT) {
            node->kind = SHOW_TEXT;
            node->text = part.text;
        } else if (part.kind == PART_VALUE) {
            node->kind = SHOW_VALUE;
            node->filters = split(part.text, "|"); // the first one is the path
            node->path = split(node->filters.names[0], ".");
        } else {
            Names words = split(part.text, " ");
            node->body = block();
            if (at_tag("else")) {
                pos++;
                node->other = block();
            }
            pos++;
            if (!strcmp(words.names[0], "for")) {
                node->kind = FOR;
                node->text = words.names[1];
                node->path = split(words.names[3], ".");
            } else if (!strcmp(words.names[0], "if")) {
                node->kind = IF;
                node->path = split(words.names[1], ".");
            } else {
                fprintf(stderr, "unknown tag %s\n", part.text);
                exit(1);
            }
        }
        *last = node;
        last = &node->next;
    }
    return first;
}

static const Value *field(const Value *value, const char *name) {
    for (int i = 0; value->kind == FIELDS && i < value->length; i++) {
        if (!strcmp(value->names[i], name)) return &value->items[i];
    }
    return NULL;
}

static const Value *look_up(const Names *path, const Scope *scope) {
    static const Value missing = {TEXT, ""};
    const Value *value = NULL;
    for (; scope && !value; scope = scope->outer) {
        if (!scope->name) value = field(scope->item, path->names[0]);
        else if (!strcmp(scope->name, path->names[0])) value = scope->item;
        else if (!strcmp("index", path->names[0])) value = &scope->index;
    }
    for (int i = 1; value && i < path->length; i++) value = field(value, path->names[i]);
    return value ? value : &missing;
}

static char *filter(const char *name, const char *text) {
    Buffer out = {0};
    append(&out, "", 0);
    if (!strcmp(name, "upper")) {
        for (; *text; text++) append(&out, &(char){(char)toupper((unsigned char)*text)}, 1);
    } else if (!strcmp(name, "escape")) {
        for (; *text; text++) {
            const char *part = *text == '&' ? "&amp;" : *text == '<' ? "&lt;" : *text == '>' ? "&gt;" : NULL;
            append(&out, part ? part : text, part ? strlen(part) : 1);
        }
    } else if (!strcmp(name, "money")) {
        char number[32];
        int cents = atoi(text);
        append(&out, number, snprintf(number, sizeof number, "%d.%02d", cents / 100, cents % 100));
    }
    return out.text;
}

static void render(const Node *node, const Scope *scope, Buffer *out) {
    for (; node; node = node->next) {
        if (node->kind == SHOW_TEXT) {
            append(out, node->text, strlen(node->text));
            continue;
        }
        const Value *value = look_up(&node->path, scope);
        if (node->kind == SHOW_VALUE) {
            char *text = copy(value->text, strlen(value->text));
            for (int i = 1; i < node->filters.length; i++) {
                char *next = filter(node->filters.names[i], text);
                free(text);
                text = next;
            }
            append(out, text, strlen(text));
            free(text);
        } else if (node->kind == FOR) {
            for (int i = 0; value->kind == LIST && i < value->length; i++) {
                char index[16];
                snprintf(index, sizeof index, "%d", i + 1);
                Scope inner = {node->text, &value->items[i], {TEXT, index}, scope};
                render(node->body, &inner, out);
            }
        } else {
            int is_true = value->kind == TEXT ? *value->text && strcmp(value->text, "0") : value->length > 0;
            render(is_true ? node->body : node->other, scope, out);
        }
    }
}

static char *fill(const Node *template, const Value *data, size_t *length) {
    Buffer out = {0};
    render(template, &(Scope){NULL, data}, &out);
    *length = out.length;
    return out.text;
}

static long long state;

static int below(int limit) {
    state = state * 16807 % 2147483647;
    return (int)(state % limit);
}

static const char *NAMES[] = {"Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio"};
static const char *TAGS[] = {"new", "sale", "eco", "gift"};

static Value make_text(const char *format, ...) {
    char text[64];
    va_list values;
    va_start(values, format);
    int length = vsnprintf(text, sizeof text, format, values);
    va_end(values);
    return (Value){TEXT, copy(text, length)};
}

static Value make_items(int kind, int length) {
    return (Value){kind, "", need(calloc(length + 1, sizeof(Value))), {0}, length};
}

static void set(Value *value, int i, const char *name, Value item) {
    value->names[i] = name;
    value->items[i] = item;
}

static Value make_product(void) {
    Value product = make_items(FIELDS, 4);
    set(&product, 0, "name", make_text("%s", NAMES[below(8)]));
    set(&product, 1, "price", make_text("%d", below(9000) + 100));
    set(&product, 2, "stock", make_text("%d", below(5)));
    Value tags = make_items(LIST, below(3));
    for (int i = 0; i < tags.length; i++) tags.items[i] = make_text("%s", TAGS[below(4)]);
    set(&product, 3, "tags", tags);
    return product;
}

static Value make_shop(int seed, int section_count, int most_products) {
    state = seed;
    Value shop = make_items(FIELDS, 3), sections = make_items(LIST, section_count);
    set(&shop, 0, "title", make_text("Shop %d", below(1000)));
    set(&shop, 1, "owner", make_text("Ana"));
    for (int i = 0; i < section_count; i++) {
        sections.items[i] = make_items(FIELDS, 2);
        set(&sections.items[i], 0, "name", make_text("Part <%d>", i));
        Value products = make_items(LIST, below(most_products));
        for (int k = 0; k < products.length; k++) products.items[k] = make_product();
        set(&sections.items[i], 1, "products", products);
    }
    set(&shop, 2, "sections", sections);
    return shop;
}

static void free_value(Value *value) {
    if (value->kind == TEXT) free(value->text);
    for (int i = 0; i < value->length; i++) free_value(&value->items[i]);
    free(value->items);
}

int main(int count, char **arguments) {
    FILE *file = count > 1 ? fopen(arguments[1], "r") : NULL;
    if (!file) return 1;
    char source[4096];
    source[fread(source, 1, sizeof source - 1, file)] = 0;
    fclose(file);
    parts = split_parts(source, &part_count);
    Node *template = block();
    size_t length, size = 0;
    Value shop = make_shop(7, 3, 4);
    puts(fill(template, &shop, &length));
    long long check = 0;
    for (int seed = 1; seed <= 60; seed++) {
        shop = make_shop(seed, 20, 30);
        char *page = fill(template, &shop, &length);
        size += length;
        for (size_t i = 0; i < length; i++) check = (check * 31 + (unsigned char)page[i]) % 1000000007;
        free(page);
        free_value(&shop);
    }
    printf("60 pages, %zu letters, check %lld\n", size, check);
    return 0;
}
