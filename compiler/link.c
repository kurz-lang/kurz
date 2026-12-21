/* AIPL's own linker. It turns the one object file that LLVM makes into a program file, so that building a
   program needs no Clang. It only handles what AIPL's code contains. For anything else it gives back the
   reason, and the compiler uses Clang instead.

   Windows: the object file is COFF and the program file is PE. The program uses functions of Windows itself
   (ucrtbase, kernel32, ws2_32 and shell32), which are found by name when the program starts.
   Linux and Mac: see further down. */
#ifndef _WIN32
#define _GNU_SOURCE /* for RTLD_DEFAULT */
#endif
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifdef _WIN32
#include <windows.h>
#endif

typedef const char *Text;

/* snprintf. On Windows this calls the function underneath it, which Windows itself has, as runtime.c does. */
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

/* Bytes that grow while they are written */
typedef struct Bytes {
    uint8_t *data;
    size_t length, size;
} Bytes;

static void reserve(Bytes *bytes, size_t length) {
    if (length <= bytes->size) return;
    bytes->size = length * 2 + 4096;
    bytes->data = realloc(bytes->data, bytes->size);
    if (!bytes->data) {
        fputs("error: out of memory\n", stderr);
        exit(1);
    }
}

static void put(Bytes *bytes, const void *data, size_t length) {
    reserve(bytes, bytes->length + length);
    memcpy(bytes->data + bytes->length, data, length);
    bytes->length += length;
}

static void put_zeros(Bytes *bytes, size_t length) {
    reserve(bytes, bytes->length + length);
    memset(bytes->data + bytes->length, 0, length);
    bytes->length += length;
}

static void put16(Bytes *bytes, uint16_t x) { put(bytes, &x, 2); }
static void put32(Bytes *bytes, uint32_t x) { put(bytes, &x, 4); }
static void put64(Bytes *bytes, uint64_t x) { put(bytes, &x, 8); }
static size_t align(size_t x, size_t to) { return (x + to - 1) / to * to; }
static void pad(Bytes *bytes, size_t to) { put_zeros(bytes, align(bytes->length, to) - bytes->length); }
static uint16_t get16(const uint8_t *p) { uint16_t x; memcpy(&x, p, 2); return x; }
static uint32_t get32(const uint8_t *p) { uint32_t x; memcpy(&x, p, 4); return x; }
static uint64_t get64(const uint8_t *p) { uint64_t x; memcpy(&x, p, 8); return x; }
static void set32(uint8_t *p, uint32_t x) { memcpy(p, &x, 4); }
static void set64(uint8_t *p, uint64_t x) { memcpy(p, &x, 8); }

/* ARM: the page part of an address, in an adrp instruction */
static void put_page(uint8_t *place, int64_t pages) {
    uint32_t x = get32(place) & 0x9F00001F;
    x |= ((uint32_t)pages & 3) << 29;
    x |= ((uint32_t)(pages >> 2) & 0x7FFFF) << 5;
    set32(place, x);
}

/* ARM: the low 12 bits of an address, in an add, load or store instruction */
static void put_low(uint8_t *place, uint64_t address, int shift) {
    uint32_t x = get32(place) & ~(0xFFFu << 10);
    set32(place, x | (uint32_t)((address & 0xFFF) >> shift) << 10);
}

static int64_t pages_between(uint64_t to, uint64_t from) { return ((int64_t)(to & ~0xFFFull) - (int64_t)(from & ~0xFFFull)) >> 12; }

#define E_SKIPPED (-1)
#define NO_SLOT 0xFFFFFFFFu
/* ARM: a jump through a place in the table of addresses */
static const uint32_t THUNK_ARM[] = {0x90000010, 0xF9400210, 0xD61F0200}; /* adrp, ldr, br x16 */

static bool fits(int64_t value, int bits) { return value >= -(1ll << (bits - 1)) && value < (1ll << (bits - 1)); }

#ifdef _WIN32

/* The parts of the program file, in this order */
enum { TEXT, RDATA, DATA, BSS, IDATA, PDATA, RELOC, PARTS };
static const char *PART_NAMES[PARTS] = {".text", ".rdata", ".data", ".bss", ".idata", ".pdata", ".reloc"};
static const uint32_t PART_FLAGS[PARTS] = {0x60000020, 0x40000040, 0xC0000040, 0xC0000080,
                                           0xC0000040, 0x40000040, 0x42000040};
#define IMAGE_BASE 0x140000000ull
#define SKIPPED (-1)

typedef struct Section {
    char name[256];
    uint32_t flags, size, data, relocations, relocation_count;
    int part;     /* or SKIPPED */
    uint32_t at;  /* where it starts in its part */
} Section;

typedef struct Import {
    char name[256];       /* as the object file calls it */
    char real_name[256];  /* as Windows calls it */
    int dll;
    bool needs_thunk;
    uint32_t slot, thunk; /* where its address is kept, and the jump to it, as RVAs */
    uint32_t hint_name;
} Import;

static const char *DLLS[] = {"ucrtbase.dll", "kernel32.dll", "ws2_32.dll", "shell32.dll"};
#define DLL_COUNT 4
/* Names that the C headers use for a function that Windows has under another name */
static const char *RENAMED[][2] = {{"_setjmp", "__intrinsic_setjmp"}};

typedef struct Linker {
    const uint8_t *object;
    size_t object_size;
    Section *sections;
    int section_count;
    const uint8_t *symbols;
    uint32_t symbol_count;
    const char *strings;
    Import *imports;
    int import_count;
    Bytes parts[PARTS];
    uint32_t sizes[PARTS]; /* in memory; .bss has no bytes in the file */
    uint32_t rvas[PARTS];
    uint32_t *symbol_rvas; /* 0 if unknown */
    uint8_t *symbol_kinds; /* 0 unknown, 1 address, 2 absolute */
    uint32_t chkstk, main_stub, entry, common_end;
    uint32_t *fixups; /* RVAs of 64-bit addresses, which Windows moves with the program */
    size_t fixup_count, fixup_size;
    char problem[300];
} Linker;

static bool failed(Linker *l, Text message, Text name) {
    if (!l->problem[0]) write_text(l->problem, sizeof l->problem, "%s%s", message, name ? name : "");
    return false;
}

static const uint8_t *symbol_at(Linker *l, uint32_t i) { return l->symbols + (size_t)i * 18; }

static void symbol_name(Linker *l, uint32_t i, char *name, size_t size) {
    const uint8_t *s = symbol_at(l, i);
    if (get32(s) == 0) write_text(name, size, "%s", l->strings + get32(s + 4));
    else write_text(name, size, "%.8s", (const char *)s);
}

static int find_import(Linker *l, Text name) {
    for (int i = 0; i < l->import_count; i++) {
        if (!strcmp(l->imports[i].name, name)) return i;
    }
    return -1;
}

/* Finds which part of Windows has the function, as the program will when it starts. */
static int add_import(Linker *l, Text name, bool needs_thunk) {
    int found = find_import(l, name);
    if (found < 0) {
        Text real_name = name;
        for (size_t r = 0; r < sizeof RENAMED / sizeof *RENAMED; r++) {
            if (!strcmp(name, RENAMED[r][0])) real_name = RENAMED[r][1];
        }
        int dll = -1;
        for (int d = 0; d < DLL_COUNT && dll < 0; d++) {
            HMODULE module = LoadLibraryExA(DLLS[d], NULL, LOAD_LIBRARY_SEARCH_SYSTEM32);
            if (module && GetProcAddress(module, real_name)) dll = d;
        }
        if (dll < 0) return -1;
        l->imports = realloc(l->imports, (size_t)(l->import_count + 1) * sizeof *l->imports);
        found = l->import_count++;
        memset(&l->imports[found], 0, sizeof *l->imports);
        write_text(l->imports[found].name, sizeof l->imports[found].name, "%s", name);
        write_text(l->imports[found].real_name, sizeof l->imports[found].real_name, "%s", real_name);
        l->imports[found].dll = dll;
    }
    if (needs_thunk) l->imports[found].needs_thunk = true;
    return found;
}

static bool read_object(Linker *l) {
    const uint8_t *o = l->object;
    if (l->object_size < 20 || get16(o) != 0x8664 || get16(o + 16) != 0) return failed(l, "not an x64 object file", NULL);
    l->section_count = get16(o + 2);
    uint32_t table = get32(o + 8);
    l->symbol_count = get32(o + 12);
    if ((size_t)table + (size_t)l->symbol_count * 18 + 4 > l->object_size) return failed(l, "a broken object file", NULL);
    l->symbols = o + table;
    l->strings = (const char *)(o + table + (size_t)l->symbol_count * 18);
    l->sections = calloc((size_t)l->section_count + 1, sizeof *l->sections);
    for (int i = 0; i < l->section_count; i++) {
        const uint8_t *h = o + 20 + (size_t)i * 40;
        Section *s = &l->sections[i];
        if (h[0] == '/') write_text(s->name, sizeof s->name, "%s", l->strings + atoi((const char *)h + 1));
        else write_text(s->name, sizeof s->name, "%.8s", (const char *)h);
        s->size = get32(h + 16);
        s->data = get32(h + 20);
        s->relocations = get32(h + 24);
        s->relocation_count = get16(h + 32);
        s->flags = get32(h + 36);
        if (s->flags & 0x01000000) return failed(l, "too many relocations in ", s->name);
        if (!strncmp(s->name, ".tls", 4) || !strncmp(s->name, ".CRT", 4)) return failed(l, "a section that is not supported: ", s->name);
        if ((s->flags & 0xA00) || !strncmp(s->name, ".debug", 6) || !strcmp(s->name, ".llvm_addrsig")) s->part = SKIPPED;
        else if (!strncmp(s->name, ".pdata", 6)) s->part = PDATA;
        else if (s->flags & 0x20) s->part = TEXT;
        else if (s->flags & 0x80) s->part = BSS;
        else if (s->flags & 0x80000000) s->part = DATA;
        else s->part = RDATA;
    }
    return true;
}

/* Puts the sections one after the other in their parts. */
static void place_sections(Linker *l) {
    for (int i = 0; i < l->section_count; i++) {
        Section *s = &l->sections[i];
        if (s->part == SKIPPED) continue;
        uint32_t power = (s->flags >> 20) & 0xF;
        size_t alignment = power ? (size_t)1 << (power - 1) : 16;
        if (s->part == BSS) {
            l->sizes[BSS] = (uint32_t)align(l->sizes[BSS], alignment);
            s->at = l->sizes[BSS];
            l->sizes[BSS] += s->size;
        } else {
            Bytes *part = &l->parts[s->part];
            pad(part, alignment);
            s->at = (uint32_t)part->length;
            if (s->data) put(part, l->object + s->data, s->size);
            else put_zeros(part, s->size);
        }
    }
}

/* What the program needs from outside: functions of Windows, two small helpers and room for shared variables */
static bool find_needs(Linker *l) {
    bool has_main = false;
    for (uint32_t i = 0; i < l->symbol_count; i += 1 + symbol_at(l, i)[17]) {
        const uint8_t *s = symbol_at(l, i);
        int16_t section = (int16_t)get16(s + 12);
        uint8_t kind = s[16];
        char name[256];
        symbol_name(l, i, name, sizeof name);
        if (section > 0 && !strcmp(name, "main") && kind == 2) has_main = true;
        if (section != 0 || kind != 2) continue;
        if (get32(s + 8)) continue; /* room for a shared variable, given later */
        if (!strcmp(name, "___chkstk_ms") || !strcmp(name, "__main") || !strcmp(name, "__ImageBase")) continue;
        bool is_pointer = !strncmp(name, "__imp_", 6);
        if (add_import(l, is_pointer ? name + 6 : name, !is_pointer) < 0) return failed(l, "a function that Windows does not have: ", name);
    }
    if (!has_main) return failed(l, "no main function", NULL);
    if (add_import(l, "exit", false) < 0) return failed(l, "Windows has no exit function", NULL);
    return true;
}

/* Machine code: the helpers and the start of the program. The addresses are filled in later. */
static const uint8_t CHKSTK[] = {0x51, 0x50, 0x48, 0x3D, 0x00, 0x10, 0x00, 0x00, 0x48, 0x8D, 0x4C, 0x24, 0x18, 0x72, 0x19,
                                 0x48, 0x81, 0xE9, 0x00, 0x10, 0x00, 0x00, 0x48, 0x83, 0x09, 0x00, 0x48, 0x2D, 0x00, 0x10,
                                 0x00, 0x00, 0x48, 0x3D, 0x00, 0x10, 0x00, 0x00, 0x77, 0xE7, 0x48, 0x29, 0xC1, 0x48, 0x83,
                                 0x09, 0x00, 0x58, 0x59, 0xC3};
static const uint8_t ENTRY[] = {0x48, 0x83, 0xEC, 0x28, 0x31, 0xC9, 0x31, 0xD2, 0xE8, 0, 0, 0, 0, 0x89, 0xC1, 0xFF, 0x15, 0, 0, 0, 0, 0xCC};
static const uint8_t ENTRY_UNWIND[] = {0x01, 0x04, 0x01, 0x00, 0x04, 0x42, 0x00, 0x00};

static void add_code(Linker *l) {
    Bytes *text = &l->parts[TEXT];
    pad(text, 16);
    l->chkstk = (uint32_t)text->length;
    put(text, CHKSTK, sizeof CHKSTK);
    pad(text, 16);
    l->main_stub = (uint32_t)text->length;
    put16(text, 0xC3);
    text->length--; /* only the ret */
    pad(text, 16);
    l->entry = (uint32_t)text->length;
    put(text, ENTRY, sizeof ENTRY);
    for (int i = 0; i < l->import_count; i++) {
        if (!l->imports[i].needs_thunk) continue;
        pad(text, 8);
        l->imports[i].thunk = (uint32_t)text->length;
        static const uint8_t JUMP[] = {0xFF, 0x25, 0, 0, 0, 0};
        put(text, JUMP, sizeof JUMP);
    }
}

/* The tables that tell Windows which functions the program needs: per part of Windows, a list of names, and
   the list of addresses that Windows fills in. */
static uint32_t idata_layout(Linker *l, uint32_t *descriptors_size, uint32_t *slots_at, uint32_t *slots_size) {
    int used = 0;
    for (int d = 0; d < DLL_COUNT; d++) {
        for (int i = 0; i < l->import_count; i++) {
            if (l->imports[i].dll == d) {
                used++;
                break;
            }
        }
    }
    *descriptors_size = (uint32_t)(used + 1) * 20;
    uint32_t lists = (uint32_t)align(*descriptors_size, 8);
    uint32_t list_size = (uint32_t)(l->import_count + used) * 8;
    *slots_at = lists + list_size;
    *slots_size = list_size;
    return *slots_at + list_size;
}

static void build_idata(Linker *l) {
    uint32_t descriptors_size, slots_at, slots_size;
    uint32_t names_at = idata_layout(l, &descriptors_size, &slots_at, &slots_size);
    uint32_t lists_at = (uint32_t)align(descriptors_size, 8), rva = l->rvas[IDATA];
    Bytes names = {0};
    uint32_t dll_names[DLL_COUNT];
    for (int i = 0; i < l->import_count; i++) {
        Import *import = &l->imports[i];
        pad(&names, 2);
        import->hint_name = rva + names_at + (uint32_t)names.length;
        put16(&names, 0);
        put(&names, import->real_name, strlen(import->real_name) + 1);
    }
    for (int d = 0; d < DLL_COUNT; d++) {
        dll_names[d] = rva + names_at + (uint32_t)names.length;
        put(&names, DLLS[d], strlen(DLLS[d]) + 1);
    }
    Bytes *idata = &l->parts[IDATA];
    Bytes lists = {0};
    for (int d = 0; d < DLL_COUNT; d++) {
        uint32_t first = (uint32_t)lists.length;
        bool any = false;
        for (int i = 0; i < l->import_count; i++) {
            if (l->imports[i].dll != d) continue;
            any = true;
            l->imports[i].slot = rva + slots_at + (uint32_t)lists.length;
            put64(&lists, l->imports[i].hint_name);
        }
        if (!any) continue;
        put64(&lists, 0);
        put32(idata, rva + lists_at + first); /* the names */
        put32(idata, 0);
        put32(idata, 0);
        put32(idata, dll_names[d]);
        put32(idata, rva + slots_at + first); /* the addresses */
    }
    put_zeros(idata, 20);
    pad(idata, 8);
    put(idata, lists.data, lists.length); /* the names of the functions */
    put(idata, lists.data, lists.length); /* where their addresses go: the same until Windows fills them in */
    put(idata, names.data, names.length);
    free(lists.data);
    free(names.data);
}

/* Where each symbol is, as an RVA */
static bool find_symbols(Linker *l) {
    l->symbol_rvas = calloc(l->symbol_count + 1, sizeof *l->symbol_rvas);
    l->symbol_kinds = calloc(l->symbol_count + 1, 1);
    uint32_t common = (uint32_t)align(l->sizes[BSS], 16);
    for (uint32_t i = 0; i < l->symbol_count; i += 1 + symbol_at(l, i)[17]) {
        const uint8_t *s = symbol_at(l, i);
        int16_t section = (int16_t)get16(s + 12);
        uint32_t value = get32(s + 8);
        uint8_t kind = s[16];
        char name[256];
        symbol_name(l, i, name, sizeof name);
        if (section > 0) {
            if (section > l->section_count) return failed(l, "a broken symbol: ", name);
            Section *in = &l->sections[section - 1];
            if (in->part == SKIPPED) continue;
            l->symbol_rvas[i] = l->rvas[in->part] + in->at + value;
            l->symbol_kinds[i] = 1;
        } else if (section == -1) {
            l->symbol_rvas[i] = value;
            l->symbol_kinds[i] = 2;
        } else if (section == 0 && kind == 2 && value) { /* a shared variable without a value */
            common = (uint32_t)align(common, value >= 16 ? 16 : 8);
            l->symbol_rvas[i] = l->rvas[BSS] + common;
            l->symbol_kinds[i] = 1;
            common += value;
        } else if (section == 0 && kind == 2) {
            int found;
            if (!strcmp(name, "___chkstk_ms")) l->symbol_rvas[i] = l->rvas[TEXT] + l->chkstk;
            else if (!strcmp(name, "__main")) l->symbol_rvas[i] = l->rvas[TEXT] + l->main_stub;
            else if (!strcmp(name, "__ImageBase")) l->symbol_rvas[i] = 0;
            else if (!strncmp(name, "__imp_", 6) && (found = find_import(l, name + 6)) >= 0) l->symbol_rvas[i] = l->imports[found].slot;
            else if ((found = find_import(l, name)) >= 0) l->symbol_rvas[i] = l->rvas[TEXT] + l->imports[found].thunk;
            else return failed(l, "an unknown symbol: ", name);
            l->symbol_kinds[i] = 1;
        }
    }
    /* weak symbols take the place of their default */
    for (uint32_t i = 0; i < l->symbol_count; i += 1 + symbol_at(l, i)[17]) {
        const uint8_t *s = symbol_at(l, i);
        if (s[16] == 105 && s[17] > 0) {
            uint32_t target = get32(s + 18);
            if (target >= l->symbol_count || !l->symbol_kinds[target]) return failed(l, "a weak symbol without a default", NULL);
            l->symbol_rvas[i] = l->symbol_rvas[target];
            l->symbol_kinds[i] = l->symbol_kinds[target];
        }
    }
    if (common > l->sizes[BSS]) l->common_end = common;
    return true;
}

static void add_fixup(Linker *l, uint32_t rva) {
    if (l->fixup_count == l->fixup_size) {
        l->fixup_size = l->fixup_size ? l->fixup_size * 2 : 1024;
        l->fixups = realloc(l->fixups, l->fixup_size * sizeof *l->fixups);
    }
    l->fixups[l->fixup_count++] = rva;
}

/* Fills in the addresses that the object file left open. */
static bool relocate(Linker *l) {
    for (int i = 0; i < l->section_count; i++) {
        Section *s = &l->sections[i];
        if (s->part == SKIPPED || !s->relocation_count) continue;
        if (s->part == BSS) return failed(l, "relocations in empty memory", NULL);
        uint8_t *bytes = l->parts[s->part].data + s->at;
        uint32_t base = l->rvas[s->part] + s->at;
        for (uint32_t r = 0; r < s->relocation_count; r++) {
            const uint8_t *entry = l->object + s->relocations + (size_t)r * 10;
            uint32_t offset = get32(entry), symbol = get32(entry + 4);
            uint16_t type = get16(entry + 8);
            if (symbol >= l->symbol_count || offset + 4 > s->size) return failed(l, "a broken relocation", NULL);
            if (!l->symbol_kinds[symbol] && type != 0) {
                char name[256];
                symbol_name(l, symbol, name, sizeof name);
                return failed(l, "a relocation to something left out: ", name);
            }
            uint64_t target = l->symbol_rvas[symbol];
            bool absolute = l->symbol_kinds[symbol] == 2;
            uint8_t *place = bytes + offset;
            uint32_t here = base + offset;
            switch (type) {
            case 0: break;
            case 1: /* a 64-bit address */
                if (offset + 8 > s->size) return failed(l, "a broken relocation", NULL);
                set64(place, get64(place) + target + (absolute ? 0 : IMAGE_BASE));
                if (!absolute) add_fixup(l, here);
                break;
            case 3: /* an RVA */
                set32(place, get32(place) + (uint32_t)target);
                break;
            case 4: case 5: case 6: case 7: case 8: case 9: { /* relative to the end of the instruction */
                if (absolute) return failed(l, "a relative jump to a fixed number", NULL);
                int64_t distance = (int64_t)target - (int64_t)(here + 4 + (type - 4));
                int64_t value = (int32_t)get32(place) + distance;
                if (value != (int32_t)value) return failed(l, "a jump that is too far", NULL);
                set32(place, (uint32_t)(int32_t)value);
                break;
            }
            default: {
                char number[16];
                write_text(number, sizeof number, "%u", type);
                return failed(l, "a relocation of type ", number);
            }
            }
        }
    }
    return true;
}

static void fill_code(Linker *l) {
    uint8_t *text = l->parts[TEXT].data;
    uint32_t text_rva = l->rvas[TEXT];
    uint32_t main_rva = 0;
    for (uint32_t i = 0; i < l->symbol_count; i += 1 + symbol_at(l, i)[17]) {
        char name[256];
        symbol_name(l, i, name, sizeof name);
        if ((int16_t)get16(symbol_at(l, i) + 12) > 0 && symbol_at(l, i)[16] == 2 && !strcmp(name, "main")) main_rva = l->symbol_rvas[i];
    }
    uint32_t at = l->entry;
    set32(text + at + 9, main_rva - (text_rva + at + 13));
    set32(text + at + 17, l->imports[find_import(l, "exit")].slot - (text_rva + at + 21));
    for (int i = 0; i < l->import_count; i++) {
        if (l->imports[i].needs_thunk) {
            uint32_t thunk = l->imports[i].thunk;
            set32(text + thunk + 2, l->imports[i].slot - (text_rva + thunk + 6));
        }
    }
}

static int compare_numbers(const void *a, const void *b) {
    uint32_t x = *(const uint32_t *)a, y = *(const uint32_t *)b;
    return (x > y) - (x < y);
}

/* The list of 64-bit addresses, in blocks of 4 KB, so that Windows can load the program anywhere */
static void build_reloc(Linker *l) {
    Bytes *out = &l->parts[RELOC];
    qsort(l->fixups, l->fixup_count, sizeof *l->fixups, compare_numbers);
    for (size_t i = 0; i < l->fixup_count;) {
        uint32_t page = l->fixups[i] & ~0xFFFu;
        size_t start = out->length, count = 0;
        put32(out, page);
        put32(out, 0);
        while (i < l->fixup_count && (l->fixups[i] & ~0xFFFu) == page) {
            put16(out, (uint16_t)(0xA000 | (l->fixups[i] & 0xFFF)));
            i++, count++;
        }
        if (count % 2) put16(out, 0);
        set32(out->data + start + 4, (uint32_t)(out->length - start));
    }
}

static bool write_program(Linker *l, Text program, int64_t stack, uint32_t idata_descriptors, uint32_t slots_at, uint32_t slots_size) {
    int count = 0;
    for (int p = 0; p < PARTS; p++) count += l->sizes[p] > 0;
    uint32_t headers = (uint32_t)align(0x40 + 4 + 20 + 240 + (size_t)count * 40, 0x200);
    Bytes out = {0};
    put_zeros(&out, 0x40);
    out.data[0] = 'M', out.data[1] = 'Z';
    set32(out.data + 0x3C, 0x40);
    put(&out, "PE\0\0", 4);
    put16(&out, 0x8664);
    put16(&out, (uint16_t)count);
    put32(&out, 0);
    put32(&out, 0);
    put32(&out, 0);
    put16(&out, 240);
    put16(&out, 0x22); /* a program, which can use more than 2 GB */
    uint32_t image_size = 0, code_size = 0, data_size = 0, empty_size = 0;
    for (int p = 0; p < PARTS; p++) {
        if (!l->sizes[p]) continue;
        image_size = l->rvas[p] + (uint32_t)align(l->sizes[p], 0x1000);
        if (p == TEXT) code_size += (uint32_t)align(l->sizes[p], 0x200);
        else if (p == BSS) empty_size += (uint32_t)align(l->sizes[p], 0x200);
        else data_size += (uint32_t)align(l->sizes[p], 0x200);
    }
    put16(&out, 0x20B);
    put16(&out, 14);
    put32(&out, code_size);
    put32(&out, data_size);
    put32(&out, empty_size);
    put32(&out, l->rvas[TEXT] + l->entry);
    put32(&out, l->rvas[TEXT]);
    put64(&out, IMAGE_BASE);
    put32(&out, 0x1000);
    put32(&out, 0x200);
    put16(&out, 6), put16(&out, 0), put16(&out, 0), put16(&out, 0), put16(&out, 6), put16(&out, 0);
    put32(&out, 0);
    put32(&out, image_size);
    put32(&out, headers);
    put32(&out, 0);
    put16(&out, 3);      /* a console program */
    put16(&out, 0x8160); /* can be loaded anywhere, memory that is data cannot run */
    put64(&out, (uint64_t)stack);
    put64(&out, 0x1000);
    put64(&out, 0x100000);
    put64(&out, 0x1000);
    put32(&out, 0);
    put32(&out, 16);
    uint32_t directories[16][2] = {{0}};
    directories[1][0] = l->rvas[IDATA], directories[1][1] = idata_descriptors;
    if (l->sizes[PDATA]) directories[3][0] = l->rvas[PDATA], directories[3][1] = l->sizes[PDATA];
    if (l->sizes[RELOC]) directories[5][0] = l->rvas[RELOC], directories[5][1] = l->sizes[RELOC];
    directories[12][0] = l->rvas[IDATA] + slots_at, directories[12][1] = slots_size;
    for (int d = 0; d < 16; d++) put32(&out, directories[d][0]), put32(&out, directories[d][1]);
    uint32_t file_at = headers;
    for (int p = 0; p < PARTS; p++) {
        if (!l->sizes[p]) continue;
        char name[8] = {0};
        memcpy(name, PART_NAMES[p], strlen(PART_NAMES[p]));
        put(&out, name, 8);
        put32(&out, l->sizes[p]);
        put32(&out, l->rvas[p]);
        uint32_t raw = p == BSS ? 0 : (uint32_t)align(l->sizes[p], 0x200);
        put32(&out, raw);
        put32(&out, raw ? file_at : 0);
        put32(&out, 0), put32(&out, 0), put16(&out, 0), put16(&out, 0);
        put32(&out, PART_FLAGS[p]);
        file_at += raw;
    }
    pad(&out, 0x200);
    for (int p = 0; p < PARTS; p++) {
        if (!l->sizes[p] || p == BSS) continue;
        put(&out, l->parts[p].data, l->parts[p].length);
        put_zeros(&out, l->sizes[p] - l->parts[p].length);
        pad(&out, 0x200);
    }
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, program, -1, wide, 4096);
    FILE *file = _wfopen(wide, L"wb");
    if (!file) return failed(l, "cannot write ", program);
    bool written = fwrite(out.data, 1, out.length, file) == out.length;
    written = fclose(file) == 0 && written;
    free(out.data);
    return written || failed(l, "cannot write ", program);
}

/* Gives back "" if it worked, and otherwise why not. */
static Text link_windows(Text object, Text program, int64_t stack) {
    static Linker l;
    for (int p = 0; p < PARTS; p++) free(l.parts[p].data);
    free(l.sections), free(l.imports), free(l.symbol_rvas), free(l.symbol_kinds), free(l.fixups);
    memset(&l, 0, sizeof l);
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, object, -1, wide, 4096);
    FILE *file = _wfopen(wide, L"rb");
    if (!file) return "cannot read the object file";
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fseek(file, 0, SEEK_SET);
    uint8_t *data = malloc((size_t)size + 1);
    bool complete = data && fread(data, 1, (size_t)size, file) == (size_t)size;
    fclose(file);
    if (!complete) return "cannot read the object file";
    l.object = data;
    l.object_size = (size_t)size;
    uint32_t descriptors = 0, slots_at = 0, slots_size = 0;
    bool worked = read_object(&l) && find_needs(&l);
    if (worked) {
        place_sections(&l);
        add_code(&l);
        /* the start of the program has its own unwind information */
        pad(&l.parts[RDATA], 4);
        uint32_t unwind = (uint32_t)l.parts[RDATA].length;
        put(&l.parts[RDATA], ENTRY_UNWIND, sizeof ENTRY_UNWIND);
        /* the size of the import tables, from a first try */
        build_idata(&l);
        uint32_t idata_size = (uint32_t)l.parts[IDATA].length;
        l.parts[IDATA].length = 0;
        /* shared variables without a value come after the rest of .bss */
        uint32_t common = 0;
        for (uint32_t i = 0; i < l.symbol_count; i += 1 + symbol_at(&l, i)[17]) {
            const uint8_t *s = symbol_at(&l, i);
            if ((int16_t)get16(s + 12) == 0 && s[16] == 2 && get32(s + 8)) common += (uint32_t)align(get32(s + 8), 16);
        }
        uint32_t bss_sections = l.sizes[BSS];
        l.sizes[TEXT] = (uint32_t)l.parts[TEXT].length;
        l.sizes[RDATA] = (uint32_t)l.parts[RDATA].length;
        l.sizes[DATA] = (uint32_t)l.parts[DATA].length;
        l.sizes[BSS] = common ? (uint32_t)align(bss_sections, 16) + common : bss_sections;
        l.sizes[IDATA] = idata_size;
        l.sizes[PDATA] = (uint32_t)l.parts[PDATA].length + 12;
        l.sizes[RELOC] = 1; /* worked out at the end; it comes last */
        uint32_t rva = 0x1000;
        for (int p = 0; p < PARTS; p++) {
            if (!l.sizes[p]) continue;
            l.rvas[p] = rva;
            rva += (uint32_t)align(l.sizes[p], 0x1000);
        }
        build_idata(&l);
        idata_layout(&l, &descriptors, &slots_at, &slots_size);
        uint32_t all_bss = l.sizes[BSS];
        l.sizes[BSS] = bss_sections;
        worked = find_symbols(&l) && relocate(&l);
        l.sizes[BSS] = all_bss;
        if (worked) {
            fill_code(&l);
            put32(&l.parts[PDATA], l.rvas[TEXT] + l.entry);
            put32(&l.parts[PDATA], l.rvas[TEXT] + l.entry + (uint32_t)sizeof ENTRY);
            put32(&l.parts[PDATA], l.rvas[RDATA] + unwind);
            build_reloc(&l);
            l.sizes[RELOC] = (uint32_t)l.parts[RELOC].length;
            worked = write_program(&l, program, stack, descriptors, slots_at, slots_size);
        }
    }
    free(data);
    l.object = NULL;
    return worked ? "" : l.problem;
}
#endif

/* Linux: the object file and the program file are both ELF. The program uses the C library of the system
   (glibc), which the system's loader joins to it when it starts. With LINK_TEST this part also builds on
   other systems, to test it there. */
#if defined(__linux__) || defined(LINK_TEST)
#ifdef __linux__
#include <dlfcn.h>
#include <sys/stat.h>
#include <unistd.h>
#endif

enum { E_TEXT, E_RODATA, E_DATA, E_BSS, E_PARTS };
#define E_BASE 0x400000ull
#define E_PAGE 0x10000ull /* the largest page size of Linux, so that the program loads on every system */

static const char *LIBRARIES[] = {"libc.so.6", "libm.so.6", "libpthread.so.0", "libdl.so.2"};
#define LIBRARY_COUNT 4

typedef struct ElfSection {
    uint32_t type, link, info;
    uint64_t flags, offset, size, alignment;
    int part;    /* or E_SKIPPED */
    uint64_t at; /* where it starts in its part */
} ElfSection;

typedef struct ElfImport {
    char name[256];
    int library;
    bool weak, needs_thunk;
    uint32_t slot;  /* its place in the table of addresses, or NO_SLOT */
    uint64_t thunk; /* where the jump to it is, in the code */
} ElfImport;

typedef struct ElfLinker {
    const uint8_t *object;
    size_t object_size;
    bool arm;
    ElfSection *sections;
    uint32_t section_count;
    const uint8_t *symbols;
    uint32_t symbol_count;
    const char *strings;
    uint64_t *addresses; /* of each symbol */
    uint8_t *known;      /* 0 unknown, 1 known, 2 from the system */
    int *import_of;      /* for symbols from the system */
    uint32_t *slot_of;   /* the place in the table of addresses, or NO_SLOT */
    ElfImport *imports;
    int import_count;
    uint32_t slot_count;
    int dynamic_relocations;
    Bytes parts[E_PARTS];
    uint64_t sizes[E_PARTS], starts[E_PARTS];
    uint64_t main_address, got;
    int (*find)(Text name); /* which library has it, or -1 */
    char problem[300];
} ElfLinker;

static bool elf_failed(ElfLinker *l, Text message, Text name) {
    if (!l->problem[0]) write_text(l->problem, sizeof l->problem, "%s%s", message, name ? name : "");
    return false;
}

static const uint8_t *elf_symbol(ElfLinker *l, uint32_t i) { return l->symbols + (size_t)i * 24; }
static Text elf_symbol_name(ElfLinker *l, uint32_t i) { return l->strings + get32(elf_symbol(l, i)); }
static uint16_t elf_symbol_section(ElfLinker *l, uint32_t i) { return get16(elf_symbol(l, i) + 6); }

static bool elf_read(ElfLinker *l) {
    const uint8_t *o = l->object;
    if (l->object_size < 64 || memcmp(o, "\177ELF\2\1", 6) != 0 || get16(o + 16) != 1) return elf_failed(l, "not an ELF object file", NULL);
    uint16_t machine = get16(o + 18);
    if (machine != 62 && machine != 183) return elf_failed(l, "an object file for another processor", NULL);
    l->arm = machine == 183;
    uint64_t table = get64(o + 0x28);
    l->section_count = get16(o + 0x3C);
    if (get16(o + 0x3A) != 64 || get16(o + 0x3E) >= l->section_count || table + (uint64_t)l->section_count * 64 > l->object_size)
        return elf_failed(l, "a broken object file", NULL);
    l->sections = calloc(l->section_count + 1, sizeof *l->sections);
    const uint8_t *names_header = o + table + (size_t)get16(o + 0x3E) * 64;
    const char *names = (const char *)o + get64(names_header + 24);
    for (uint32_t i = 0; i < l->section_count; i++) {
        const uint8_t *h = o + table + (size_t)i * 64;
        ElfSection *s = &l->sections[i];
        Text name = names + get32(h);
        s->type = get32(h + 4);
        s->flags = get64(h + 8);
        s->offset = get64(h + 24);
        s->size = get64(h + 32);
        s->link = get32(h + 40);
        s->info = get32(h + 44);
        s->alignment = get64(h + 48) ? get64(h + 48) : 1;
        s->part = E_SKIPPED;
        if (s->type != 8 && s->offset + s->size > l->object_size) return elf_failed(l, "a broken object file", NULL);
        if (s->type == 2) {
            if (s->link >= l->section_count) return elf_failed(l, "a broken object file", NULL);
            l->symbols = o + s->offset;
            l->symbol_count = (uint32_t)(s->size / 24);
            l->strings = (const char *)o + get64(o + table + (size_t)s->link * 64 + 24);
        }
        if (!(s->flags & 2)) continue; /* not loaded into memory */
        if (s->flags & 0x400) return elf_failed(l, "a section that is not supported: ", name); /* one per thread */
        if (s->type == 14 || s->type == 15 || s->type == 16) return elf_failed(l, "a section that is not supported: ", name);
        if (!strcmp(name, ".eh_frame") || s->type == 0x70000001) continue; /* unwind information, which AIPL does not use */
        if (s->alignment > 4096) return elf_failed(l, "a section that is aligned too much: ", name);
        if (s->type == 8) s->part = E_BSS;
        else if (s->type != 1) return elf_failed(l, "a section that is not supported: ", name);
        else if (s->flags & 4) s->part = E_TEXT;
        else if (s->flags & 1) s->part = E_DATA;
        else s->part = E_RODATA;
    }
    if (!l->symbols) return elf_failed(l, "an object file without symbols", NULL);
    return true;
}

static int elf_find_import(ElfLinker *l, Text name) {
    for (int i = 0; i < l->import_count; i++) {
        if (!strcmp(l->imports[i].name, name)) return i;
    }
    return -1;
}

/* Gives back the import, -1 if no library has it, or -2 for a weak symbol that no library has */
static int elf_add_import(ElfLinker *l, Text name, bool weak) {
    int found = elf_find_import(l, name);
    if (found >= 0) return found;
    int library = l->find(name);
    if (library < 0) return weak ? -2 : -1;
    l->imports = realloc(l->imports, (size_t)(l->import_count + 1) * sizeof *l->imports);
    ElfImport *import = &l->imports[l->import_count];
    memset(import, 0, sizeof *import);
    write_text(import->name, sizeof import->name, "%s", name);
    import->library = library;
    import->weak = weak;
    import->slot = NO_SLOT;
    return l->import_count++;
}

/* The symbols that the system gives */
static bool elf_find_needs(ElfLinker *l) {
    l->addresses = calloc(l->symbol_count + 1, sizeof *l->addresses);
    l->known = calloc(l->symbol_count + 1, 1);
    l->import_of = calloc(l->symbol_count + 1, sizeof *l->import_of);
    l->slot_of = malloc((l->symbol_count + 1) * sizeof *l->slot_of);
    bool has_main = false;
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        l->slot_of[i] = NO_SLOT;
        l->import_of[i] = -1;
        const uint8_t *s = elf_symbol(l, i);
        uint8_t bind = s[4] >> 4, type = s[4] & 15;
        uint16_t section = elf_symbol_section(l, i);
        Text name = elf_symbol_name(l, i);
        if (type == 6) return elf_failed(l, "a variable per thread: ", name);
        if (type == 10) return elf_failed(l, "a symbol that is not supported: ", name);
        if (section != 0 && section < 0xFF00 && bind == 1 && !strcmp(name, "main")) has_main = true;
        if (section != 0 || i == 0 || !name[0]) continue;
        int found = elf_add_import(l, name, bind == 2);
        if (found == -1) return elf_failed(l, "a function that Linux does not have: ", name);
        if (found == -2) l->known[i] = 1; /* a weak symbol that no one gives: 0 */
        else l->known[i] = 2, l->import_of[i] = found;
    }
    if (!has_main) return elf_failed(l, "no main function", NULL);
    int start = elf_add_import(l, "__libc_start_main", false);
    if (start < 0) return elf_failed(l, "the C library of this system has no __libc_start_main", NULL);
    l->imports[start].slot = l->slot_count++;
    return true;
}

/* The kinds of relocation, by what they need */
enum { R_NONE, R_ABSOLUTE64, R_ABSOLUTE32, R_ABSOLUTE32_SIGNED, R_RELATIVE32, R_RELATIVE64, R_CALL, R_GOT, R_PAGE,
       R_PAGE_OFFSET, R_GOT_PAGE, R_GOT_OFFSET, R_BRANCH19, R_BRANCH14, R_UNKNOWN };

static int relocation_kind(ElfLinker *l, uint32_t type) {
    if (!l->arm) {
        switch (type) {
        case 0: return R_NONE;
        case 1: return R_ABSOLUTE64;
        case 2: return R_RELATIVE32;
        case 4: return R_CALL;
        case 9: case 41: case 42: return R_GOT;
        case 10: return R_ABSOLUTE32;
        case 11: return R_ABSOLUTE32_SIGNED;
        case 24: return R_RELATIVE64;
        }
    } else {
        switch (type) {
        case 0: return R_NONE;
        case 257: return R_ABSOLUTE64;
        case 258: return R_ABSOLUTE32;
        case 260: return R_RELATIVE64;
        case 261: return R_RELATIVE32;
        case 275: case 276: return R_PAGE;
        case 277: case 278: case 284: case 285: case 286: case 299: return R_PAGE_OFFSET;
        case 279: return R_BRANCH14;
        case 280: return R_BRANCH19;
        case 282: case 283: return R_CALL;
        case 311: return R_GOT_PAGE;
        case 312: return R_GOT_OFFSET;
        }
    }
    return R_UNKNOWN;
}

static bool is_got(int kind) { return kind == R_GOT || kind == R_GOT_PAGE || kind == R_GOT_OFFSET; }

/* Goes over every relocation once, to find what needs a jump, a place in the table of addresses, or an
   address that the system's loader fills in. */
static bool elf_plan(ElfLinker *l) {
    for (uint32_t i = 0; i < l->section_count; i++) {
        ElfSection *r = &l->sections[i];
        if (r->type == 9) return elf_failed(l, "relocations without addends", NULL);
        if (r->type != 4 || r->info >= l->section_count || l->sections[r->info].part == E_SKIPPED) continue;
        ElfSection *target = &l->sections[r->info];
        for (uint64_t at = 0; at + 24 <= r->size; at += 24) {
            const uint8_t *entry = l->object + r->offset + at;
            uint64_t info = get64(entry + 8);
            uint32_t symbol = (uint32_t)(info >> 32), type = (uint32_t)info;
            if (symbol >= l->symbol_count) return elf_failed(l, "a broken relocation", NULL);
            int kind = relocation_kind(l, type);
            if (kind == R_UNKNOWN) {
                char number[16];
                write_text(number, sizeof number, "%u", type);
                return elf_failed(l, "a relocation of type ", number);
            }
            if (kind == R_NONE) continue;
            if (target->part == E_BSS) return elf_failed(l, "relocations in empty memory", NULL);
            int import = l->import_of[symbol];
            if (is_got(kind) && l->slot_of[symbol] == NO_SLOT) {
                if (import >= 0 && l->imports[import].slot == NO_SLOT) l->imports[import].slot = l->slot_count++;
                l->slot_of[symbol] = import >= 0 ? l->imports[import].slot : l->slot_count++;
            }
            if (import < 0) continue;
            ElfImport *from = &l->imports[import];
            if (kind == R_CALL) {
                from->needs_thunk = true;
                if (from->slot == NO_SLOT) from->slot = l->slot_count++;
            } else if (kind == R_ABSOLUTE64) {
                if (target->part != E_DATA) return elf_failed(l, "an address from the system in memory that cannot change: ", from->name);
                l->dynamic_relocations++;
            } else if (!is_got(kind)) {
                return elf_failed(l, "a variable of the system that is used directly: ", from->name);
            }
        }
    }
    for (int i = 0; i < l->import_count; i++) l->dynamic_relocations += l->imports[i].slot != NO_SLOT;
    return true;
}

/* The start of the program, which hands main to the C library, as C programs start. The addresses are
   filled in later. */
static const uint8_t START_X64[] = {0x31, 0xED,                   /* xor ebp, ebp */
                                    0x49, 0x89, 0xD1,             /* mov r9, rdx: what the loader runs at the end */
                                    0x5E,                         /* pop rsi: argc */
                                    0x48, 0x89, 0xE2,             /* mov rdx, rsp: argv */
                                    0x48, 0x83, 0xE4, 0xF0,       /* and rsp, -16 */
                                    0x50, 0x54,                   /* push rax, push rsp */
                                    0x45, 0x31, 0xC0, 0x31, 0xC9, /* xor r8d, r8d; xor ecx, ecx */
                                    0x48, 0x8D, 0x3D, 0, 0, 0, 0, /* lea rdi, [main] */
                                    0xFF, 0x15, 0, 0, 0, 0,       /* call [__libc_start_main] */
                                    0xF4};                        /* hlt */
static const uint32_t START_ARM[] = {0xD280001D, 0xD280001E, /* mov x29, 0; mov x30, 0 */
                                     0xAA0003E5,             /* mov x5, x0: what the loader runs at the end */
                                     0xF94003E1,             /* ldr x1, [sp]: argc */
                                     0x910023E2,             /* add x2, sp, 8: argv */
                                     0x910003E6,             /* mov x6, sp */
                                     0x90000000, 0x91000000, /* adrp x0, main; add x0, x0, main */
                                     0xD2800003, 0xD2800004, /* mov x3, 0; mov x4, 0 */
                                     0x90000010, 0xF9400210, /* adrp x16, slot; ldr x16, [x16, slot] */
                                     0xD63F0200,             /* blr x16: __libc_start_main */
                                     0xD4200000};            /* brk 0 */

static void elf_place(ElfLinker *l) {
    Bytes *text = &l->parts[E_TEXT];
    if (l->arm) {
        for (size_t i = 0; i < sizeof START_ARM / 4; i++) put32(text, START_ARM[i]);
    } else put(text, START_X64, sizeof START_X64);
    for (int i = 0; i < l->import_count; i++) {
        if (!l->imports[i].needs_thunk) continue;
        pad(text, l->arm ? 4 : 8);
        l->imports[i].thunk = text->length;
        if (l->arm) {
            for (int k = 0; k < 3; k++) put32(text, THUNK_ARM[k]);
        } else {
            static const uint8_t JUMP[] = {0xFF, 0x25, 0, 0, 0, 0}; /* jmp [slot] */
            put(text, JUMP, sizeof JUMP);
        }
    }
    for (uint32_t i = 0; i < l->section_count; i++) {
        ElfSection *s = &l->sections[i];
        if (s->part == E_SKIPPED) continue;
        if (s->part == E_BSS) {
            l->sizes[E_BSS] = align(l->sizes[E_BSS], s->alignment);
            s->at = l->sizes[E_BSS];
            l->sizes[E_BSS] += s->size;
        } else {
            Bytes *part = &l->parts[s->part];
            pad(part, s->alignment);
            s->at = part->length;
            put(part, l->object + s->offset, s->size);
        }
    }
    /* shared variables without a value */
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        if (elf_symbol_section(l, i) != 0xFFF2) continue;
        uint64_t alignment = get64(elf_symbol(l, i) + 8);
        l->sizes[E_BSS] = align(l->sizes[E_BSS], alignment ? alignment : 1);
        l->addresses[i] = l->sizes[E_BSS]; /* from the start of .bss, until it is known */
        l->sizes[E_BSS] += get64(elf_symbol(l, i) + 16);
    }
}

static void put_dynamic(Bytes *out, uint64_t tag, uint64_t value) {
    put64(out, tag);
    put64(out, value);
}

/* ARM: how many low bits a load or store leaves out, by its relocation */
static int load_shift(uint32_t type) {
    switch (type) {
    case 284: return 1;
    case 285: return 2;
    case 286: return 3;
    case 299: return 4;
    }
    return 0;
}


/* Fills in the addresses that the object file left open. */
static bool elf_relocate(ElfLinker *l, Bytes *dynamic_relocations, const uint32_t *symbol_of_import) {
    for (uint32_t i = 0; i < l->section_count; i++) {
        ElfSection *r = &l->sections[i];
        if (r->type != 4 || r->info >= l->section_count || l->sections[r->info].part == E_SKIPPED) continue;
        ElfSection *target = &l->sections[r->info];
        uint8_t *bytes = l->parts[target->part].data + target->at;
        uint64_t base = l->starts[target->part] + target->at;
        for (uint64_t at = 0; at + 24 <= r->size; at += 24) {
            const uint8_t *entry = l->object + r->offset + at;
            uint64_t offset = get64(entry), info = get64(entry + 8);
            uint64_t addend = get64(entry + 16);
            uint32_t symbol = (uint32_t)(info >> 32), type = (uint32_t)info;
            int kind = relocation_kind(l, type);
            if (kind == R_NONE) continue;
            size_t width = kind == R_ABSOLUTE64 || kind == R_RELATIVE64 ? 8 : 4;
            if (offset + width > target->size) return elf_failed(l, "a broken relocation", NULL);
            if (!l->known[symbol]) return elf_failed(l, "a relocation to something left out: ", elf_symbol_name(l, symbol));
            uint8_t *place = bytes + offset;
            uint64_t here = base + offset;
            int import = l->import_of[symbol];
            ElfImport *from = import >= 0 ? &l->imports[import] : NULL;
            uint64_t s = from ? (from->needs_thunk ? l->starts[E_TEXT] + from->thunk : 0) : l->addresses[symbol];
            uint64_t got = l->slot_of[symbol] != NO_SLOT ? l->got + (uint64_t)l->slot_of[symbol] * 8 : 0;
            int64_t value;
            switch (kind) {
            case R_ABSOLUTE64:
                if (from) {
                    put64(dynamic_relocations, here);
                    put64(dynamic_relocations, (uint64_t)symbol_of_import[import] << 32 | (l->arm ? 257 : 1));
                    put64(dynamic_relocations, addend);
                    set64(place, 0);
                } else set64(place, s + addend);
                break;
            case R_ABSOLUTE32:
                if (from) return elf_failed(l, "an address from the system that does not fit: ", from->name);
                value = (int64_t)(s + addend);
                if (value < 0 || value > 0xFFFFFFFFll) return elf_failed(l, "an address that does not fit", NULL);
                set32(place, (uint32_t)value);
                break;
            case R_ABSOLUTE32_SIGNED:
                if (from) return elf_failed(l, "an address from the system that does not fit: ", from->name);
                value = (int64_t)(s + addend);
                if (!fits(value, 32)) return elf_failed(l, "an address that does not fit", NULL);
                set32(place, (uint32_t)value);
                break;
            case R_RELATIVE32:
                value = (int64_t)(s + addend - here);
                if (!fits(value, 32)) return elf_failed(l, "a jump that is too far", NULL);
                set32(place, (uint32_t)value);
                break;
            case R_RELATIVE64:
                set64(place, s + addend - here);
                break;
            case R_CALL:
                if (from && !s) return elf_failed(l, "a call without a jump: ", from->name);
                value = (int64_t)(s + addend - here);
                if (l->arm) {
                    if ((value & 3) || !fits(value, 28)) return elf_failed(l, "a jump that is too far", NULL);
                    set32(place, (get32(place) & 0xFC000000) | ((uint32_t)(value >> 2) & 0x3FFFFFF));
                } else {
                    if (!fits(value, 32)) return elf_failed(l, "a jump that is too far", NULL);
                    set32(place, (uint32_t)value);
                }
                break;
            case R_GOT:
                value = (int64_t)(got + addend - here);
                if (!got || !fits(value, 32)) return elf_failed(l, "a broken table of addresses", NULL);
                set32(place, (uint32_t)value);
                break;
            case R_PAGE:
                value = pages_between(s + addend, here);
                if (!fits(value, 21)) return elf_failed(l, "an address that is too far", NULL);
                put_page(place, value);
                break;
            case R_PAGE_OFFSET: {
                int shift = load_shift(type);
                if ((s + addend) & ((1u << shift) - 1)) return elf_failed(l, "an address that is not aligned", NULL);
                put_low(place, s + addend, shift);
                break;
            }
            case R_GOT_PAGE:
                if (!got) return elf_failed(l, "a broken table of addresses", NULL);
                put_page(place, pages_between(got + addend, here));
                break;
            case R_GOT_OFFSET:
                if (!got) return elf_failed(l, "a broken table of addresses", NULL);
                put_low(place, got + addend, 3);
                break;
            case R_BRANCH19:
            case R_BRANCH14: {
                int bits = kind == R_BRANCH19 ? 19 : 14;
                value = (int64_t)(s + addend - here);
                if ((value & 3) || !fits(value, bits + 2)) return elf_failed(l, "a jump that is too far", NULL);
                uint32_t mask = ((1u << bits) - 1) << 5;
                set32(place, (get32(place) & ~mask) | (((uint32_t)(value >> 2) << 5) & mask));
                break;
            }
            }
        }
    }
    return true;
}

/* Fills in the start of the program, and the jumps to functions of the system. */
static void elf_fill_code(ElfLinker *l) {
    uint8_t *text = l->parts[E_TEXT].data;
    uint64_t code = l->starts[E_TEXT];
    uint64_t start_slot = l->got + (uint64_t)l->imports[elf_find_import(l, "__libc_start_main")].slot * 8;
    if (l->arm) {
        put_page(text + 24, pages_between(l->main_address, code + 24));
        put_low(text + 28, l->main_address, 0);
        put_page(text + 40, pages_between(start_slot, code + 40));
        put_low(text + 44, start_slot, 3);
    } else {
        set32(text + 23, (uint32_t)(l->main_address - (code + 27)));
        set32(text + 29, (uint32_t)(start_slot - (code + 33)));
    }
    for (int i = 0; i < l->import_count; i++) {
        ElfImport *import = &l->imports[i];
        if (!import->needs_thunk) continue;
        uint64_t at = code + import->thunk, slot = l->got + (uint64_t)import->slot * 8;
        if (l->arm) {
            put_page(text + import->thunk, pages_between(slot, at));
            put_low(text + import->thunk + 4, slot, 3);
        } else set32(text + import->thunk + 2, (uint32_t)(slot - (at + 6)));
    }
}

#ifdef LINK_TEST
/* For tests: where each section, symbol and place in the table of addresses went */
static void elf_test_map(ElfLinker *l, const uint32_t *symbol_of_import) {
    FILE *map = fopen("link-map.txt", "w");
    for (uint32_t i = 0; i < l->section_count; i++) {
        if (l->sections[i].part != E_SKIPPED) fprintf(map, "section %u %llu\n", i, (unsigned long long)(l->starts[l->sections[i].part] + l->sections[i].at));
    }
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        fprintf(map, "symbol %u %d %llu %lld\n", i, l->known[i], (unsigned long long)l->addresses[i], l->slot_of[i] == NO_SLOT ? -1ll : (long long)(l->got + l->slot_of[i] * 8ull));
    }
    for (int i = 0; i < l->import_count; i++) {
        fprintf(map, "import %s %u %lld %llu\n", l->imports[i].name, symbol_of_import[i], l->imports[i].slot == NO_SLOT ? -1ll : (long long)(l->got + l->imports[i].slot * 8ull),
                (unsigned long long)(l->imports[i].needs_thunk ? l->starts[E_TEXT] + l->imports[i].thunk : 0));
    }
    fprintf(map, "main %llu\n", (unsigned long long)l->main_address);
    fclose(map);
}
#endif

/* Makes the whole program file. */
static bool elf_build(ElfLinker *l, Bytes *out) {
    if (!elf_read(l) || !elf_find_needs(l) || !elf_plan(l)) return false;
    elf_place(l);
    bool used[LIBRARY_COUNT] = {true};
    for (int i = 0; i < l->import_count; i++) used[l->imports[i].library] = true;
    int needed = 0;
    for (int i = 0; i < LIBRARY_COUNT; i++) needed += used[i];

    /* the names, symbols and hash table that the system's loader reads */
    Text interpreter = l->arm ? "/lib/ld-linux-aarch64.so.1" : "/lib64/ld-linux-x86-64.so.2";
    Bytes names = {0}, symbols = {0}, hash = {0};
    put(&names, "", 1);
    uint32_t library_names[LIBRARY_COUNT] = {0};
    for (int i = 0; i < LIBRARY_COUNT; i++) {
        if (!used[i]) continue;
        library_names[i] = (uint32_t)names.length;
        put(&names, LIBRARIES[i], strlen(LIBRARIES[i]) + 1);
    }
    uint32_t *symbol_of_import = calloc((size_t)l->import_count + 1, sizeof *symbol_of_import);
    put_zeros(&symbols, 24);
    for (int i = 0; i < l->import_count; i++) {
        symbol_of_import[i] = (uint32_t)(symbols.length / 24);
        put32(&symbols, (uint32_t)names.length);
        put(&names, l->imports[i].name, strlen(l->imports[i].name) + 1);
        uint8_t info[4] = {(uint8_t)((l->imports[i].weak ? 2 : 1) << 4), 0, 0, 0}; /* global or weak, section 0 */
        put(&symbols, info, 4);
        put64(&symbols, 0);
        put64(&symbols, 0);
    }
    uint32_t symbol_total = (uint32_t)(symbols.length / 24);
    put32(&hash, 1);
    put32(&hash, symbol_total);
    put_zeros(&hash, 4 + (size_t)symbol_total * 4); /* empty: the program gives nothing to others */

    /* where everything goes: first what can run, then what can change */
    enum { HEADERS = 6 };
    uint64_t at = 64 + HEADERS * 56;
    uint64_t interpreter_at = at;
    at = align(at + strlen(interpreter) + 1, 8);
    uint64_t symbols_at = at;
    uint64_t names_at = symbols_at + symbols.length;
    at = align(names_at + names.length, 8);
    uint64_t hash_at = at;
    at = align(at + hash.length, 8);
    uint64_t relocations_at = at;
    uint64_t relocations_size = (uint64_t)l->dynamic_relocations * 24;
    at += relocations_size;
    uint64_t largest = 16;
    for (uint32_t i = 0; i < l->section_count; i++) {
        if (l->sections[i].part != E_SKIPPED && l->sections[i].alignment > largest) largest = l->sections[i].alignment;
    }
    uint64_t text_at = align(at, largest);
    uint64_t rodata_at = align(text_at + l->parts[E_TEXT].length, largest);
    uint64_t code_end = rodata_at + l->parts[E_RODATA].length;
    uint64_t writable_at = align(code_end, largest);
    uint64_t writable_address = align(E_BASE + code_end, E_PAGE) + writable_at % E_PAGE;
    int dynamic_count = needed + 12;
    uint64_t dynamic_size = (uint64_t)dynamic_count * 16;
    uint64_t got_offset = dynamic_size;
    uint64_t data_offset = align(got_offset + (uint64_t)l->slot_count * 8, largest);
    uint64_t writable_file_size = data_offset + l->parts[E_DATA].length;
    uint64_t bss_offset = align(writable_file_size, largest);
    uint64_t writable_memory_size = bss_offset + l->sizes[E_BSS];

    l->starts[E_TEXT] = E_BASE + text_at;
    l->starts[E_RODATA] = E_BASE + rodata_at;
    l->starts[E_DATA] = writable_address + data_offset;
    l->starts[E_BSS] = writable_address + bss_offset;
    l->got = writable_address + got_offset;

    /* where each symbol is */
    bool worked = true;
    for (uint32_t i = 1; i < l->symbol_count && worked; i++) {
        uint16_t section = elf_symbol_section(l, i);
        uint64_t value = get64(elf_symbol(l, i) + 8);
        if (section == 0xFFF2) {
            l->addresses[i] += l->starts[E_BSS];
            l->known[i] = 1;
        } else if (section == 0xFFF1) {
            l->addresses[i] = value;
            l->known[i] = 1;
        } else if (section >= 0xFF00 || (section != 0 && section >= l->section_count)) {
            worked = elf_failed(l, "a symbol that is not supported: ", elf_symbol_name(l, i));
        } else if (section != 0) {
            ElfSection *in = &l->sections[section];
            if (in->part == E_SKIPPED) continue;
            l->addresses[i] = l->starts[in->part] + in->at + value;
            l->known[i] = 1;
            if ((elf_symbol(l, i)[4] >> 4) == 1 && !strcmp(elf_symbol_name(l, i), "main")) l->main_address = l->addresses[i];
        }
    }

    /* the table of addresses: the system's loader fills in the system's, the program's are known now */
    Bytes dynamic_relocations = {0};
    uint64_t *slots = calloc(l->slot_count + 1, sizeof *slots);
    for (int i = 0; i < l->import_count; i++) {
        if (l->imports[i].slot == NO_SLOT) continue;
        put64(&dynamic_relocations, l->got + (uint64_t)l->imports[i].slot * 8);
        put64(&dynamic_relocations, (uint64_t)symbol_of_import[i] << 32 | (l->arm ? 1025 : 6));
        put64(&dynamic_relocations, 0);
    }
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        if (l->slot_of[i] != NO_SLOT && l->known[i] == 1) slots[l->slot_of[i]] = l->addresses[i];
    }
    worked = worked && elf_relocate(l, &dynamic_relocations, symbol_of_import);
    if (worked && dynamic_relocations.length != relocations_size) worked = elf_failed(l, "a mistake in counting relocations", NULL);
    if (worked && !l->main_address) worked = elf_failed(l, "no main function", NULL);
#ifdef LINK_TEST
    if (worked) elf_test_map(l, symbol_of_import);
#endif
    if (worked) {
        elf_fill_code(l);
        put_zeros(out, 16);
        memcpy(out->data, "\177ELF\2\1\1", 7);
        put16(out, 2); /* a program */
        put16(out, l->arm ? 183 : 62);
        put32(out, 1);
        put64(out, l->starts[E_TEXT]); /* it starts with the start code */
        put64(out, 64);
        put64(out, 0);
        put32(out, 0);
        put16(out, 64), put16(out, 56), put16(out, HEADERS), put16(out, 64), put16(out, 0), put16(out, 0);
        /* type and flags (read 4, write 2, run 1), offset, address, address, size in the file, size in memory, alignment */
        uint64_t interpreter_size = strlen(interpreter) + 1;
        uint64_t headers[HEADERS][7] = {
            {6 | 4ull << 32, 64, E_BASE + 64, E_BASE + 64, HEADERS * 56, HEADERS * 56, 8},
            {3 | 4ull << 32, interpreter_at, E_BASE + interpreter_at, E_BASE + interpreter_at, interpreter_size, interpreter_size, 1},
            {1 | 5ull << 32, 0, E_BASE, E_BASE, code_end, code_end, E_PAGE},
            {1 | 6ull << 32, writable_at, writable_address, writable_address, writable_file_size, writable_memory_size, E_PAGE},
            {2 | 6ull << 32, writable_at, writable_address, writable_address, dynamic_size, dynamic_size, 8},
            {0x6474E551 | 6ull << 32, 0, 0, 0, 0, 0, 16}, /* the stack cannot run */
        };
        for (int h = 0; h < HEADERS; h++) {
            for (int k = 0; k < 7; k++) put64(out, headers[h][k]);
        }
        put_zeros(out, interpreter_at - out->length);
        put(out, interpreter, interpreter_size);
        put_zeros(out, symbols_at - out->length);
        put(out, symbols.data, symbols.length);
        put(out, names.data, names.length);
        put_zeros(out, hash_at - out->length);
        put(out, hash.data, hash.length);
        put_zeros(out, relocations_at - out->length);
        put(out, dynamic_relocations.data, dynamic_relocations.length);
        put_zeros(out, text_at - out->length);
        put(out, l->parts[E_TEXT].data, l->parts[E_TEXT].length);
        put_zeros(out, rodata_at - out->length);
        put(out, l->parts[E_RODATA].data, l->parts[E_RODATA].length);
        put_zeros(out, writable_at - out->length);
        size_t dynamic_start = out->length;
        for (int i = 0; i < LIBRARY_COUNT; i++) {
            if (used[i]) put_dynamic(out, 1, library_names[i]);
        }
        put_dynamic(out, 4, E_BASE + hash_at);
        put_dynamic(out, 5, E_BASE + names_at);
        put_dynamic(out, 6, E_BASE + symbols_at);
        put_dynamic(out, 10, names.length);
        put_dynamic(out, 11, 24);
        put_dynamic(out, 7, E_BASE + relocations_at);
        put_dynamic(out, 8, relocations_size);
        put_dynamic(out, 9, 24);
        put_dynamic(out, 30, 8);         /* the loader fills in every address at the start */
        put_dynamic(out, 0x6FFFFFFB, 1); /* the same */
        put_dynamic(out, 21, 0);         /* for debuggers */
        put_dynamic(out, 0, 0);
        if (out->length - dynamic_start != dynamic_size) worked = elf_failed(l, "a mistake in the dynamic section", NULL);
        for (uint32_t i = 0; i < l->slot_count; i++) put64(out, slots[i]);
        put_zeros(out, writable_at + data_offset - out->length);
        put(out, l->parts[E_DATA].data, l->parts[E_DATA].length);
    }
    free(names.data), free(symbols.data), free(hash.data), free(dynamic_relocations.data);
    free(slots), free(symbol_of_import);
    return worked;
}

static void elf_free(ElfLinker *l) {
    for (int p = 0; p < E_PARTS; p++) free(l->parts[p].data);
    free(l->sections), free(l->addresses), free(l->known), free(l->import_of), free(l->slot_of), free(l->imports);
    memset(l, 0, sizeof *l);
}

/* Puts the program file in out. Gives back "" if it worked, and otherwise why not. */
static Text link_elf(const uint8_t *object, size_t size, int (*find)(Text name), Bytes *out) {
    static ElfLinker l;
    static char problem[300];
    elf_free(&l);
    l.object = object;
    l.object_size = size;
    l.find = find;
    bool worked = elf_build(&l, out);
    write_text(problem, sizeof problem, "%s", worked ? "" : l.problem);
    elf_free(&l);
    return problem;
}
#endif

#ifdef __linux__
static void *library_handles[LIBRARY_COUNT];

/* Which library of the system has this name, as the program will find it when it starts */
static int find_in_linux(Text name) {
    for (int i = 0; i < LIBRARY_COUNT; i++) {
        if (library_handles[i] && dlsym(library_handles[i], name)) return i;
    }
    return -1;
}

static Text link_linux(Text object, Text program) {
#if defined(__x86_64__)
    Text interpreter = "/lib64/ld-linux-x86-64.so.2";
#elif defined(__aarch64__)
    Text interpreter = "/lib/ld-linux-aarch64.so.1";
#else
    Text interpreter = NULL;
#endif
    if (!interpreter) return "not on this processor";
    if (access(interpreter, F_OK) != 0 || !dlsym(RTLD_DEFAULT, "gnu_get_libc_version")) return "this Linux does not use glibc";
    for (int i = 0; i < LIBRARY_COUNT; i++) {
        if (!library_handles[i]) library_handles[i] = dlopen(LIBRARIES[i], RTLD_LAZY);
    }
    FILE *file = fopen(object, "rb");
    if (!file) return "cannot read the object file";
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fseek(file, 0, SEEK_SET);
    uint8_t *data = malloc((size_t)size + 1);
    bool complete = data && fread(data, 1, (size_t)size, file) == (size_t)size;
    fclose(file);
    if (!complete) {
        free(data);
        return "cannot read the object file";
    }
    Bytes out = {0};
    Text problem = link_elf(data, (size_t)size, find_in_linux, &out);
    free(data);
    if (!problem[0]) {
        file = fopen(program, "wb");
        bool written = file && fwrite(out.data, 1, out.length, file) == out.length;
        if (file) written = fclose(file) == 0 && written;
        if (!written || chmod(program, 0755) != 0) problem = "cannot write the program file";
    }
    free(out.data);
    return problem;
}
#endif

/* Mac with an Apple chip: the object file and the program file are both Mach-O. The program uses
   libSystem, which the system's loader (dyld) joins to it when it starts, and it loads at a different
   address each time. Macs with Apple chips only run signed programs, so the linker also signs it, as
   Apple's own linker does. With LINK_TEST this part also builds on other systems, to test it there. */
#if (defined(__APPLE__) && defined(__aarch64__)) || defined(LINK_TEST)

/* SHA-256, for the signature */
static const uint32_t SHA_K[64] = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01,
    0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc,
    0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
    0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116, 0x1e376c08,
    0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
    0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2};

static uint32_t rotate(uint32_t x, int n) { return (x >> n) | (x << (32 - n)); }

static void sha_block(uint32_t state[8], const uint8_t block[64]) {
    uint32_t w[64];
    for (int i = 0; i < 16; i++) w[i] = (uint32_t)block[i * 4] << 24 | (uint32_t)block[i * 4 + 1] << 16 | (uint32_t)block[i * 4 + 2] << 8 | block[i * 4 + 3];
    for (int i = 16; i < 64; i++) {
        uint32_t s0 = rotate(w[i - 15], 7) ^ rotate(w[i - 15], 18) ^ (w[i - 15] >> 3);
        uint32_t s1 = rotate(w[i - 2], 17) ^ rotate(w[i - 2], 19) ^ (w[i - 2] >> 10);
        w[i] = w[i - 16] + s0 + w[i - 7] + s1;
    }
    uint32_t a = state[0], b = state[1], c = state[2], d = state[3], e = state[4], f = state[5], g = state[6], h = state[7];
    for (int i = 0; i < 64; i++) {
        uint32_t t1 = h + (rotate(e, 6) ^ rotate(e, 11) ^ rotate(e, 25)) + ((e & f) ^ (~e & g)) + SHA_K[i] + w[i];
        uint32_t t2 = (rotate(a, 2) ^ rotate(a, 13) ^ rotate(a, 22)) + ((a & b) ^ (a & c) ^ (b & c));
        h = g, g = f, f = e, e = d + t1, d = c, c = b, b = a, a = t1 + t2;
    }
    state[0] += a, state[1] += b, state[2] += c, state[3] += d, state[4] += e, state[5] += f, state[6] += g, state[7] += h;
}

static void sha256(const uint8_t *data, size_t length, uint8_t hash[32]) {
    uint32_t state[8] = {0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19};
    size_t whole = length / 64 * 64;
    for (size_t i = 0; i < whole; i += 64) sha_block(state, data + i);
    uint8_t last[128] = {0};
    size_t rest = length - whole;
    memcpy(last, data + whole, rest);
    last[rest] = 0x80;
    size_t blocks = rest + 9 > 64 ? 2 : 1;
    uint64_t bits = (uint64_t)length * 8;
    for (int i = 0; i < 8; i++) last[blocks * 64 - 1 - i] = (uint8_t)(bits >> (i * 8));
    for (size_t i = 0; i < blocks; i++) sha_block(state, last + i * 64);
    for (int i = 0; i < 8; i++) hash[i * 4] = (uint8_t)(state[i] >> 24), hash[i * 4 + 1] = (uint8_t)(state[i] >> 16),
                                hash[i * 4 + 2] = (uint8_t)(state[i] >> 8), hash[i * 4 + 3] = (uint8_t)state[i];
}

static void put32_big(Bytes *bytes, uint32_t x) {
    uint8_t b[4] = {(uint8_t)(x >> 24), (uint8_t)(x >> 16), (uint8_t)(x >> 8), (uint8_t)x};
    put(bytes, b, 4);
}

static void put64_big(Bytes *bytes, uint64_t x) {
    put32_big(bytes, (uint32_t)(x >> 32));
    put32_big(bytes, (uint32_t)x);
}

static void put_uleb(Bytes *bytes, uint64_t x) {
    do {
        uint8_t b = x & 0x7F;
        x >>= 7;
        if (x) b |= 0x80;
        put(bytes, &b, 1);
    } while (x);
}

static void put_sleb(Bytes *bytes, int64_t x) {
    bool more = true;
    while (more) {
        uint8_t b = x & 0x7F;
        x >>= 7;
        if ((x == 0 && !(b & 0x40)) || (x == -1 && (b & 0x40))) more = false;
        else b |= 0x80;
        put(bytes, &b, 1);
    }
}

static void put_name16(Bytes *bytes, Text name) {
    char padded[16] = {0};
    memcpy(padded, name, strlen(name));
    put(bytes, padded, 16);
}

enum { M_TEXT, M_CONST, M_DATA, M_BSS, M_PARTS };
#define M_BASE 0x100000000ull
#define M_PAGE 0x4000ull

typedef struct MachSection {
    char segment[17], name[17];
    uint64_t address, size;
    uint32_t offset, alignment, relocations, relocation_count, flags;
    int part;     /* or E_SKIPPED */
    uint64_t at;  /* where it starts in its part */
} MachSection;

typedef struct MachImport {
    char name[256];  /* with the underscore that C names have on a Mac */
    bool weak, needs_thunk;
    uint32_t slot;   /* its place in the table of addresses, or NO_SLOT */
    uint64_t thunk;
} MachImport;

typedef struct MachLinker {
    const uint8_t *object;
    size_t object_size;
    MachSection *sections;
    uint32_t section_count;
    const uint8_t *symbols;
    uint32_t symbol_count;
    const char *strings;
    uint64_t *addresses;
    uint8_t *known;      /* 0 unknown, 1 known, 2 from the system */
    int *import_of;
    uint32_t *slot_of;
    MachImport *imports;
    int import_count;
    uint32_t slot_count;
    Bytes parts[M_PARTS];
    uint64_t sizes[M_PARTS], starts[M_PARTS];
    uint64_t main_address, got;
    uint64_t *rebases;   /* addresses of pointers to the program itself, which move with it */
    size_t rebase_count, rebase_size;
    Bytes binds;         /* pointers that the system's loader fills in, as dyld's instructions */
    int (*find)(Text name);
    char problem[300];
} MachLinker;

static bool mach_failed(MachLinker *l, Text message, Text name) {
    if (!l->problem[0]) write_text(l->problem, sizeof l->problem, "%s%s", message, name ? name : "");
    return false;
}

static const uint8_t *mach_symbol(MachLinker *l, uint32_t i) { return l->symbols + (size_t)i * 16; }
static Text mach_symbol_name(MachLinker *l, uint32_t i) { return l->strings + get32(mach_symbol(l, i)); }

static bool mach_read(MachLinker *l) {
    const uint8_t *o = l->object;
    if (l->object_size < 32 || get32(o) != 0xFEEDFACF || get32(o + 12) != 1) return mach_failed(l, "not a Mach-O object file", NULL);
    if (get32(o + 4) != 0x0100000C) return mach_failed(l, "an object file for another processor", NULL);
    uint32_t commands = get32(o + 16);
    size_t at = 32;
    for (uint32_t c = 0; c < commands; c++) {
        if (at + 8 > l->object_size) return mach_failed(l, "a broken object file", NULL);
        uint32_t command = get32(o + at), size = get32(o + at + 4);
        if (size < 8 || at + size > l->object_size) return mach_failed(l, "a broken object file", NULL);
        if (command == 0x19) {
            uint32_t count = get32(o + at + 64);
            if (72 + (size_t)count * 80 > size) return mach_failed(l, "a broken object file", NULL);
            l->sections = realloc(l->sections, (l->section_count + count + 1) * sizeof *l->sections);
            for (uint32_t k = 0; k < count; k++) {
                const uint8_t *h = o + at + 72 + (size_t)k * 80;
                MachSection *s = &l->sections[l->section_count++];
                memset(s, 0, sizeof *s);
                memcpy(s->name, h, 16);
                memcpy(s->segment, h + 16, 16);
                s->address = get64(h + 32);
                s->size = get64(h + 40);
                s->offset = get32(h + 48);
                s->alignment = get32(h + 52);
                s->relocations = get32(h + 56);
                s->relocation_count = get32(h + 60);
                s->flags = get32(h + 64);
                s->part = E_SKIPPED;
                uint32_t type = s->flags & 0xFF;
                bool zero_filled = type == 1 || type == 12;
                if (s->alignment > 12) return mach_failed(l, "a section that is aligned too much: ", s->name);
                if (!zero_filled && (uint64_t)s->offset + s->size > l->object_size) return mach_failed(l, "a broken object file", NULL);
                if ((uint64_t)s->relocations + (uint64_t)s->relocation_count * 8 > l->object_size) return mach_failed(l, "a broken object file", NULL);
                if (s->flags & 0x02000000) continue; /* debug information */
                if (!strcmp(s->segment, "__LD") || !strcmp(s->name, "__eh_frame") || !strcmp(s->segment, "__DWARF")) continue;
                if (type >= 0x11 && type <= 0x15) return mach_failed(l, "a variable per thread", NULL);
                if (type == 9 || type == 10 || type == 6 || type == 7 || type == 8) return mach_failed(l, "a section that is not supported: ", s->name);
                if (!strcmp(s->segment, "__TEXT")) s->part = (s->flags & 0x80000400) ? M_TEXT : M_CONST;
                else if (!strcmp(s->segment, "__DATA") || !strcmp(s->segment, "__DATA_CONST")) s->part = zero_filled ? M_BSS : M_DATA;
                else return mach_failed(l, "a section that is not supported: ", s->name);
                if (s->part == M_TEXT && zero_filled) return mach_failed(l, "a section that is not supported: ", s->name);
            }
        } else if (command == 2) {
            uint32_t offset = get32(o + at + 8), count = get32(o + at + 12), strings = get32(o + at + 16), strings_size = get32(o + at + 20);
            if ((uint64_t)offset + (uint64_t)count * 16 > l->object_size || (uint64_t)strings + strings_size > l->object_size)
                return mach_failed(l, "a broken object file", NULL);
            l->symbols = o + offset;
            l->symbol_count = count;
            l->strings = (const char *)o + strings;
        }
        at += size;
    }
    if (!l->symbols) return mach_failed(l, "an object file without symbols", NULL);
    return true;
}

static int mach_find_import(MachLinker *l, Text name) {
    for (int i = 0; i < l->import_count; i++) {
        if (!strcmp(l->imports[i].name, name)) return i;
    }
    return -1;
}

static bool mach_find_needs(MachLinker *l) {
    l->addresses = calloc(l->symbol_count + 1, sizeof *l->addresses);
    l->known = calloc(l->symbol_count + 1, 1);
    l->import_of = calloc(l->symbol_count + 1, sizeof *l->import_of);
    l->slot_of = malloc((l->symbol_count + 1) * sizeof *l->slot_of);
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        l->slot_of[i] = NO_SLOT;
        l->import_of[i] = -1;
        const uint8_t *s = mach_symbol(l, i);
        uint8_t type = s[4];
        Text name = mach_symbol_name(l, i);
        if (type & 0xE0) continue; /* debug information */
        if ((type & 0x0E) != 0 || !(type & 1)) continue;
        if (get64(s + 8)) continue; /* room for a shared variable, given later */
        if (name[0] != '_') return mach_failed(l, "a symbol that is not supported: ", name);
        int found = mach_find_import(l, name);
        if (found < 0) {
            bool weak = (get16(s + 6) & 0x40) != 0;
            if (l->find(name + 1) < 0) {
                if (!weak) return mach_failed(l, "a function that macOS does not have: ", name);
                l->known[i] = 1; /* a weak symbol that no one gives: 0 */
                continue;
            }
            l->imports = realloc(l->imports, (size_t)(l->import_count + 1) * sizeof *l->imports);
            MachImport *import = &l->imports[l->import_count];
            memset(import, 0, sizeof *import);
            write_text(import->name, sizeof import->name, "%s", name);
            import->weak = weak;
            import->slot = NO_SLOT;
            found = l->import_count++;
        }
        l->known[i] = 2;
        l->import_of[i] = found;
    }
    return true;
}

/* ARM64 relocation types of Mach-O */
enum { M_UNSIGNED, M_SUBTRACTOR, M_BRANCH26, M_PAGE21, M_PAGEOFF12, M_GOT_PAGE21, M_GOT_PAGEOFF12, M_POINTER_TO_GOT,
       M_TLV_PAGE21, M_TLV_PAGEOFF12, M_ADDEND };

static bool mach_plan(MachLinker *l) {
    for (uint32_t i = 0; i < l->section_count; i++) {
        MachSection *s = &l->sections[i];
        if (s->part == E_SKIPPED) continue;
        for (uint32_t r = 0; r < s->relocation_count; r++) {
            const uint8_t *entry = l->object + s->relocations + (size_t)r * 8;
            int32_t address = (int32_t)get32(entry);
            uint32_t info = get32(entry + 4);
            if (address < 0) return mach_failed(l, "a scattered relocation", NULL);
            uint32_t symbol = info & 0xFFFFFF, type = info >> 28;
            bool external = (info >> 27) & 1;
            if (type == M_ADDEND) continue;
            if (type == M_POINTER_TO_GOT || type == M_TLV_PAGE21 || type == M_TLV_PAGEOFF12 || type > M_ADDEND) {
                char number[16];
                write_text(number, sizeof number, "%u", type);
                return mach_failed(l, "a relocation of type ", number);
            }
            if (s->part == M_BSS) return mach_failed(l, "relocations in empty memory", NULL);
            if (!external) {
                if (type != M_UNSIGNED) return mach_failed(l, "a relocation to a section in code", NULL);
                if (symbol == 0 || symbol > l->section_count) return mach_failed(l, "a broken relocation", NULL);
                continue;
            }
            if (symbol >= l->symbol_count) return mach_failed(l, "a broken relocation", NULL);
            int import = l->import_of[symbol];
            if ((type == M_GOT_PAGE21 || type == M_GOT_PAGEOFF12) && l->slot_of[symbol] == NO_SLOT) {
                if (import >= 0 && l->imports[import].slot == NO_SLOT) l->imports[import].slot = l->slot_count++;
                l->slot_of[symbol] = import >= 0 ? l->imports[import].slot : l->slot_count++;
            }
            if (import < 0) continue;
            if (type == M_BRANCH26) {
                l->imports[import].needs_thunk = true;
                if (l->imports[import].slot == NO_SLOT) l->imports[import].slot = l->slot_count++;
            } else if (type == M_UNSIGNED) {
                if (s->part != M_DATA) return mach_failed(l, "an address from the system in memory that cannot change: ", l->imports[import].name);
            } else if (type != M_GOT_PAGE21 && type != M_GOT_PAGEOFF12) {
                return mach_failed(l, "a variable of the system that is used directly: ", l->imports[import].name);
            }
        }
    }
    return true;
}

static void mach_place(MachLinker *l) {
    Bytes *text = &l->parts[M_TEXT];
    for (int i = 0; i < l->import_count; i++) {
        if (!l->imports[i].needs_thunk) continue;
        l->imports[i].thunk = text->length;
        for (int k = 0; k < 3; k++) put32(text, THUNK_ARM[k]);
    }
    for (uint32_t i = 0; i < l->section_count; i++) {
        MachSection *s = &l->sections[i];
        if (s->part == E_SKIPPED) continue;
        uint64_t alignment = (uint64_t)1 << s->alignment;
        if (s->part == M_BSS) {
            l->sizes[M_BSS] = align(l->sizes[M_BSS], alignment);
            s->at = l->sizes[M_BSS];
            l->sizes[M_BSS] += s->size;
        } else {
            Bytes *part = &l->parts[s->part];
            pad(part, alignment);
            s->at = part->length;
            put(part, l->object + s->offset, s->size);
        }
    }
    /* shared variables without a value */
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        const uint8_t *s = mach_symbol(l, i);
        if ((s[4] & 0xE0) || (s[4] & 0x0E) != 0 || !(s[4] & 1) || !get64(s + 8)) continue;
        uint64_t alignment = (uint64_t)1 << ((get16(s + 6) >> 8) & 0xF);
        l->sizes[M_BSS] = align(l->sizes[M_BSS], alignment);
        l->addresses[i] = l->sizes[M_BSS]; /* from the start of .bss, until it is known */
        l->known[i] = 1;
        l->sizes[M_BSS] += get64(s + 8);
    }
}

static void mach_add_rebase(MachLinker *l, uint64_t address) {
    if (l->rebase_count == l->rebase_size) {
        l->rebase_size = l->rebase_size ? l->rebase_size * 2 : 1024;
        l->rebases = realloc(l->rebases, l->rebase_size * sizeof *l->rebases);
    }
    l->rebases[l->rebase_count++] = address;
}

/* The section that holds an address of the object file */
static MachSection *mach_section_of(MachLinker *l, uint32_t ordinal) {
    return ordinal >= 1 && ordinal <= l->section_count ? &l->sections[ordinal - 1] : NULL;
}

static bool mach_symbol_address(MachLinker *l, uint32_t i) {
    const uint8_t *s = mach_symbol(l, i);
    uint8_t type = s[4];
    if (type & 0xE0 || l->known[i]) return true;
    if ((type & 0x0E) == 0x0E) {
        MachSection *in = mach_section_of(l, s[5]);
        if (!in) return mach_failed(l, "a broken symbol: ", mach_symbol_name(l, i));
        if (in->part == E_SKIPPED) return true;
        l->addresses[i] = l->starts[in->part] + in->at + (get64(s + 8) - in->address);
        l->known[i] = 1;
        if ((type & 1) && !strcmp(mach_symbol_name(l, i), "_main")) l->main_address = l->addresses[i];
    } else if ((type & 0x0E) == 0x02) {
        l->addresses[i] = get64(s + 8);
        l->known[i] = 1;
    } else if ((type & 0x0E) != 0) return mach_failed(l, "a symbol that is not supported: ", mach_symbol_name(l, i));
    return true;
}

/* How many low bits an add, load or store instruction leaves out */
static int instruction_shift(uint32_t instruction) {
    if ((instruction & 0x3B000000) != 0x39000000) return 0; /* an add */
    int size = (int)(instruction >> 30);
    if ((instruction & 0x04800000) == 0x04800000) return 4; /* 128 bits, into a vector register */
    return size;
}

static void mach_bind(MachLinker *l, MachImport *import, uint64_t address, int64_t addend) {
    Bytes *b = &l->binds;
    uint8_t ordinal = 0x11; /* libSystem */
    put(b, &ordinal, 1);
    uint8_t name = (uint8_t)(0x40 | (import->weak ? 1 : 0));
    put(b, &name, 1);
    put(b, import->name, strlen(import->name) + 1);
    uint8_t type = 0x51; /* a pointer */
    put(b, &type, 1);
    if (addend) {
        uint8_t set_addend = 0x60;
        put(b, &set_addend, 1);
        put_sleb(b, addend);
    }
    uint8_t segment = 0x72; /* __DATA, which is segment 2 */
    put(b, &segment, 1);
    put_uleb(b, address - l->got); /* from the start of __DATA, which starts with the table of addresses */
    uint8_t bind = 0x90;
    put(b, &bind, 1);
}

static bool mach_relocate(MachLinker *l) {
    for (uint32_t i = 0; i < l->section_count; i++) {
        MachSection *s = &l->sections[i];
        if (s->part == E_SKIPPED) continue;
        uint8_t *bytes = l->parts[s->part].data + s->at;
        uint64_t base = l->starts[s->part] + s->at;
        int64_t addend = 0;
        int32_t subtract = -1;
        for (uint32_t r = 0; r < s->relocation_count; r++) {
            const uint8_t *entry = l->object + s->relocations + (size_t)r * 8;
            uint32_t offset = get32(entry), info = get32(entry + 4);
            uint32_t symbol = info & 0xFFFFFF, length = (info >> 25) & 3, type = info >> 28;
            bool external = (info >> 27) & 1;
            if (type == M_ADDEND) {
                addend = ((int64_t)symbol << 40) >> 40;
                continue;
            }
            size_t width = length == 3 ? 8 : 4;
            if (offset + width > s->size) return mach_failed(l, "a broken relocation", NULL);
            uint8_t *place = bytes + offset;
            uint64_t here = base + offset;
            if (type == M_SUBTRACTOR) {
                if (!external || !l->known[symbol] || l->known[symbol] == 2) return mach_failed(l, "a subtraction that is not supported", NULL);
                subtract = (int32_t)symbol;
                continue;
            }
            if (type == M_UNSIGNED) {
                uint64_t content = width == 8 ? get64(place) : get32(place);
                uint64_t value;
                bool from_system = false;
                if (!external) {
                    MachSection *to = mach_section_of(l, symbol);
                    if (!to || to->part == E_SKIPPED) return mach_failed(l, "a relocation to something left out", NULL);
                    value = content - to->address + l->starts[to->part] + to->at;
                } else {
                    if (!l->known[symbol]) return mach_failed(l, "a relocation to something left out: ", mach_symbol_name(l, symbol));
                    from_system = l->known[symbol] == 2;
                    value = from_system ? 0 : l->addresses[symbol] + content;
                }
                if (subtract >= 0) {
                    if (from_system) return mach_failed(l, "a subtraction that is not supported", NULL);
                    value -= l->addresses[subtract];
                    subtract = -1;
                } else if (width != 8) {
                    return mach_failed(l, "a 32-bit address", NULL);
                } else if (from_system) {
                    mach_bind(l, &l->imports[l->import_of[symbol]], here, (int64_t)content);
                    value = 0;
                } else {
                    if (s->part != M_DATA) return mach_failed(l, "an address in memory that cannot change", NULL);
                    mach_add_rebase(l, here);
                }
                if (width == 8) set64(place, value);
                else set32(place, (uint32_t)value);
                addend = 0;
                continue;
            }
            if (subtract >= 0) return mach_failed(l, "a broken subtraction", NULL);
            if (!external) return mach_failed(l, "a relocation to a section in code", NULL);
            if (!l->known[symbol]) return mach_failed(l, "a relocation to something left out: ", mach_symbol_name(l, symbol));
            int import = l->import_of[symbol];
            MachImport *from = import >= 0 ? &l->imports[import] : NULL;
            uint64_t target = (from ? l->starts[M_TEXT] + from->thunk : l->addresses[symbol]) + (uint64_t)addend;
            uint64_t got = l->slot_of[symbol] != NO_SLOT ? l->got + (uint64_t)l->slot_of[symbol] * 8 : 0;
            int64_t value;
            switch (type) {
            case M_BRANCH26:
                if (from && !from->needs_thunk) return mach_failed(l, "a call without a jump: ", from->name);
                value = (int64_t)(target - here);
                if ((value & 3) || !fits(value, 28)) return mach_failed(l, "a jump that is too far", NULL);
                set32(place, (get32(place) & 0xFC000000) | ((uint32_t)(value >> 2) & 0x3FFFFFF));
                break;
            case M_PAGE21:
                if (from) return mach_failed(l, "a variable of the system that is used directly: ", from->name);
                value = pages_between(target, here);
                if (!fits(value, 21)) return mach_failed(l, "an address that is too far", NULL);
                put_page(place, value);
                break;
            case M_PAGEOFF12: {
                if (from) return mach_failed(l, "a variable of the system that is used directly: ", from->name);
                int shift = instruction_shift(get32(place));
                if (target & ((1u << shift) - 1)) return mach_failed(l, "an address that is not aligned", NULL);
                put_low(place, target, shift);
                break;
            }
            case M_GOT_PAGE21:
                if (!got || addend) return mach_failed(l, "a broken table of addresses", NULL);
                put_page(place, pages_between(got, here));
                break;
            case M_GOT_PAGEOFF12:
                if (!got || addend || instruction_shift(get32(place)) != 3) return mach_failed(l, "a broken table of addresses", NULL);
                put_low(place, got, 3);
                break;
            default:
                return mach_failed(l, "a relocation that is not supported", NULL);
            }
            addend = 0;
        }
        if (subtract >= 0) return mach_failed(l, "a broken subtraction", NULL);
    }
    return true;
}

static int compare_addresses(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

/* Puts the signature of the program at its end: the hash of every 4 KB of it, as Apple's own linker does. */
static void mach_sign(Bytes *out, uint64_t signature_at, Text identifier, uint64_t text_size) {
    uint32_t pages = (uint32_t)((signature_at + 4095) / 4096);
    uint32_t identifier_size = (uint32_t)strlen(identifier) + 1;
    uint32_t directory_size = 88 + identifier_size + pages * 32;
    Bytes s = {0};
    put_zeros(out, signature_at - out->length); /* everything before the signature is in its hashes */
    put32_big(&s, 0xFADE0CC0); /* a list of blobs */
    put32_big(&s, 20 + directory_size);
    put32_big(&s, 1);
    put32_big(&s, 0);          /* the code directory */
    put32_big(&s, 20);
    put32_big(&s, 0xFADE0C02); /* the code directory */
    put32_big(&s, directory_size);
    put32_big(&s, 0x20400);
    put32_big(&s, 0x20002);    /* ad-hoc, by a linker */
    put32_big(&s, 88 + identifier_size);
    put32_big(&s, 88);
    put32_big(&s, 0);          /* no special slots */
    put32_big(&s, pages);
    put32_big(&s, (uint32_t)signature_at);
    uint8_t sizes[4] = {32, 2, 0, 12}; /* SHA-256 hashes of 32 bytes, for pages of 2^12 bytes */
    put(&s, sizes, 4);
    put32_big(&s, 0);
    put32_big(&s, 0);
    put32_big(&s, 0);
    put32_big(&s, 0);
    put64_big(&s, 0);
    put64_big(&s, 0);          /* the code that runs starts at the start of the file */
    put64_big(&s, text_size);
    put64_big(&s, 1);          /* the main program */
    put(&s, identifier, identifier_size);
    for (uint32_t p = 0; p < pages; p++) {
        uint64_t start = (uint64_t)p * 4096, end = start + 4096 < signature_at ? start + 4096 : signature_at;
        uint8_t hash[32];
        sha256(out->data + start, (size_t)(end - start), hash);
        put(&s, hash, 32);
    }
    put(out, s.data, s.length);
    free(s.data);
}

static uint32_t mach_signature_size(uint64_t signature_at, Text identifier) {
    uint32_t pages = (uint32_t)((signature_at + 4095) / 4096);
    return (uint32_t)align(20 + 88 + strlen(identifier) + 1 + (size_t)pages * 32, 16);
}

#ifdef LINK_TEST
static void mach_test_map(MachLinker *l) {
    FILE *map = fopen("link-map.txt", "w");
    for (uint32_t i = 0; i < l->section_count; i++) {
        MachSection *s = &l->sections[i];
        if (s->part != E_SKIPPED) fprintf(map, "section %u %llu\n", i + 1, (unsigned long long)(l->starts[s->part] + s->at));
    }
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        fprintf(map, "symbol %u %d %llu %lld\n", i, l->known[i], (unsigned long long)l->addresses[i], l->slot_of[i] == NO_SLOT ? -1ll : (long long)(l->got + l->slot_of[i] * 8ull));
    }
    for (int i = 0; i < l->import_count; i++) {
        fprintf(map, "import %s 0 %lld %llu\n", l->imports[i].name, l->imports[i].slot == NO_SLOT ? -1ll : (long long)(l->got + l->imports[i].slot * 8ull),
                (unsigned long long)(l->imports[i].needs_thunk ? l->starts[M_TEXT] + l->imports[i].thunk : 0));
    }
    fprintf(map, "main %llu\n", (unsigned long long)l->main_address);
    fclose(map);
}
#endif

static void put_segment(Bytes *out, Text name, uint64_t address, uint64_t memory_size, uint64_t file_at, uint64_t file_size, uint32_t protection, uint32_t sections) {
    put32(out, 0x19);
    put32(out, 72 + sections * 80);
    put_name16(out, name);
    put64(out, address);
    put64(out, memory_size);
    put64(out, file_at);
    put64(out, file_size);
    put32(out, protection);
    put32(out, protection);
    put32(out, sections);
    put32(out, 0);
}

static void put_section(Bytes *out, Text name, Text segment, uint64_t address, uint64_t size, uint32_t file_at, uint32_t alignment, uint32_t flags) {
    put_name16(out, name);
    put_name16(out, segment);
    put64(out, address);
    put64(out, size);
    put32(out, file_at);
    put32(out, alignment);
    put32(out, 0), put32(out, 0);
    put32(out, flags);
    put32(out, 0), put32(out, 0), put32(out, 0);
}

static bool mach_build(MachLinker *l, Bytes *out, Text identifier) {
    if (!mach_read(l) || !mach_find_needs(l) || !mach_plan(l)) return false;
    mach_place(l);

    /* the commands at the start of the file, which have a fixed size */
    Text dyld = "/usr/lib/dyld", system = "/usr/lib/libSystem.B.dylib";
    uint32_t dyld_size = (uint32_t)align(12 + strlen(dyld) + 1, 8), system_size = (uint32_t)align(24 + strlen(system) + 1, 8);
    uint32_t commands_size = 72 + (72 + 2 * 80) + (72 + 3 * 80) + 72 + 48 + 24 + 80 + dyld_size + 24 + 24 + 24 + system_size + 16;
    uint32_t command_count = 13;
    uint64_t text_at = align(32 + commands_size, 16);
    uint64_t largest = 16;
    for (uint32_t i = 0; i < l->section_count; i++) {
        if (l->sections[i].part != E_SKIPPED && ((uint64_t)1 << l->sections[i].alignment) > largest) largest = (uint64_t)1 << l->sections[i].alignment;
    }
    text_at = align(text_at, largest);
    uint64_t const_at = align(text_at + l->parts[M_TEXT].length, largest);
    uint64_t text_end = const_at + l->parts[M_CONST].length;
    uint64_t text_size = align(text_end, M_PAGE);
    uint64_t data_at = text_size; /* in the file, and from the start of the program in memory */
    uint64_t got_size = (uint64_t)l->slot_count * 8;
    uint64_t data_part_at = align(data_at + got_size, largest);
    uint64_t data_end = data_part_at + l->parts[M_DATA].length;
    uint64_t data_file_size = align(data_end - data_at, M_PAGE);
    uint64_t bss_at = data_at + data_file_size;
    uint64_t data_memory_size = align(data_file_size + l->sizes[M_BSS], M_PAGE);
    uint64_t linkedit_at = data_at + data_file_size;
    uint64_t linkedit_address = data_at + data_memory_size;

    l->starts[M_TEXT] = M_BASE + text_at;
    l->starts[M_CONST] = M_BASE + const_at;
    l->starts[M_DATA] = M_BASE + data_part_at;
    l->starts[M_BSS] = M_BASE + bss_at;
    l->got = M_BASE + data_at;

    for (uint32_t i = 0; i < l->symbol_count; i++) {
        const uint8_t *s = mach_symbol(l, i);
        if (!(s[4] & 0xE0) && (s[4] & 0x0E) == 0 && (s[4] & 1) && get64(s + 8)) l->addresses[i] += l->starts[M_BSS];
    }
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        if (!mach_symbol_address(l, i)) return false;
    }
    if (!l->main_address) return mach_failed(l, "no main function", NULL);

    /* the table of addresses */
    uint64_t *slots = calloc(l->slot_count + 1, sizeof *slots);
    for (uint32_t i = 0; i < l->symbol_count; i++) {
        if (l->slot_of[i] != NO_SLOT && l->known[i] == 1) {
            slots[l->slot_of[i]] = l->addresses[i];
            if (l->addresses[i]) mach_add_rebase(l, l->got + (uint64_t)l->slot_of[i] * 8);
        }
    }
    for (int i = 0; i < l->import_count; i++) {
        if (l->imports[i].slot != NO_SLOT) mach_bind(l, &l->imports[i], l->got + (uint64_t)l->imports[i].slot * 8, 0);
    }
    bool worked = mach_relocate(l);
#ifdef LINK_TEST
    if (worked) mach_test_map(l);
#endif
    if (worked) {
        /* the jumps to functions of the system */
        uint8_t *text = l->parts[M_TEXT].data;
        for (int i = 0; i < l->import_count; i++) {
            MachImport *import = &l->imports[i];
            if (!import->needs_thunk) continue;
            uint64_t at = l->starts[M_TEXT] + import->thunk, slot = l->got + (uint64_t)import->slot * 8;
            put_page(text + import->thunk, pages_between(slot, at));
            put_low(text + import->thunk + 4, slot, 3);
        }
        /* dyld's instructions: the pointers that move with the program, those it fills in, and what the
           program gives to others (nothing) */
        Bytes rebase = {0};
        qsort(l->rebases, l->rebase_count, sizeof *l->rebases, compare_addresses);
        uint8_t set_type = 0x11;
        if (l->rebase_count) put(&rebase, &set_type, 1);
        for (size_t i = 0; i < l->rebase_count; i++) {
            uint8_t segment = 0x22, once = 0x51;
            put(&rebase, &segment, 1);
            put_uleb(&rebase, l->rebases[i] - (M_BASE + data_at));
            put(&rebase, &once, 1);
        }
        put_zeros(&rebase, 1);
        pad(&rebase, 8);
        put_zeros(&l->binds, 1);
        pad(&l->binds, 8);
        uint8_t exports[8] = {0};
        uint64_t rebase_at = linkedit_at, bind_at = rebase_at + rebase.length, exports_at = bind_at + l->binds.length;
        uint64_t strings_at = exports_at + 8;
        uint64_t signature_at = align(strings_at + 8, 16);
        uint32_t signature_size = mach_signature_size(signature_at, identifier);
        uint64_t linkedit_size = signature_at + signature_size - linkedit_at;

        uint8_t uuid[32];
        sha256(l->object, l->object_size, uuid);
        uuid[6] = (uint8_t)((uuid[6] & 0x0F) | 0x30), uuid[8] = (uint8_t)((uuid[8] & 0x3F) | 0x80);

        put32(out, 0xFEEDFACF);
        put32(out, 0x0100000C);
        put32(out, 0);
        put32(out, 2); /* a program */
        put32(out, command_count);
        put32(out, commands_size);
        put32(out, 0x00200085); /* no undefined symbols, for dyld, two-level names, can move */
        put32(out, 0);
        size_t commands_start = out->length;
        put_segment(out, "__PAGEZERO", 0, M_BASE, 0, 0, 0, 0);
        put_segment(out, "__TEXT", M_BASE, text_size, 0, text_size, 5, 2);
        put_section(out, "__text", "__TEXT", l->starts[M_TEXT], l->parts[M_TEXT].length, (uint32_t)text_at, 4, 0x80000400);
        put_section(out, "__const", "__TEXT", l->starts[M_CONST], l->parts[M_CONST].length, (uint32_t)const_at, 4, 0);
        put_segment(out, "__DATA", M_BASE + data_at, data_memory_size, data_at, data_file_size, 3, 3);
        put_section(out, "__got", "__DATA", l->got, got_size, (uint32_t)data_at, 3, 0);
        put_section(out, "__data", "__DATA", l->starts[M_DATA], l->parts[M_DATA].length, (uint32_t)data_part_at, 4, 0);
        put_section(out, "__bss", "__DATA", l->starts[M_BSS], l->sizes[M_BSS], 0, 4, 1);
        put_segment(out, "__LINKEDIT", M_BASE + linkedit_address, align(linkedit_size, M_PAGE), linkedit_at, linkedit_size, 1, 0);
        put32(out, 0x80000022), put32(out, 48); /* dyld's instructions */
        put32(out, (uint32_t)rebase_at), put32(out, (uint32_t)rebase.length);
        put32(out, (uint32_t)bind_at), put32(out, (uint32_t)l->binds.length);
        put32(out, 0), put32(out, 0), put32(out, 0), put32(out, 0);
        put32(out, (uint32_t)exports_at), put32(out, 8);
        put32(out, 2), put32(out, 24); /* symbols: none */
        put32(out, (uint32_t)strings_at), put32(out, 0), put32(out, (uint32_t)strings_at), put32(out, 8);
        put32(out, 0xB), put32(out, 80);
        put_zeros(out, 72);
        put32(out, 0xE), put32(out, dyld_size), put32(out, 12);
        put(out, dyld, strlen(dyld) + 1);
        pad(out, 8);
        put32(out, 0x1B), put32(out, 24); /* a unique number for the program */
        put(out, uuid, 16);
        put32(out, 0x32), put32(out, 24); /* for macOS 11 and later */
        put32(out, 1), put32(out, 0x000B0000), put32(out, 0x000B0000), put32(out, 0);
        put32(out, 0x80000028), put32(out, 24); /* where main is */
        put64(out, l->main_address - M_BASE);
        put64(out, 0);
        put32(out, 0xC), put32(out, system_size), put32(out, 24), put32(out, 2), put32(out, 0x05276403), put32(out, 0x00010000);
        put(out, system, strlen(system) + 1);
        pad(out, 8);
        put32(out, 0x1D), put32(out, 16); /* the signature */
        put32(out, (uint32_t)signature_at), put32(out, signature_size);
        if (out->length - commands_start != commands_size) worked = mach_failed(l, "a mistake in the size of the commands", NULL);
        put_zeros(out, text_at - out->length);
        put(out, l->parts[M_TEXT].data, l->parts[M_TEXT].length);
        put_zeros(out, const_at - out->length);
        put(out, l->parts[M_CONST].data, l->parts[M_CONST].length);
        put_zeros(out, data_at - out->length);
        for (uint32_t i = 0; i < l->slot_count; i++) put64(out, slots[i]);
        put_zeros(out, data_part_at - out->length);
        put(out, l->parts[M_DATA].data, l->parts[M_DATA].length);
        put_zeros(out, linkedit_at - out->length);
        put(out, rebase.data, rebase.length);
        put(out, l->binds.data, l->binds.length);
        put(out, exports, 8);
        put_zeros(out, 8); /* the names of symbols: none */
        mach_sign(out, signature_at, identifier, text_size);
        put_zeros(out, signature_at + signature_size - out->length);
        free(rebase.data);
    }
    free(slots);
    return worked;
}

static void mach_free(MachLinker *l) {
    for (int p = 0; p < M_PARTS; p++) free(l->parts[p].data);
    free(l->sections), free(l->addresses), free(l->known), free(l->import_of), free(l->slot_of), free(l->imports);
    free(l->rebases), free(l->binds.data);
    memset(l, 0, sizeof *l);
}

/* Puts the program file in out. Gives back "" if it worked, and otherwise why not. */
static Text link_macho(const uint8_t *object, size_t size, int (*find)(Text name), Text identifier, Bytes *out) {
    static MachLinker l;
    static char problem[300];
    mach_free(&l);
    l.object = object;
    l.object_size = size;
    l.find = find;
    bool worked = mach_build(&l, out, identifier);
    write_text(problem, sizeof problem, "%s", worked ? "" : l.problem);
    mach_free(&l);
    return problem;
}
#endif

#if defined(__APPLE__) && defined(__aarch64__)
#include <dlfcn.h>
#include <sys/stat.h>

/* 0 if libSystem has it, as the program will find it when it starts, and otherwise -1 */
static int find_in_mac(Text name) {
    void *found = dlsym(RTLD_DEFAULT, name);
    Dl_info info;
    if (!found || !dladdr(found, &info) || !info.dli_fname) return -1;
    return !strncmp(info.dli_fname, "/usr/lib/system/", 16) || !strcmp(info.dli_fname, "/usr/lib/libSystem.B.dylib") ? 0 : -1;
}

static Text link_mac(Text object, Text program) {
    FILE *file = fopen(object, "rb");
    if (!file) return "cannot read the object file";
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fseek(file, 0, SEEK_SET);
    uint8_t *data = malloc((size_t)size + 1);
    bool complete = data && fread(data, 1, (size_t)size, file) == (size_t)size;
    fclose(file);
    if (!complete) {
        free(data);
        return "cannot read the object file";
    }
    Text identifier = strrchr(program, '/') ? strrchr(program, '/') + 1 : program;
    Bytes out = {0};
    Text problem = link_macho(data, (size_t)size, find_in_mac, identifier, &out);
    free(data);
    if (!problem[0]) {
        /* a new file: macOS remembers the signature of a file that ran before */
        remove(program);
        file = fopen(program, "wb");
        bool written = file && fwrite(out.data, 1, out.length, file) == out.length;
        if (file) written = fclose(file) == 0 && written;
        if (!written || chmod(program, 0755) != 0) problem = "cannot write the program file";
    }
    free(out.data);
    return problem;
}
#endif

/* Turns the object file into a program file. Gives back "" if it worked, and otherwise why not. */
Text link_program(Text object, Text program, int64_t stack) {
#if defined(_WIN32)
    return link_windows(object, program, stack);
#elif defined(__linux__)
    (void)stack;
    return link_linux(object, program);
#elif defined(__APPLE__) && defined(__aarch64__)
    (void)stack;
    return link_mac(object, program);
#else
    (void)object, (void)program, (void)stack;
    return "not on this system yet";
#endif
}
