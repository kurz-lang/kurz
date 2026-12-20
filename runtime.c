/* Support code for compiled AIPL programs. Clang turns it into LLVM code, which is joined to each program. */
#ifndef _WIN32
#define _GNU_SOURCE
#endif
#include <errno.h>
#include <inttypes.h>
#include <math.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#ifdef _WIN32
#include <windows.h>
#include <shellapi.h>
#else
#include <pthread.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>
#endif

typedef const char *Text;

#define RARE __attribute__((noreturn, cold, noinline))

/* snprintf. On Windows this calls the function underneath it, from the library the other output uses. */
static int write_text(char *buffer, size_t size, Text format, ...) {
    va_list values;
    va_start(values, format);
#ifdef _WIN32
    int length = __stdio_common_vsprintf(2 /* behave like standard C */, buffer, size, format, NULL, values);
#else
    int length = vsnprintf(buffer, size, format, values);
#endif
    va_end(values);
    return length;
}

static Text test_name; /* the test that is running, or NULL */
RARE static void test_failed(Text message, int line);

RARE void rt_fail(Text message, int line) {
    if (test_name) test_failed(message, line);
    fflush(stdout);
    char number[16];
    write_text(number, sizeof number, "%d", line);
    fputs("error on line ", stderr);
    fputs(number, stderr);
    fputs(": ", stderr);
    fputs(message, stderr);
    fputs("\n", stderr);
    _Exit(1);
}

static void find_stack(void);

void rt_start(void) {
    find_stack();
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
    SetConsoleCP(CP_UTF8);
#endif
}

void rt_end(void) {
    fflush(stdout);
}

/* Whole numbers: every operation is checked, so a result is never silently wrong. */
int64_t rt_add(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_add_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

int64_t rt_sub(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_sub_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

int64_t rt_mul(int64_t a, int64_t b, int line) {
    int64_t result;
    if (__builtin_mul_overflow(a, b, &result)) rt_fail("the number is too large", line);
    return result;
}

/* // and % round down, so -7 // 2 is -4 and -7 % 2 is 1. */
int64_t rt_floordiv(int64_t a, int64_t b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    if (b == -1) return rt_sub(0, a, line);
    return a / b - (a % b != 0 && (a % b < 0) != (b < 0));
}

int64_t rt_mod(int64_t a, int64_t b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    if (b == -1) return 0;
    int64_t rest = a % b;
    return rest != 0 && (rest < 0) != (b < 0) ? rest + b : rest;
}

double rt_div(double a, double b, int line) {
    if (b == 0) rt_fail("cannot divide by zero", line);
    return a / b;
}

/* Memory. Unused memory is found and reused automatically: anything that can still be reached from the
   stack, the shared variables or another reachable object is kept, and the rest is free again.
   Small objects live in 64 KB blocks of equal-sized cells. Large objects get blocks of their own. */
#define UNIT 65536
#define SMALL 8192
#define FIRST_COLLECTION (32 * 1024 * 1024)

typedef struct Block {
    struct Block *next;
    size_t size;          /* of each object */
    size_t count;         /* of objects */
    size_t units;
    bool pointers;        /* the objects can refer to other objects */
    unsigned char *marks; /* one for each object: still in use */
    char *start;
} Block;

typedef struct Cell {
    struct Cell *next;
} Cell;

static const uint16_t class_sizes[] = {16,  32,  48,  64,  96,   128,  192,  256,  384,
                                       512, 768, 1024, 1536, 2048, 3072, 4096, 6144, SMALL};
#define CLASSES (sizeof class_sizes / sizeof *class_sizes)

static Block *blocks, *spare_blocks;
static Cell *free_cells[CLASSES][2];
static uint8_t class_of[SMALL / 16 + 1];
static Block **table; /* finds the block that holds an address */
static size_t table_size, table_used;
static uintptr_t lowest = UINTPTR_MAX, highest;
static size_t allocated, next_collection = FIRST_COLLECTION;
static void **roots[4096];
static size_t root_count;
static char **pending; /* objects whose contents still need checking */
static size_t pending_count, pending_size;
static char *stack_base;

RARE static void out_of_memory(void) {
    fflush(stdout);
    fputs("error: out of memory\n", stderr);
    _Exit(1);
}

static void *system_memory(size_t size) {
#ifdef _WIN32
    void *memory = VirtualAlloc(NULL, size, MEM_RESERVE | MEM_COMMIT, PAGE_READWRITE);
#else
    void *memory = aligned_alloc(UNIT, size);
#endif
    if (!memory) out_of_memory();
    return memory;
}

static void release_memory(void *memory) {
#ifdef _WIN32
    VirtualFree(memory, 0, MEM_RELEASE);
#else
    free(memory);
#endif
}

static void table_insert(Block *block) {
    uintptr_t first = (uintptr_t)block / UNIT;
    for (size_t unit = 0; unit < block->units; unit++) {
        size_t i = (first + unit) * 0x9E3779B97F4A7C15u >> 20 & (table_size - 1);
        while (table[i * 2]) i = (i + 1) & (table_size - 1);
        table[i * 2] = (Block *)(first + unit);
        table[i * 2 + 1] = block;
    }
    if ((uintptr_t)block < lowest) lowest = (uintptr_t)block;
    if ((uintptr_t)block + block->units * UNIT > highest) highest = (uintptr_t)block + block->units * UNIT;
}

static void table_rebuild(size_t units) {
    while (table_size < units * 2 + 64) table_size = table_size ? table_size * 2 : 1024;
    free(table);
    table = calloc(table_size * 2, sizeof *table);
    if (!table) out_of_memory();
    table_used = 0;
    for (Block *block = blocks; block; block = block->next) {
        table_insert(block);
        table_used += block->units;
    }
}

static Block *find_block(uintptr_t address) {
    if (address < lowest || address >= highest) return NULL;
    uintptr_t unit = address / UNIT;
    size_t i = unit * 0x9E3779B97F4A7C15u >> 20 & (table_size - 1);
    while (table[i * 2]) {
        if ((uintptr_t)table[i * 2] == unit) return table[i * 2 + 1];
        i = (i + 1) & (table_size - 1);
    }
    return NULL;
}

static void add_block(Block *block) {
    block->next = blocks;
    blocks = block;
    if ((table_used + block->units) * 2 > table_size) {
        table_rebuild(table_used + block->units);
    } else {
        table_insert(block);
        table_used += block->units;
    }
}

static void mark(uintptr_t address) {
    Block *block = find_block(address);
    if (!block || address < (uintptr_t)block->start) return;
    size_t i = (address - (uintptr_t)block->start) / block->size;
    if (i >= block->count || block->marks[i]) return;
    block->marks[i] = 1;
    if (!block->pointers) return;
    if (pending_count == pending_size) {
        pending_size = pending_size ? pending_size * 2 : 4096;
        pending = realloc(pending, pending_size * sizeof *pending);
        if (!pending) out_of_memory();
    }
    pending[pending_count++] = block->start + i * block->size;
}

static void mark_range(char *from, char *to) {
    from = (char *)(((uintptr_t)from + 7) & ~(uintptr_t)7);
    for (; from + 8 <= to; from += 8) mark(*(uintptr_t *)from);
}

static void sweep(void) {
    size_t live = 0, units = 0;
    Block *old = blocks;
    blocks = NULL;
    memset(free_cells, 0, sizeof free_cells);
    while (old) {
        Block *block = old;
        old = block->next;
        size_t used = 0;
        for (size_t i = 0; i < block->count; i++) used += block->marks[i];
        if (!used) {
            if (block->units > 1) {
                release_memory(block);
            } else {
                block->next = spare_blocks;
                spare_blocks = block;
            }
            continue;
        }
        live += used * block->size;
        units += block->units;
        block->next = blocks;
        blocks = block;
        if (block->size <= SMALL) {
            Cell **list = &free_cells[class_of[block->size / 16]][block->pointers];
            for (size_t i = block->count; used < block->count && i-- > 0;) {
                if (block->marks[i]) continue;
                Cell *cell = (Cell *)(block->start + i * block->size);
                cell->next = *list;
                *list = cell;
            }
        }
        memset(block->marks, 0, block->count);
    }
    table_rebuild(units);
    allocated = 0;
    next_collection = live > FIRST_COLLECTION ? live : FIRST_COLLECTION;
}

__attribute__((noinline)) static void collect_from(char *stack_top) {
    for (size_t i = 0; i < root_count; i++) mark((uintptr_t)*roots[i]);
    mark_range(stack_top, stack_base);
    while (pending_count) {
        char *object = pending[--pending_count];
        mark_range(object, object + find_block((uintptr_t)object)->size);
    }
    sweep();
}

__attribute__((noinline)) static void collect(void) {
    __builtin_unwind_init(); /* puts values held in registers on the stack, where they can be found */
    char *volatile here = __builtin_frame_address(0);
    void *volatile low[1];
    collect_from((char *)low < here ? (char *)low : here);
}

static void find_stack(void) {
#ifdef _WIN32
    ULONG_PTR low, high;
    GetCurrentThreadStackLimits(&low, &high);
    stack_base = (char *)high;
#elif defined(__APPLE__)
    stack_base = pthread_get_stackaddr_np(pthread_self());
#else
    pthread_attr_t attributes;
    void *low;
    size_t size;
    pthread_getattr_np(pthread_self(), &attributes);
    pthread_attr_getstack(&attributes, &low, &size);
    pthread_attr_destroy(&attributes);
    stack_base = (char *)low + size;
#endif
    for (size_t i = 0, class = 0; i <= SMALL / 16; i++) {
        if (i * 16 > class_sizes[class]) class++;
        class_of[i] = (uint8_t)class;
    }
}

static void *large_object(size_t size, bool pointers) {
    size_t units = (size + sizeof(Block) + 32 + UNIT - 1) / UNIT;
    Block *block = system_memory(units * UNIT);
    *block = (Block){.size = size, .count = 1, .units = units, .pointers = pointers};
    block->marks = (unsigned char *)(block + 1);
    block->marks[0] = 0;
    block->start = (char *)(((uintptr_t)block->marks + 16) & ~(uintptr_t)15);
    add_block(block);
    return block->start;
}

static void more_cells(size_t class, bool pointers) {
    if (!spare_blocks) {
        char *memory = system_memory(16 * UNIT);
        for (int i = 0; i < 16; i++) {
            Block *block = (Block *)(memory + i * UNIT);
            block->next = spare_blocks;
            spare_blocks = block;
        }
    }
    Block *block = spare_blocks;
    spare_blocks = block->next;
    size_t size = class_sizes[class], count = (UNIT - sizeof(Block) - 16) / (size + 1);
    *block = (Block){.size = size, .count = count, .units = 1, .pointers = pointers};
    block->marks = (unsigned char *)(block + 1);
    memset(block->marks, 0, count);
    block->start = (char *)(((uintptr_t)block->marks + count + 15) & ~(uintptr_t)15);
    add_block(block);
    for (size_t i = count; i-- > 0;) {
        Cell *cell = (Cell *)(block->start + i * size);
        cell->next = free_cells[class][pointers];
        free_cells[class][pointers] = cell;
    }
}

/* New memory. Memory that can refer to other objects starts out as zeros. */
__attribute__((noinline)) static void *rt_alloc(size_t size, bool pointers) {
    size++; /* so that an address just past the end still belongs to this object */
    if (allocated > next_collection) collect();
    void *object;
    if (size > SMALL) {
        object = large_object(size, pointers);
        allocated += size;
    } else {
        size_t class = class_of[(size + 15) / 16];
        if (!free_cells[class][pointers]) more_cells(class, pointers);
        object = free_cells[class][pointers];
        free_cells[class][pointers] = free_cells[class][pointers]->next;
        allocated += class_sizes[class];
    }
    if (pointers) memset(object, 0, size);
    return object;
}

/* A shared variable that refers to an object */
void rt_root(void **variable) {
    if (root_count == sizeof roots / sizeof *roots) out_of_memory();
    roots[root_count++] = variable;
}

void *rt_new(int64_t fields, int64_t pointers) {
    return rt_alloc((size_t)fields * 8, pointers);
}

/* Text */
Text rt_join(Text a, Text b) {
    size_t first = strlen(a), second = strlen(b);
    char *result = rt_alloc(first + second + 1, false);
    memcpy(result, a, first);
    memcpy(result + first, b, second + 1);
    return result;
}

static Text copy_part(Text text, size_t length) {
    char *result = rt_alloc(length + 1, false);
    memcpy(result, text, length);
    result[length] = '\0';
    return result;
}

Text rt_copy(Text text) {
    return copy_part(text, strlen(text));
}

/* The shortest form that reads back as the same number. */
static void write_dec(char *buffer, size_t size, double x) {
    for (int digits = 15; digits <= 17; digits++) {
        write_text(buffer, size, "%.*g", digits, x);
        if (strtod(buffer, NULL) == x) break;
    }
    if (__builtin_isfinite(x) && !strpbrk(buffer, ".e")) strcat(buffer, ".0");
}

/* Writes a whole number without an end mark. Gives back its length. */
static size_t write_int(char *buffer, int64_t x) {
    char digits[20];
    size_t count = 0, length = 0;
    uint64_t rest = x < 0 ? -(uint64_t)x : (uint64_t)x;
    do digits[count++] = (char)('0' + rest % 10);
    while (rest /= 10);
    if (x < 0) buffer[length++] = '-';
    while (count) buffer[length++] = digits[--count];
    return length;
}

Text rt_int_text(int64_t x) {
    char buffer[32];
    return copy_part(buffer, write_int(buffer, x));
}

Text rt_dec_text(double x) {
    char buffer[40];
    write_dec(buffer, sizeof buffer, x);
    return rt_copy(buffer);
}

Text rt_format(Text format, double x) {
    int size = write_text(NULL, 0, format, x) + 1;
    char *result = rt_alloc(size, false);
    write_text(result, size, format, x);
    return result;
}

/* One text from several pieces. kinds has a letter for each: t for text, i for int, f for float. */
Text rt_build(int64_t count, Text kinds, int64_t *pieces) {
    char small[512];
    size_t size = 1;
    for (int64_t i = 0; i < count; i++) size += kinds[i] == 't' ? strlen((Text)pieces[i]) : 40;
    char *result = size <= sizeof small ? small : rt_alloc(size, false), *end = result;
    for (int64_t i = 0; i < count; i++) {
        if (kinds[i] == 'i') {
            end += write_int(end, pieces[i]);
        } else if (kinds[i] == 'f') {
            double x;
            memcpy(&x, &pieces[i], 8);
            write_dec(end, 40, x);
            end += strlen(end);
        } else {
            size_t length = strlen((Text)pieces[i]);
            memcpy(end, (Text)pieces[i], length);
            end += length;
        }
    }
    *end = '\0';
    return result == small ? copy_part(small, end - small) : result;
}

Text rt_repeat(Text text, int64_t times) {
    size_t length = strlen(text);
    if (times <= 0 || !length) return "";
    if ((uint64_t)times > (uint64_t)PTRDIFF_MAX / length) out_of_memory();
    char *result = rt_alloc(length * (size_t)times + 1, false);
    for (int64_t i = 0; i < times; i++) memcpy(result + i * length, text, length);
    result[length * (size_t)times] = '\0';
    return result;
}

int64_t rt_compare(Text a, Text b) {
    return strcmp(a, b);
}

/* Positions count characters, not bytes. A character after the first 128 takes 2 to 4 bytes. */
static bool continues(char c) {
    return ((unsigned char)c & 0xC0) == 0x80;
}

static Text skip(Text text, int64_t characters) {
    while (characters-- > 0 && *text) {
        text++;
        while (continues(*text)) text++;
    }
    return text;
}

int64_t rt_text_length(Text text) {
    int64_t length = 0;
    for (; *text; text++) length += !continues(*text);
    return length;
}

RARE static void no_item(int64_t i, int64_t length, int line) {
    char message[96];
    write_text(message, sizeof message, "there is no item %" PRId64 "; there are %" PRId64, i, length);
    rt_fail(message, line);
}

static inline int64_t position(int64_t i, int64_t length, int line) {
    int64_t place = i < 0 ? i + length : i;
    if ((uint64_t)place >= (uint64_t)length) no_item(i, length, line);
    return place;
}

/* Ranges count from the end when negative, and stop at the ends. */
static int64_t limit(int64_t i, int64_t length) {
    if (i < 0) i += length;
    return i < 0 ? 0 : i > length ? length : i;
}

Text rt_text_get(Text text, int64_t i, int line) {
    Text start = skip(text, position(i, rt_text_length(text), line));
    return copy_part(start, skip(start, 1) - start);
}

Text rt_text_slice(Text text, int64_t from, int64_t to) {
    int64_t length = rt_text_length(text);
    from = limit(from, length);
    to = limit(to, length);
    if (to <= from) return "";
    Text start = skip(text, from);
    return copy_part(start, skip(start, to - from) - start);
}

int64_t rt_text_has(Text text, Text part) {
    return strstr(text, part) != NULL;
}

int64_t rt_starts_with(Text text, Text part) {
    return strncmp(text, part, strlen(part)) == 0;
}

int64_t rt_ends_with(Text text, Text part) {
    size_t length = strlen(text), end = strlen(part);
    return end <= length && strcmp(text + length - end, part) == 0;
}

int64_t rt_find(Text text, Text part) {
    Text found = strstr(text, part);
    if (!found) return -1;
    int64_t i = 0;
    for (; text < found; text++) i += !continues(*text);
    return i;
}

Text rt_replace(Text text, Text old, Text new) {
    size_t old_length = strlen(old), new_length = strlen(new), count = 0;
    if (!old_length) return text;
    for (Text found = text; (found = strstr(found, old)); found += old_length) count++;
    if (!count) return text;
    char *result = rt_alloc(strlen(text) + count * new_length - count * old_length + 1, false), *end = result;
    for (Text found; (found = strstr(text, old)); text = found + old_length) {
        memcpy(end, text, found - text);
        end += found - text;
        memcpy(end, new, new_length);
        end += new_length;
    }
    strcpy(end, text);
    return result;
}

static bool is_space(char c) {
    return c == ' ' || (c >= '\t' && c <= '\r');
}

Text rt_trim(Text text) {
    while (is_space(*text)) text++;
    size_t length = strlen(text);
    while (length && is_space(text[length - 1])) length--;
    return copy_part(text, length);
}

static Text change_case(Text text, char first, char last, int change) {
    char *result = (char *)rt_copy(text);
    for (char *c = result; *c; c++) {
        if (*c >= first && *c <= last) *c += change;
    }
    return result;
}

Text rt_lower(Text text) {
    return change_case(text, 'A', 'Z', 'a' - 'A');
}

Text rt_upper(Text text) {
    return change_case(text, 'a', 'z', 'A' - 'a');
}

int64_t rt_text_to_int(Text text, int line) {
    char *end;
    errno = 0;
    long long number = strtoll(text, &end, 10);
    if (end == text || errno || end[strspn(end, " \t")]) {
        rt_fail(rt_join(rt_join("\"", text), "\" is not a whole number"), line);
    }
    return number;
}

double rt_text_to_dec(Text text, int line) {
    char *end;
    double number = strtod(text, &end);
    if (end == text || end[strspn(end, " \t")]) rt_fail(rt_join(rt_join("\"", text), "\" is not a number"), line);
    return number;
}

int64_t rt_dec_to_int(double x, int line) {
    if (!(x > -9223372036854775808.0 && x < 9223372036854775808.0)) rt_fail("the number is too large", line);
    return (int64_t)x;
}

/* Lists. Every item takes 8 bytes: a number, true or false, or the address of something larger. */
typedef struct List {
    int64_t length, capacity;
    int64_t *items;
    int64_t pointers;
} List;

enum { WHOLE_ITEMS, DECIMAL_ITEMS, TEXT_ITEMS };

static double as_decimal(int64_t item) {
    double x;
    memcpy(&x, &item, 8);
    return x;
}

static int compare_items(int64_t a, int64_t b, int64_t kind) {
    if (kind == TEXT_ITEMS) return strcmp((Text)a, (Text)b);
    if (kind == DECIMAL_ITEMS) return (as_decimal(a) > as_decimal(b)) - (as_decimal(a) < as_decimal(b));
    return (a > b) - (a < b);
}

List *rt_list(int64_t capacity, int64_t pointers) {
    bool together = capacity > 0 && capacity <= 8; /* a few items are kept right behind the list itself */
    List *list = rt_alloc(sizeof(List) + (together ? (size_t)capacity * 8 : 0), true);
    if (together) {
        *list = (List){0, capacity, (int64_t *)(list + 1), pointers};
        return list;
    }
    list->pointers = pointers;
    if (capacity) list->items = rt_alloc((size_t)capacity * 8, pointers);
    list->capacity = capacity;
    return list;
}

int64_t rt_length(List *list) {
    return list->length;
}

int64_t rt_item(List *list, int64_t i) {
    return list->items[i];
}

int64_t rt_get(List *list, int64_t i, int line) {
    if ((uint64_t)i >= (uint64_t)list->length) i = position(i, list->length, line);
    return list->items[i];
}

void rt_set(List *list, int64_t i, int64_t item, int line) {
    if ((uint64_t)i >= (uint64_t)list->length) i = position(i, list->length, line);
    list->items[i] = item;
}

__attribute__((noinline)) static void grow(List *list) {
    int64_t capacity = list->capacity ? list->capacity * 2 : 4;
    int64_t *items = rt_alloc((size_t)capacity * 8, list->pointers);
    if (list->length) memcpy(items, list->items, (size_t)list->length * 8);
    list->items = items;
    list->capacity = capacity;
}

void rt_list_add(List *list, int64_t item) {
    if (list->length == list->capacity) grow(list);
    list->items[list->length++] = item;
}

void rt_list_add_all(List *list, List *other) {
    for (int64_t i = 0, count = other->length; i < count; i++) rt_list_add(list, other->items[i]);
}

void rt_list_insert(List *list, int64_t i, int64_t item) {
    i = limit(i, list->length);
    rt_list_add(list, item);
    memmove(list->items + i + 1, list->items + i, (size_t)(list->length - 1 - i) * 8);
    list->items[i] = item;
}

int64_t rt_list_remove_at(List *list, int64_t i, int line) {
    i = position(i, list->length, line);
    int64_t item = list->items[i];
    list->length--;
    memmove(list->items + i, list->items + i + 1, (size_t)(list->length - i) * 8);
    list->items[list->length] = 0;
    return item;
}

List *rt_list_slice(List *list, int64_t from, int64_t to) {
    from = limit(from, list->length);
    to = limit(to, list->length);
    int64_t length = to > from ? to - from : 0;
    List *result = rt_list(length, list->pointers);
    if (length) memcpy(result->items, list->items + from, (size_t)length * 8);
    result->length = length;
    return result;
}

int64_t rt_list_find(List *list, int64_t item, int64_t kind) {
    for (int64_t i = 0; i < list->length; i++) {
        if (compare_items(list->items[i], item, kind) == 0) return i;
    }
    return -1;
}

/* A sorted copy of the list, in the order of the keys. Equal items keep their order. With BACKWARDS added to the
   kind, the largest comes first. */
enum { BACKWARDS = 4 };

List *rt_list_sort(List *list, List *key_list, int64_t kind) {
    int64_t length = list->length, sign = kind & BACKWARDS ? -1 : 1;
    kind &= ~(int64_t)BACKWARDS;
    List *result = rt_list_slice(list, 0, length), *keys = rt_list_slice(key_list, 0, length);
    List *result2 = rt_list(length, list->pointers), *keys2 = rt_list(length, keys->pointers);
    int64_t *a = result->items, *ka = keys->items, *b = result2->items, *kb = keys2->items;
    for (int64_t width = 1; width < length; width *= 2) {
        for (int64_t start = 0; start < length; start += 2 * width) {
            int64_t middle = start + width < length ? start + width : length;
            int64_t end = middle + width < length ? middle + width : length;
            for (int64_t i = start, j = middle, to = start; to < end; to++) {
                int64_t from = i < middle && (j >= end || sign * compare_items(ka[i], ka[j], kind) <= 0) ? i++ : j++;
                b[to] = a[from];
                kb[to] = ka[from];
            }
        }
        int64_t *swap = a;
        a = b, b = swap;
        swap = ka;
        ka = kb, kb = swap;
    }
    if (a == result->items) return result;
    result2->length = length;
    return result2;
}

List *rt_list_reverse(List *list) {
    List *result = rt_list(list->length, list->pointers);
    for (int64_t i = 0; i < list->length; i++) result->items[i] = list->items[list->length - 1 - i];
    result->length = list->length;
    return result;
}

Text rt_list_join(List *list, Text between) {
    size_t gap = strlen(between), size = 1;
    for (int64_t i = 0; i < list->length; i++) size += strlen((Text)list->items[i]) + (i ? gap : 0);
    char *result = rt_alloc(size, false), *end = result;
    for (int64_t i = 0; i < list->length; i++) {
        if (i) memcpy(end, between, gap), end += gap;
        size_t length = strlen((Text)list->items[i]);
        memcpy(end, (Text)list->items[i], length);
        end += length;
    }
    *end = '\0';
    return result;
}

List *rt_list_top(List *list, int64_t kind, int64_t count) {
    return rt_list_slice(rt_list_sort(list, list, kind | BACKWARDS), 0, count < 0 ? 0 : count);
}

/* The item with the smallest key (sign -1) or the largest (sign 1). If several have it, the first one. */
int64_t rt_list_best(List *list, List *keys, int64_t kind, int64_t sign, int line) {
    if (!list->length) rt_fail("this list is empty, so it has no smallest or largest item", line);
    int64_t best = 0;
    for (int64_t i = 1; i < list->length; i++) {
        if (sign * compare_items(keys->items[i], keys->items[best], kind) > 0) best = i;
    }
    return list->items[best];
}

double rt_average(double total, int64_t count, int line) {
    if (!count) rt_fail("this list is empty, so it has no average", line);
    return total / count;
}

int64_t rt_count_true(List *list) {
    int64_t count = 0;
    for (int64_t i = 0; i < list->length; i++) count += list->items[i];
    return count;
}

/* How many numbers a range has. closed: it includes its end */
int64_t rt_steps(int64_t low, int64_t high, int64_t step, int64_t closed, int line) {
    if (step == 0) rt_fail("the step of a range cannot be 0", line);
    if (step > 0 ? low > high : low < high) return 0;
    uint64_t distance = step > 0 ? (uint64_t)high - (uint64_t)low : (uint64_t)low - (uint64_t)high;
    if (!closed && !distance--) return 0;
    return (int64_t)(distance / (step > 0 ? (uint64_t)step : -(uint64_t)step)) + 1;
}

List *rt_range(int64_t low, int64_t high, int64_t step, int64_t closed, int line) {
    int64_t count = rt_steps(low, high, step, closed, line);
    if (count < 0 || count > INT64_MAX / 16) out_of_memory();
    List *list = rt_list(count, false);
    for (int64_t i = 0; i < count; i++) list->items[i] = low + i * step;
    list->length = count;
    return list;
}

List *rt_characters(Text text) {
    static char single[128][2];
    List *list = rt_list((int64_t)strlen(text), true);
    while (*text) {
        size_t length = skip(text, 1) - text;
        if (length == 1 && (unsigned char)*text < 128) {
            single[(int)*text][0] = *text;
            rt_list_add(list, (int64_t)single[(int)*text]);
        } else {
            rt_list_add(list, (int64_t)copy_part(text, length));
        }
        text += length;
    }
    return list;
}

List *rt_bytes(Text text) {
    List *list = rt_list((int64_t)strlen(text), false);
    for (; *text; text++) rt_list_add(list, (unsigned char)*text);
    return list;
}

List *rt_split(Text text, Text between, int line) {
    size_t gap = strlen(between);
    if (!gap) rt_fail("split needs some text to split at", line);
    List *list = rt_list(0, true);
    for (Text found; (found = strstr(text, between)); text = found + gap) {
        rt_list_add(list, (int64_t)copy_part(text, found - text));
    }
    rt_list_add(list, (int64_t)rt_copy(text));
    return list;
}

/* The parts between spaces, tabs and line ends */
List *rt_split_spaces(Text text) {
    List *list = rt_list(0, true);
    while (*text) {
        while (is_space(*text)) text++;
        Text start = text;
        while (*text && !is_space(*text)) text++;
        if (text > start) rt_list_add(list, (int64_t)copy_part(start, text - start));
    }
    return list;
}

List *rt_lines(Text text) {
    List *list = rt_list(0, true);
    while (*text) {
        size_t length = strcspn(text, "\n"), end = length;
        if (end && text[end - 1] == '\r') end--;
        rt_list_add(list, (int64_t)copy_part(text, end));
        text += length + (text[length] == '\n');
    }
    return list;
}

/* The words in a text: letters, digits, _ and ' inside a word. Everything else is left out. */
static bool in_word(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || (unsigned char)c >= 128;
}

List *rt_words(Text text) {
    List *list = rt_list(0, true);
    while (*text) {
        while (*text && !in_word(*text)) text++;
        Text start = text;
        while (in_word(*text) || (*text == '\'' && text > start && in_word(text[1]))) text++;
        if (text > start) rt_list_add(list, (int64_t)copy_part(start, text - start));
    }
    return list;
}

/* Maps keep the order in which keys were added. */
typedef struct Entry {
    int64_t key, value;
    uint64_t hash; /* 0 after the entry is removed */
} Entry;

typedef struct Map {
    int64_t length, used, capacity;
    Entry *entries;
    int32_t *places; /* twice the capacity or more: an entry number + 1, or 0 */
    int64_t place_count, text_keys, pointers;
} Map;

Map *rt_map(int64_t text_keys, int64_t pointers) {
    Map *map = rt_alloc(sizeof(Map), true);
    map->text_keys = text_keys;
    map->pointers = pointers;
    return map;
}

static inline uint64_t hash_key(Map *map, int64_t key) {
    uint64_t hash = 14695981039346656037u;
    if (map->text_keys) {
        for (Text c = (Text)key; *c; c++) hash = (hash ^ (unsigned char)*c) * 1099511628211u;
    } else {
        hash ^= (uint64_t)key;
    }
    hash *= 0x9E3779B97F4A7C15u;
    return (hash ^ hash >> 32) | 1;
}

static int64_t find_entry(Map *map, int64_t key, uint64_t hash) {
    if (!map->length) return -1;
    for (uint64_t i = hash >> 1;; i++) {
        int32_t place = map->places[i & (map->place_count - 1)];
        if (!place) return -1;
        Entry *entry = &map->entries[place - 1];
        if (entry->hash == hash && (map->text_keys ? strcmp((Text)entry->key, (Text)key) == 0 : entry->key == key)) {
            return place - 1;
        }
    }
}

static void place_entry(Map *map, int64_t entry) {
    uint64_t i = map->entries[entry].hash >> 1;
    while (map->places[i & (map->place_count - 1)]) i++;
    map->places[i & (map->place_count - 1)] = (int32_t)(entry + 1);
}

static void make_room(Map *map) {
    int64_t capacity = 8;
    while (capacity < map->length * 2) capacity *= 2;
    Entry *entries = rt_alloc((size_t)capacity * sizeof(Entry), map->pointers), *old = map->entries;
    int32_t *places = rt_alloc((size_t)capacity * 2 * sizeof *places, false);
    memset(places, 0, (size_t)capacity * 2 * sizeof *places);
    int64_t count = 0;
    for (int64_t i = 0; i < map->used; i++) {
        if (old[i].hash) entries[count++] = old[i];
    }
    map->entries = entries;
    map->places = places;
    map->capacity = capacity;
    map->place_count = capacity * 2;
    map->used = count;
    for (int64_t i = 0; i < count; i++) place_entry(map, i);
}

/* Where the value of a key is kept. A new key starts with 0. */
int64_t *rt_map_place(Map *map, int64_t key) {
    uint64_t hash = hash_key(map, key);
    int64_t found = find_entry(map, key, hash);
    if (found >= 0) return &map->entries[found].value;
    if (map->used == map->capacity) make_room(map);
    Entry *entry = &map->entries[map->used];
    *entry = (Entry){key, 0, hash};
    place_entry(map, map->used++);
    map->length++;
    return &entry->value;
}

void rt_map_set(Map *map, int64_t key, int64_t value) {
    *rt_map_place(map, key) = value;
}

int64_t rt_map_find(Map *map, int64_t key) {
    return find_entry(map, key, hash_key(map, key));
}

int64_t rt_map_get(Map *map, int64_t key, int line) {
    int64_t found = rt_map_find(map, key);
    if (found < 0) {
        Text shown = map->text_keys ? rt_join(rt_join("\"", (Text)key), "\"") : rt_int_text(key);
        rt_fail(rt_join(rt_join("there is no key ", shown), " in this map"), line);
    }
    return map->entries[found].value;
}

int64_t rt_map_get_or(Map *map, int64_t key, int64_t otherwise) {
    int64_t found = rt_map_find(map, key);
    return found < 0 ? otherwise : map->entries[found].value;
}

/* Gives back whether the key was there. */
int64_t rt_map_remove(Map *map, int64_t key) {
    int64_t found = rt_map_find(map, key);
    if (found < 0) return false;
    map->entries[found] = (Entry){0, 0, 0};
    map->length--;
    return true;
}

Map *rt_map_copy(Map *map) {
    Map *result = rt_map(map->text_keys, map->pointers);
    for (int64_t i = 0; i < map->used; i++) {
        if (map->entries[i].hash) rt_map_set(result, map->entries[i].key, map->entries[i].value);
    }
    return result;
}

int64_t rt_map_length(Map *map) {
    return map->length;
}

/* The next entry from i onwards, or -1. */
int64_t rt_map_next(Map *map, int64_t i) {
    while (i < map->used && !map->entries[i].hash) i++;
    return i < map->used ? i : -1;
}

int64_t rt_map_key(Map *map, int64_t i) {
    return map->entries[i].key;
}

int64_t rt_map_value(Map *map, int64_t i) {
    return map->entries[i].value;
}

List *rt_map_keys(Map *map) {
    List *list = rt_list(map->length, map->text_keys);
    for (int64_t i = -1; (i = rt_map_next(map, i + 1)) >= 0;) rt_list_add(list, map->entries[i].key);
    return list;
}

List *rt_map_values(Map *map) {
    List *list = rt_list(map->length, map->pointers);
    for (int64_t i = -1; (i = rt_map_next(map, i + 1)) >= 0;) rt_list_add(list, map->entries[i].value);
    return list;
}

/* How often each item is in the list */
Map *rt_list_count(List *keys, int64_t text_keys) {
    Map *map = rt_map(text_keys, text_keys);
    for (int64_t i = 0; i < keys->length; i++) ++*rt_map_place(map, keys->items[i]);
    return map;
}

/* A list of the items for each key */
Map *rt_list_group(List *list, List *keys, int64_t text_keys) {
    Map *map = rt_map(text_keys, true);
    for (int64_t i = 0; i < keys->length; i++) {
        int64_t *group = rt_map_place(map, keys->items[i]);
        if (!*group) *group = (int64_t)rt_list(0, list->pointers);
        rt_list_add((List *)*group, list->items[i]);
    }
    return map;
}

/* The same keys with other values */
Map *rt_map_with(Map *map, List *values) {
    Map *result = rt_map(map->text_keys, map->text_keys || values->pointers);
    for (int64_t i = -1, j = 0; (i = rt_map_next(map, i + 1)) >= 0;) rt_map_set(result, map->entries[i].key, values->items[j++]);
    return result;
}

/* A copy in the order of its keys, or with the largest values first */
Map *rt_map_sort(Map *map, int64_t by_value, int64_t kind, int64_t count) {
    List *keys = rt_map_keys(map);
    keys = rt_list_sort(keys, by_value ? rt_map_values(map) : keys, by_value ? kind | BACKWARDS : kind);
    Map *result = rt_map(map->text_keys, map->pointers);
    for (int64_t i = 0; i < keys->length && i < count; i++) {
        rt_map_set(result, keys->items[i], map->entries[rt_map_find(map, keys->items[i])].value);
    }
    return result;
}

/* Lists and maps as text, such as [1, 2] or {"a": 1}. The type says how to read each item. */
static Text after_type(Text type) {
    int depth = 0;
    do {
        if (*type == '[' || *type == '{') depth++;
        if (*type == ']' || *type == '}') depth--;
        type++;
    } while (*type && (depth || (*type != ':' && *type != ']' && *type != '}')));
    return type;
}

static void show(List *parts, int64_t item, Text type) {
    if (*type == '[') {
        List *list = (List *)item;
        rt_list_add(parts, (int64_t)"[");
        for (int64_t i = 0; i < list->length; i++) {
            if (i) rt_list_add(parts, (int64_t)", ");
            show(parts, list->items[i], type + 1);
        }
        rt_list_add(parts, (int64_t)"]");
    } else if (*type == '{') {
        Map *map = (Map *)item;
        bool first = true;
        rt_list_add(parts, (int64_t)"{");
        for (int64_t i = -1; (i = rt_map_next(map, i + 1)) >= 0; first = false) {
            if (!first) rt_list_add(parts, (int64_t)", ");
            show(parts, map->entries[i].key, type + 1);
            rt_list_add(parts, (int64_t)": ");
            show(parts, map->entries[i].value, after_type(type + 1) + 2);
        }
        rt_list_add(parts, (int64_t)"}");
    } else if (*type == 't') {
        rt_list_add(parts, (int64_t)"\"");
        rt_list_add(parts, item);
        rt_list_add(parts, (int64_t)"\"");
    } else if (*type == 'f') {
        rt_list_add(parts, (int64_t)rt_dec_text(as_decimal(item)));
    } else if (*type == 'b') {
        rt_list_add(parts, (int64_t)(item ? "true" : "false"));
    } else {
        rt_list_add(parts, (int64_t)rt_int_text(item));
    }
}

Text rt_show(void *value, Text type) {
    List *parts = rt_list(0, true);
    show(parts, (int64_t)value, type);
    return rt_list_join(parts, "");
}

/* Each item as text. The type is int, float or bool. */
List *rt_list_texts(List *list, Text type) {
    List *result = rt_list(list->length, true);
    for (int64_t i = 0; i < list->length; i++) show(result, list->items[i], type);
    return result;
}

/* Output */
void rt_print(Text text) {
    fputs(text, stdout);
}

void rt_print_int(int64_t x) {
    char buffer[32];
    buffer[write_int(buffer, x)] = '\0';
    fputs(buffer, stdout);
}

void rt_print_format(Text format, double x) {
    fputs(rt_format(format, x), stdout);
}

void rt_print_dec(double x) {
    char buffer[40];
    write_dec(buffer, sizeof buffer, x);
    fputs(buffer, stdout);
}

void rt_exit(int64_t code) {
    if (test_name) test_failed("the program ended with exit", 0);
    fflush(stdout);
    _Exit((int)code);
}

void rt_exit_message(Text message) {
    if (test_name) test_failed(message, 0);
    fflush(stdout);
    fputs(message, stderr);
    fputs("\n", stderr);
    _Exit(1);
}

void rt_warn(Text message) {
    fflush(stdout);
    fputs(message, stderr);
    fputs("\n", stderr);
}

/* Input */
Text rt_ask(Text prompt, int line) {
    size_t size = 64, length = 0;
    char *answer = malloc(size);
    int c;
    fputs(prompt, stdout);
    fflush(stdout);
    while (answer && (c = getchar()) != EOF && c != '\n') {
        if (length + 1 == size) answer = realloc(answer, size *= 2);
        if (answer) answer[length++] = (char)c;
    }
    if (!answer) out_of_memory();
    if (c == EOF && length == 0) rt_fail("the input ended before an answer was given", line);
    if (length && answer[length - 1] == '\r') length--;
    Text result = copy_part(answer, length);
    free(answer);
    return result;
}

int64_t rt_ask_number(Text prompt, int line) {
    for (;;) {
        Text answer = rt_ask(prompt, line);
        char *end;
        errno = 0;
        long long number = strtoll(answer, &end, 10);
        if (end != answer && errno == 0 && end[strspn(end, " \t")] == '\0') return number;
        puts("Please enter a whole number");
    }
}

/* Files, program inputs and other programs */
#ifdef _WIN32
static wchar_t *wide(Text text) {
    int size = MultiByteToWideChar(CP_UTF8, 0, text, -1, NULL, 0);
    wchar_t *result = rt_alloc((size_t)size * sizeof *result, false);
    MultiByteToWideChar(CP_UTF8, 0, text, -1, result, size);
    return result;
}
#endif

static FILE *open_file(Text path, Text mode) {
#ifdef _WIN32
    return _wfopen(wide(path), wide(mode));
#else
    return fopen(path, mode);
#endif
}

int64_t rt_file_exists(Text path) {
    FILE *file = open_file(path, "rb");
    if (file) fclose(file);
    return file != NULL;
}

Text rt_read(Text path, int line) {
    FILE *file = open_file(path, "rb");
    if (!file) rt_fail(rt_join("cannot read ", path), line);
    size_t size = 4096, length = 0, count;
    char *data = malloc(size);
    while (data && (count = fread(data + length, 1, size - length, file)) > 0) {
        length += count;
        if (length == size) data = realloc(data, size *= 2);
    }
    if (!data) out_of_memory();
    fclose(file);
    size_t start = length >= 3 && memcmp(data, "\xEF\xBB\xBF", 3) == 0 ? 3 : 0;
    Text result = copy_part(data + start, length - start);
    free(data);
    if (strlen(result) != length - start) rt_fail(rt_join(path, " is not a text file"), line);
    return result;
}

/* One cell of a CSV file. Moves the text to the comma or line end after it. */
static Text csv_cell(Text *text) {
    Text from = *text;
    if (*from != '"') {
        size_t length = strcspn(from, ",\n");
        *text = from + length;
        if (length && from[length] != ',' && from[length - 1] == '\r') length--;
        return copy_part(from, length);
    }
    Text close = ++from;
    while (*close && (*close != '"' || close[1] == '"')) close += *close == '"' ? 2 : 1;
    char *cell = rt_alloc(close - from + 1, false), *end = cell;
    for (; from < close; from += *from == '"' ? 2 : 1) *end++ = *from;
    *end = '\0';
    *text = close + strcspn(close, ",\n");
    return cell;
}

/* A CSV file as a list of maps. The first line holds the names of the columns. */
List *rt_read_csv(Text path, int line) {
    Text text = rt_read(path, line);
    List *rows = rt_list(0, true), *names = NULL;
    while (*text) {
        List *cells = rt_list(0, true);
        rt_list_add(cells, (int64_t)csv_cell(&text));
        while (*text == ',') {
            text++;
            rt_list_add(cells, (int64_t)csv_cell(&text));
        }
        if (*text) text++;
        if (cells->length == 1 && !*(Text)cells->items[0]) continue; /* an empty line */
        if (!names) {
            names = cells;
            continue;
        }
        if (cells->length > names->length) {
            rt_fail(rt_join(path, " has a row with more values than there are columns"), line);
        }
        Map *row = rt_map(true, true);
        for (int64_t i = 0; i < names->length; i++) {
            rt_map_set(row, names->items[i], i < cells->length ? cells->items[i] : (int64_t)"");
        }
        rt_list_add(rows, (int64_t)row);
    }
    return rows;
}

void rt_write(Text path, Text text, int line) {
    FILE *file = open_file(path, "wb");
    size_t length = strlen(text);
    bool written = file && fwrite(text, 1, length, file) == length;
    if (file && fclose(file)) written = false;
    if (!written) rt_fail(rt_join("cannot write ", path), line);
}

/* These give back whether they worked. */
int64_t rt_delete_file(Text path) {
#ifdef _WIN32
    return DeleteFileW(wide(path)) != 0;
#else
    return unlink(path) == 0;
#endif
}

int64_t rt_move_file(Text from, Text to) {
#ifdef _WIN32
    return MoveFileExW(wide(from), wide(to), MOVEFILE_REPLACE_EXISTING) != 0;
#else
    return rename(from, to) == 0;
#endif
}

int64_t rt_make_folder(Text path) {
#ifdef _WIN32
    return CreateDirectoryW(wide(path), NULL) || GetLastError() == ERROR_ALREADY_EXISTS;
#else
    return mkdir(path, 0777) == 0 || errno == EEXIST;
#endif
}

static int argument_count;
static char **argument_values;

void rt_start_arguments(int count, char **values) {
    argument_count = count;
    argument_values = values;
}

/* Tests. Each one runs in its own thread, so a test that fails can stop without ending the others. */
enum { TEST_STACK = 64 * 1024 * 1024 };
typedef void Test(void);
static int64_t passed, failed;

#ifdef _WIN32
static void end_test(void) {
    ExitThread(0);
}
#else
static int test_pipe[2];

/* Tells the main thread to go on. A test that failed stays where it is until the program ends. */
static void end_test(void) {
    if (write(test_pipe[1], "", 1) != 1) _Exit(1);
    for (;;) pause();
}
#endif

RARE static void test_failed(Text message, int line) {
    fputs("FAILED  ", stdout);
    fputs(test_name, stdout);
    if (line) {
        char place[32];
        write_text(place, sizeof place, ", line %d", line);
        fputs(place, stdout);
    }
    fputs(": ", stdout);
    fputs(message, stdout);
    fputs("\n", stdout);
    fflush(stdout);
    failed++;
    end_test();
    _Exit(1);
}

#ifdef _WIN32
static DWORD WINAPI start_test(void *test) {
#else
static void *start_test(void *test) {
#endif
    find_stack();
    ((Test *)test)();
    fputs("passed  ", stdout);
    fputs(test_name, stdout);
    fputs("\n", stdout);
    fflush(stdout);
    passed++;
    end_test();
    return 0;
}

void rt_test(Text name, Test *test) {
    char *base = stack_base;
    test_name = name;
#ifdef _WIN32
    HANDLE thread = CreateThread(NULL, TEST_STACK, start_test, (void *)test, STACK_SIZE_PARAM_IS_A_RESERVATION, NULL);
    if (!thread) out_of_memory();
    WaitForSingleObject(thread, INFINITE);
    CloseHandle(thread);
#else
    char done;
    pthread_attr_t settings;
    pthread_t thread;
    pthread_attr_init(&settings);
    pthread_attr_setstacksize(&settings, TEST_STACK);
    if (pipe(test_pipe) || pthread_create(&thread, &settings, start_test, (void *)test)) out_of_memory();
    while (read(test_pipe[0], &done, 1) != 1) {}
    close(test_pipe[0]);
    close(test_pipe[1]);
#endif
    test_name = NULL;
    stack_base = base;
}

/* Shows the totals. Gives back the exit code. */
int rt_tests_end(void) {
    char line[80];
    write_text(line, sizeof line, "%" PRId64 " passed, %" PRId64 " failed\n", passed, failed);
    fputs(line, stdout);
    fflush(stdout);
    return failed != 0;
}

/* Starts a built program. Functions that call themselves many times need a large stack: on Windows that is a
   setting of the program file, and elsewhere the program runs in a thread that has one. */
typedef int Start(int count, char **values);

#ifndef _WIN32
typedef struct Launch {
    Start *start;
    int count;
    char **values;
    int result;
} Launch;

static void *launch(void *data) {
    Launch *launch = data;
    launch->result = launch->start(launch->count, launch->values);
    return NULL;
}
#endif

int rt_main(int count, char **values, Start *start) {
#ifdef _WIN32
    wchar_t **parts = CommandLineToArgvW(GetCommandLineW(), &count);
    values = malloc((size_t)count * sizeof *values);
    for (int i = 0; i < count; i++) {
        int size = WideCharToMultiByte(CP_UTF8, 0, parts[i], -1, NULL, 0, NULL, NULL);
        values[i] = malloc((size_t)size);
        WideCharToMultiByte(CP_UTF8, 0, parts[i], -1, values[i], size, NULL, NULL);
    }
    return start(count - 1, values + 1);
#else
    Launch program = {start, count - 1, values + 1, 1};
    pthread_attr_t settings;
    pthread_t thread;
    pthread_attr_init(&settings);
    pthread_attr_setstacksize(&settings, 255 * 1024 * 1024);
    if (pthread_create(&thread, &settings, launch, &program)) return start(program.count, program.values);
    pthread_join(thread, NULL);
    return program.result;
#endif
}

List *rt_arguments(void) {
    List *list = rt_list(argument_count, true);
    for (int i = 0; i < argument_count; i++) rt_list_add(list, (int64_t)rt_copy(argument_values[i]));
    return list;
}

/* Runs another program, waits for it and gives back its exit code, or -1 if it cannot start.
   The input and output can be files; the output file also gets the error messages. */
static int64_t run_program(List *command, Text input, Text output) {
    fflush(stdout);
#ifdef _WIN32
    Text line = "";
    for (int64_t i = 0; i < command->length; i++) {
        Text part = (Text)command->items[i];
        if (!*part || strpbrk(part, " \t\"")) part = rt_join(rt_join("\"", rt_replace(part, "\"", "\\\"")), "\"");
        line = rt_join(rt_join(line, i ? " " : ""), part);
    }
    STARTUPINFOW start = {.cb = sizeof start};
    PROCESS_INFORMATION process;
    if (output) {
        SECURITY_ATTRIBUTES shared = {sizeof shared, NULL, TRUE};
        start.dwFlags = STARTF_USESTDHANDLES;
        start.hStdInput = CreateFileW(wide(*input ? input : "NUL"), GENERIC_READ, FILE_SHARE_READ, &shared,
                                      OPEN_EXISTING, 0, NULL);
        start.hStdOutput = start.hStdError = CreateFileW(wide(output), GENERIC_WRITE, FILE_SHARE_READ, &shared,
                                                         CREATE_ALWAYS, 0, NULL);
    }
    bool started = CreateProcessW(NULL, wide(line), NULL, NULL, TRUE, 0, NULL, NULL, &start, &process);
    if (output) {
        CloseHandle(start.hStdInput);
        CloseHandle(start.hStdOutput);
    }
    if (!started) return -1;
    DWORD code = 1;
    WaitForSingleObject(process.hProcess, INFINITE);
    GetExitCodeProcess(process.hProcess, &code);
    CloseHandle(process.hProcess);
    CloseHandle(process.hThread);
    return code;
#else
    char **values = rt_alloc((size_t)(command->length + 1) * sizeof *values, true);
    for (int64_t i = 0; i < command->length; i++) values[i] = (char *)command->items[i];
    pid_t child = fork();
    if (child == 0) {
        if (output && (!freopen(*input ? input : "/dev/null", "rb", stdin) || !freopen(output, "wb", stdout))) _exit(127);
        if (output) dup2(STDOUT_FILENO, STDERR_FILENO);
        execvp(values[0], values);
        _exit(127);
    }
    int status;
    if (child < 0 || waitpid(child, &status, 0) < 0 || !WIFEXITED(status)) return -1;
    return WEXITSTATUS(status) == 127 ? -1 : WEXITSTATUS(status);
#endif
}

int64_t rt_run_program(List *command) {
    return run_program(command, NULL, NULL);
}

int64_t rt_run_with_files(List *command, Text input, Text output) {
    return run_program(command, input, output);
}

/* Random numbers for games, not for passwords or security. */
uint64_t rt_random_bits(void) {
    static uint64_t state;
    if (!state) {
        struct timespec now;
        timespec_get(&now, TIME_UTC);
        state = ((uint64_t)now.tv_sec << 30) ^ (uint64_t)now.tv_nsec ^ (uint64_t)(uintptr_t)&now;
    }
    uint64_t z = (state += 0x9E3779B97F4A7C15u);
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9u;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBu;
    return z ^ (z >> 31);
}

int64_t rt_random(int64_t low, int64_t high, int line) {
    if (low > high) rt_fail("random needs the smaller number first", line);
    uint64_t count = (uint64_t)high - (uint64_t)low + 1;
    if (count == 0) return (int64_t)rt_random_bits();
    uint64_t limit = UINT64_MAX - UINT64_MAX % count, bits;
    do bits = rt_random_bits(); while (bits >= limit);
    return (int64_t)((uint64_t)low + bits % count);
}
