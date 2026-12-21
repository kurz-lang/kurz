/* AIPL's own linker. It turns the one object file that LLVM makes into a program file, so that building a
   program needs no Clang. It only handles what AIPL's code contains. For anything else it gives back the
   reason, and the compiler uses Clang instead.

   Windows: the object file is COFF and the program file is PE. The program uses functions of Windows itself
   (ucrtbase, kernel32, ws2_32 and shell32), which are found by name when the program starts. */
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

#ifndef _WIN32
Text link_windows(Text object, Text program, int64_t stack) {
    (void)object, (void)program, (void)stack;
    return "only on Windows";
}
#else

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
Text link_windows(Text object, Text program, int64_t stack) {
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
