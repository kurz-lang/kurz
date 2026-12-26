/* Lets the Kurz compiler (kurz.kurz) use LLVM, through the functions of the llvmlite library. */
#ifndef _WIN32
#define _GNU_SOURCE
#endif
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <unistd.h>
#ifdef _WIN32
#include <windows.h>
#else
#include <dirent.h>
#include <dlfcn.h>
#include <sys/stat.h>
#include <unistd.h>
#ifdef __APPLE__
#include <mach-o/dyld.h>
#endif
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
typedef void *Ref; /* something that belongs to LLVM */

/* result, name, inputs */
#define LLVM_FUNCTIONS(F) \
    F(void, InitializeNativeTarget, (void)) \
    F(void, InitializeNativeAsmPrinter, (void)) \
    F(void, InitializeNativeAsmParser, (void)) /* for C files with assembly in them */ \
    F(Ref, GetGlobalContext, (void)) \
    F(Ref, ParseAssembly, (Ref, Text, Text *)) \
    F(int, LinkModules, (Ref, Ref, Text *)) \
    F(bool, VerifyModule, (Ref, Text *)) /* true when the code is broken */ \
    F(void, GetTarget, (Ref, Text *)) \
    F(void, SetDataLayout, (Ref, Text)) \
    F(Ref, GetTargetFromTriple, (Text, Text *)) \
    F(Ref, CreateTargetMachine, (Ref, Text, Text, Text, int, Text, Text, int, int, Text)) \
    F(Ref, CreateTargetMachineData, (Ref)) \
    F(void, CopyStringRepOfTargetData, (Ref, Text *)) \
    F(Ref, CreatePipelineTuningOptions, (void)) \
    F(Ref, CreatePassBuilder, (Ref, Ref)) \
    F(Ref, buildPerModuleDefaultPipeline, (Ref, int)) \
    F(void, RunNewModulePassManager, (Ref, Ref, Ref)) \
    F(Ref, CreateMCJITCompiler, (Ref, Ref, bool, Text *)) \
    F(void, FinalizeObject, (Ref)) \
    F(uint64_t, GetFunctionAddress, (Ref, Text)) \
    F(void, AddSymbol, (Text, void *)) \
    F(Ref, TargetMachineEmitToMemory, (Ref, Ref, int, Text *)) \
    F(Ref, CreateObjectFile, (const char *, size_t)) \
    F(void, MCJITAddObjectFile, (Ref, Ref)) \
    F(void *, GetBufferStart, (Ref)) \
    F(size_t, GetBufferSize, (Ref))

#define DECLARE(result, name, inputs) static result(*name) inputs;
LLVM_FUNCTIONS(DECLARE)

static Ref module;

/* x64 or arm64 */
Text machine_name(void) {
#if defined(__aarch64__)
    return "arm64";
#else
    return "x64";
#endif
}

Text system_name(void) {
#ifdef _WIN32
    return "windows";
#elif defined(__APPLE__)
    return "mac";
#else
    return "linux";
#endif
}

/* The folder that holds the compiler: KURZ_HOME if it is set, otherwise the folder of this program. */
Text home(void) {
    static char folder[4096];
    if (*folder) return folder;
#ifdef _WIN32
    wchar_t path[2048];
    if (!GetEnvironmentVariableW(L"KURZ_HOME", path, 2048)) {
        GetModuleFileNameW(NULL, path, 2048);
        wchar_t *end = wcsrchr(path, L'\\');
        if (end) *end = 0;
    }
    WideCharToMultiByte(CP_UTF8, 0, path, -1, folder, sizeof folder, NULL, NULL);
    for (char *c = folder; *c; c++) {
        if (*c == '\\') *c = '/';
    }
#else
    Text chosen = getenv("KURZ_HOME");
    if (chosen) {
        write_text(folder, sizeof folder, "%s", chosen);
        return folder;
    }
#ifdef __APPLE__
    uint32_t size = sizeof folder;
    _NSGetExecutablePath(folder, &size);
#else
    ssize_t length = readlink("/proc/self/exe", folder, sizeof folder - 1);
    folder[length > 0 ? length : 0] = '\0';
#endif
    char *end = strrchr(folder, '/');
    if (end) *end = '\0';
#endif
    return folder;
}

static void *find(void *library, Text name) {
#ifdef _WIN32
    return (void *)GetProcAddress(library, name);
#else
    return dlsym(library, name);
#endif
}

int64_t llvm_start(Text path) {
#ifdef _WIN32
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4096);
    for (wchar_t *c = wide; *c; c++) {
        if (*c == '/') *c = '\\';
    }
    void *library = LoadLibraryExW(wide, NULL, LOAD_WITH_ALTERED_SEARCH_PATH);
#else
#ifdef __linux__
    /* Programs that run from memory find functions such as floor and sin here. The compiler uses none of them itself,
       so nothing else loads this library for all to see. */
    dlopen("libm.so.6", RTLD_NOW | RTLD_GLOBAL);
#endif
    void *library = dlopen(path, RTLD_NOW | RTLD_LOCAL);
#endif
    if (!library) return 0;
#define LOAD(result, name, inputs) \
    if (!(name = (result(*) inputs)find(library, "LLVMPY_" #name))) return 0;
    LLVM_FUNCTIONS(LOAD)
    InitializeNativeTarget();
    InitializeNativeAsmPrinter();
    InitializeNativeAsmParser();
    return 1;
}

#ifdef _WIN32
static HMODULE own_libraries[64]; /* those that the program's C files are linked with */
static int own_count;
#endif

/* Lets the program that is about to run use the functions of a library */
bool load_library(Text path) {
#ifdef _WIN32
    if (own_count == 64) return false;
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4096);
    for (wchar_t *c = wide; *c; c++) {
        if (*c == '/') *c = '\\';
    }
    HMODULE library = LoadLibraryW(wide);
    if (library) own_libraries[own_count++] = library;
    return library != NULL;
#else
    return dlopen(path, RTLD_NOW | RTLD_GLOBAL) != NULL;
#endif
}

#ifdef _WIN32
/* Functions that C files can use although no library of Windows has them: Clang adds them to a program file, so
   kurz run gives its own. They write to the same output as the others. */
#define OWN(name) {#name, (void *)name}
static const struct {
    Text name;
    void *address;
} added_functions[] = {
    OWN(printf), OWN(fprintf), OWN(sprintf), OWN(snprintf), OWN(vprintf), OWN(vfprintf), OWN(vsprintf), OWN(vsnprintf),
    OWN(scanf), OWN(sscanf), OWN(fscanf), OWN(strcasecmp), OWN(strncasecmp), OWN(clock_gettime), OWN(gettimeofday), OWN(usleep),
};

/* Takes every system function from the same library, so that they all share one output. */
static void add_system_functions(Text code) {
    Text libraries[] = {"ucrtbase.dll", "kernel32.dll", "shell32.dll", "ws2_32.dll"};
    static void *loaded[4]; /* each library is loaded once, the first time a name is not in the ones before it */
    for (Text line = code; (line = strstr(line, "\ndeclare ")); line++) {
        Text start = strchr(line, '@') + 1, end = strpbrk(start, "(\"");
        char name[256];
        if (*start == '"' || end - start >= 256 || strncmp(start, "llvm.", 5) == 0) continue;
        memcpy(name, start, end - start);
        name[end - start] = '\0';
        void *own = NULL;
        for (int i = 0; i < own_count && !own; i++) own = find(own_libraries[i], name);
        if (own) {
            AddSymbol(name, own);
            continue;
        }
        for (int i = 0; i < 4; i++) {
            if (!loaded[i]) loaded[i] = LoadLibraryA(libraries[i]);
            void *found = find(loaded[i], strcmp(name, "_setjmp") ? name : "__intrinsic_setjmp");
            if (found) {
                AddSymbol(name, found);
                break;
            }
        }
    }
    for (size_t i = 0; i < sizeof added_functions / sizeof added_functions[0]; i++) AddSymbol(added_functions[i].name, added_functions[i].address);
    AddSymbol("___chkstk_ms", find(GetModuleHandleA("ntdll.dll"), "__chkstk"));
}
#endif

/* The parts of the support code: a function ('f'), a global ('g') or a line that always stays (' ') */
typedef struct Part {
    Text start, end, name;
    size_t name_length, lines;
    char kind;
    bool needed, small, outside; /* outside: a variable of the C library */
} Part;

typedef struct Parts {
    Part *items;
    size_t count, *table, table_size;
} Parts;

static bool name_char(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '.' || c == '$' ||
           c == '-';
}

/* The name after an @, such as rt_add in @rt_add or f_.x in @"f_.x". Gives back where it ends. */
static Text name_after(Text at, Text *name, size_t *length) {
    if (*at == '"') {
        Text end = strchr(at + 1, '"');
        if (!end) end = at + strlen(at);
        *name = at + 1;
        *length = (size_t)(end - at - 1);
        return *end ? end + 1 : end;
    }
    Text end = at;
    while (name_char(*end)) end++;
    *name = at;
    *length = (size_t)(end - at);
    return end;
}

static size_t name_hash(Text name, size_t length) {
    size_t hash = 14695981039346656037u;
    for (size_t i = 0; i < length; i++) hash = (hash ^ (unsigned char)name[i]) * 1099511628211u;
    return hash;
}

static Parts parts_of(Text support) {
    Parts parts = {malloc(1024 * sizeof(Part)), 0, NULL, 64};
    size_t capacity = 1024;
    for (Text line = support; *line;) {
        Text end = strchr(line, '\n');
        end = end ? end + 1 : line + strlen(line);
        bool is_function = strncmp(line, "define ", 7) == 0, is_global = *line == '@';
        Text last = end;
        size_t lines = 1;
        /* a function's body goes on until a line that is only }, with Windows line ends too */
        while (is_function && *last && !(last[0] == '}' && (last[1] == '\n' || last[1] == '\r' || !last[1]))) {
            Text next = strchr(last, '\n');
            last = next ? next + 1 : last + strlen(last);
            lines++;
        }
        if (is_function && *last) {
            Text next = strchr(last, '\n');
            last = next ? next + 1 : last + strlen(last);
        }
        if (parts.count == capacity) parts.items = realloc(parts.items, (capacity *= 2) * sizeof(Part));
        Part *part = &parts.items[parts.count++];
        *part = (Part){line, last, NULL, 0, lines, ' ', true, false};
        if (is_function || is_global) {
            Text at = is_global ? line : memchr(line, '@', (size_t)(end - line));
            if (at) {
                name_after(at + 1, &part->name, &part->name_length);
                part->kind = is_global ? 'g' : 'f';
                /* LLVM's own lists, such as @llvm.used, always stay */
                part->needed = part->name_length > 5 && strncmp(part->name, "llvm.", 5) == 0;
                Text equals = is_global ? strstr(at, " = ") : NULL;
                part->outside = equals && equals < end && strncmp(equals + 3, "external ", 9) == 0;
            }
        }
        line = last;
    }
    while (parts.table_size < parts.count * 2) parts.table_size *= 2;
    parts.table = calloc(parts.table_size, sizeof *parts.table);
    for (size_t p = 0; p < parts.count; p++) {
        if (!parts.items[p].name_length) continue;
        size_t i = name_hash(parts.items[p].name, parts.items[p].name_length) & (parts.table_size - 1);
        while (parts.table[i]) i = (i + 1) & (parts.table_size - 1);
        parts.table[i] = p + 1;
    }
    return parts;
}

static Part *find_part(Parts *parts, Text name, size_t length) {
    for (size_t i = name_hash(name, length) & (parts->table_size - 1); parts->table[i]; i = (i + 1) & (parts->table_size - 1)) {
        Part *part = &parts->items[parts->table[i] - 1];
        if (part->name_length == length && memcmp(part->name, name, length) == 0) return part;
    }
    return NULL;
}

/* Marks each part that the code from start to end names, and the parts that those name, and so on. */
static void mark_named(Text start, Text end, Parts *parts, size_t *waiting, size_t *waiting_count) {
    for (Text at = start; (at = memchr(at, '@', (size_t)(end - at))) != NULL;) {
        Text name;
        size_t length;
        at = name_after(at + 1, &name, &length);
        Part *part = length ? find_part(parts, name, length) : NULL;
        if (part && !part->needed) {
            part->needed = true;
            waiting[(*waiting_count)++] = (size_t)(part - parts->items);
        }
    }
}

/* Leaves out the functions and globals of the support code that the program can never reach, so that LLVM does not
   improve and translate them each time. used: the program's own code. */
Text llvm_reachable(Text support, Text used) {
    Parts parts = parts_of(support);
    size_t *waiting = malloc((parts.count + 1) * sizeof *waiting), waiting_count = 0;
    for (size_t p = 0; p < parts.count; p++) {
        if (parts.items[p].needed) waiting[waiting_count++] = p;
    }
    mark_named(used, used + strlen(used), &parts, waiting, &waiting_count);
    while (waiting_count) {
        Part *part = &parts.items[waiting[--waiting_count]];
        mark_named(part->start, part->end, &parts, waiting, &waiting_count);
    }
    char *result = malloc(strlen(support) + 1), *out = result;
    for (size_t p = 0; p < parts.count; p++) {
        if (!parts.items[p].needed) continue;
        memcpy(out, parts.items[p].start, (size_t)(parts.items[p].end - parts.items[p].start));
        out += parts.items[p].end - parts.items[p].start;
    }
    *out = 0;
    free(parts.items);
    free(parts.table);
    free(waiting);
    return result;
}

/* Running sooner. The support code is split in two: its small functions stay with each program, so that LLVM can build
   them into it, and the rest, such as collecting unused memory, JSON and the web, is turned into machine code once and
   kept in the cache folder. kurz run then only loads it. */
#define SMALL_FUNCTION 40 /* lines */
#define SPLIT_VERSION 5   /* change it when the way of splitting changes, so that old machine code is not used */

static char *heavy_code; /* the machine code of the rest, for llvm_run */
static size_t heavy_size;
static Text cache_folder; /* kurz run: where machine code is kept, so that a program that has not changed is not made again */
static char *waiting[64]; /* kurz run: the code that llvm_add was given, to be made into machine code by llvm_run if needed */
static size_t waiting_count;

typedef struct Out {
    char *text;
    size_t length, capacity;
} Out;

static void out_add(Out *out, Text text, size_t length) {
    if (out->length + length + 1 > out->capacity) {
        while (out->length + length + 1 > out->capacity) out->capacity = out->capacity ? out->capacity * 2 : 65536;
        out->text = realloc(out->text, out->capacity);
    }
    memcpy(out->text + out->length, text, length);
    out->length += length;
    out->text[out->length] = 0;
}

static void out_text(Out *out, Text text) {
    out_add(out, text, strlen(text));
}

/* Whether both halves use this function or global, so that it needs one name for both. Names that do not start with
   rt_ get kurz.rt. in front, so that they cannot meet a name in the program's own C files. Those of the C library, such as
   stdout on Linux, keep their name. */
static bool is_shared(Part *part) {
    return part && !part->outside && (part->kind == 'g' || (part->kind == 'f' && !part->small));
}

/* Copies code, with the new names of shared functions and globals. Text in quotes stays as it is. */
static void copy_code(Out *out, Parts *parts, Text start, Text end) {
    Text done = start;
    for (Text at = start; at < end; at++) {
        if (*at == '"') {
            Text close = memchr(at + 1, '"', (size_t)(end - at - 1));
            if (!close) break;
            at = close;
        } else if (*at == '@') {
            Text name;
            size_t length;
            Text after = name_after(at + 1, &name, &length);
            Part *part = length ? find_part(parts, name, length) : NULL;
            if (is_shared(part) && !(length > 3 && strncmp(name, "rt_", 3) == 0)) {
                out_add(out, done, (size_t)(at - done));
                out_text(out, "@\"kurz.rt.");
                out_add(out, name, length);
                out_text(out, "\"");
                done = after;
            }
            at = after - 1;
        }
    }
    out_add(out, done, (size_t)(end - done));
}

/* declare ... for a function that the other half holds: its first line up to the end of its inputs, without their
   names */
static bool add_declaration(Out *out, Parts *parts, Part *part) {
    Text after_define = part->start + 7, name;
    size_t length;
    if (strncmp(after_define, "internal ", 9) == 0) after_define += 9;
    Text open = name_after(memchr(part->start, '@', (size_t)(part->end - part->start)) + 1, &name, &length);
    if (*open != '(') return false;
    out_text(out, "declare ");
    copy_code(out, parts, after_define, open + 1);
    int depth = 0;
    for (Text at = open + 1, input = open + 1;; at++) {
        if (!*at || *at == '\n') return false;
        if (*at == '(') {
            depth++;
        } else if (*at == ')' && depth > 0) {
            depth--;
        } else if (*at == ',' || *at == ')') {
            /* the name is the last word, such as %0 in "ptr noundef %0" */
            Text word = at;
            while (word > input && word[-1] != ' ') word--;
            copy_code(out, parts, input, *word == '%' && word - 1 > input ? word - 1 : at);
            if (*at == ')') break;
            out_text(out, ",");
            input = at + 1;
        }
    }
    out_text(out, ")\n");
    return true;
}

/* @name = external global type, for a global that the other half holds */
static bool add_global_declaration(Out *out, Parts *parts, Part *part) {
    Text equals = strstr(part->start, " = "), line_end = strchr(part->start, '\n');
    if (!equals || !line_end || equals > line_end) return false;
    Text global = strstr(equals, " global "), constant = strstr(equals, " constant ");
    if (global && global > line_end) global = NULL;
    if (constant && constant > line_end) constant = NULL;
    if (!global && !constant) return false;
    bool is_constant = !global || (constant && constant < global);
    Text type = is_constant ? constant + 10 : global + 8, end = type;
    if (*end == '[' || *end == '{' || *end == '<') {
        int depth = 0;
        do {
            if (*end == '[' || *end == '{' || *end == '<') depth++;
            if (*end == ']' || *end == '}' || *end == '>') depth--;
            end++;
        } while (depth > 0 && end < line_end);
    } else {
        while (end < line_end && *end != ' ' && *end != ',') end++;
    }
    copy_code(out, parts, part->start, equals);
    out_text(out, is_constant ? " = external constant " : " = external global ");
    out_add(out, type, (size_t)(end - type));
    out_text(out, "\n");
    return true;
}

/* A shared function or global as the half that holds it writes it: without "internal" or "private", so that the other
   half can use it */
static void add_shared(Out *out, Parts *parts, Part *part) {
    Text start = part->start;
    /* dso_local: it is in this same half, so LLVM can reach it directly and needs no table of addresses */
    if (part->kind == 'f') {
        out_text(out, "define dso_local ");
        start += 7;
        if (strncmp(start, "internal ", 9) == 0) start += 9;
        if (strncmp(start, "dso_local ", 10) == 0) start += 10;
    } else {
        Text equals = strstr(start, " = ");
        copy_code(out, parts, start, equals + 3);
        out_text(out, "dso_local ");
        start = equals + 3;
        if (strncmp(start, "internal ", 9) == 0) start += 9;
        if (strncmp(start, "private ", 8) == 0) start += 8;
        if (strncmp(start, "dso_local ", 10) == 0) start += 10; /* it can be there already */
    }
    copy_code(out, parts, start, part->end);
}

static FILE *open_file(Text path, Text mode) {
#ifdef _WIN32
    wchar_t wide[4096], wide_mode[8];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4096);
    MultiByteToWideChar(CP_UTF8, 0, mode, -1, wide_mode, 8);
    return _wfopen(wide, wide_mode);
#else
    return fopen(path, mode);
#endif
}

/* The whole of a file, or NULL. */
static char *read_file(Text path, size_t *size) {
    FILE *file = open_file(path, "rb");
    if (!file) return NULL;
    fseek(file, 0, SEEK_END);
    long length = ftell(file);
    fseek(file, 0, SEEK_SET);
    char *bytes = length > 0 ? malloc((size_t)length) : NULL;
    bool worked = bytes && fread(bytes, 1, (size_t)length, file) == (size_t)length;
    fclose(file);
    if (!worked) {
        free(bytes);
        return NULL;
    }
    *size = (size_t)length;
    return bytes;
}

static Ref make_machine(Ref code, Text relocations, Text code_model, Text triple_end, bool improve);

#ifdef _WIN32
#define JIT_TRIPLE_END "-elf" /* LLVM runs code straight from memory on Windows in the ELF format */
#else
#define JIT_TRIPLE_END ""
#endif

#define KEEP_HEAVY 8 /* how many machine code files of the support code are kept: one for each mix of it */
#define KEEP_PROGRAMS 50 /* and of programs */

typedef struct {
    char name[256];
    double age; /* seconds since it was last changed */
} CacheFile;

static void remove_cache_file(Text folder, Text name) {
    char path[4400];
    write_text(path, sizeof path, "%s/%s", folder, name);
#ifdef _WIN32
    wchar_t wide[4400];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4400);
    DeleteFileW(wide);
#else
    remove(path);
#endif
}

/* The files in folder whose names start with kind, up to most of them. */
static size_t cache_files(Text folder, Text kind, CacheFile *files, size_t most) {
    size_t count = 0;
#ifdef _WIN32
    char pattern[4400];
    wchar_t wide[4400];
    write_text(pattern, sizeof pattern, "%s/%s-*", folder, kind);
    MultiByteToWideChar(CP_UTF8, 0, pattern, -1, wide, 4400);
    WIN32_FIND_DATAW found;
    HANDLE search = FindFirstFileW(wide, &found);
    if (search == INVALID_HANDLE_VALUE) return 0;
    FILETIME now_time;
    GetSystemTimeAsFileTime(&now_time);
    ULARGE_INTEGER now = {.LowPart = now_time.dwLowDateTime, .HighPart = now_time.dwHighDateTime};
    do {
        ULARGE_INTEGER changed = {.LowPart = found.ftLastWriteTime.dwLowDateTime, .HighPart = found.ftLastWriteTime.dwHighDateTime};
        CacheFile *file = &files[count];
        if (WideCharToMultiByte(CP_UTF8, 0, found.cFileName, -1, file->name, sizeof file->name, NULL, NULL) == 0) continue;
        file->age = (double)(now.QuadPart - changed.QuadPart) / 1e7;
        count++;
    } while (count < most && FindNextFileW(search, &found));
    FindClose(search);
#else
    DIR *directory = opendir(folder);
    if (!directory) return 0;
    time_t now = time(NULL);
    struct dirent *entry;
    while (count < most && (entry = readdir(directory)) != NULL) {
        if (strncmp(entry->d_name, kind, strlen(kind)) != 0 || entry->d_name[strlen(kind)] != '-' || strlen(entry->d_name) >= sizeof files[0].name) continue;
        char path[4400];
        struct stat info;
        write_text(path, sizeof path, "%s/%s", folder, entry->d_name);
        if (stat(path, &info) != 0) continue;
        strcpy(files[count].name, entry->d_name);
        files[count].age = difftime(now, info.st_mtime);
        count++;
    }
    closedir(directory);
#endif
    return count;
}

/* Removes machine code that is no longer used: that of other versions of Kurz (whose names do not start with ours),
   all but the newest few that are left, and files that were left half written over an hour ago. */
static void clean_cache(Text folder, Text kind, Text ours, size_t keep) {
    static CacheFile files[512];
    size_t count = cache_files(folder, kind, files, 512);
    size_t kept = 0;
    for (size_t i = 0; i < count; i++) {
        Text name = files[i].name;
        bool partial = strstr(name, ".o.") != NULL;
        if (partial ? files[i].age > 3600 : strncmp(name, ours, strlen(ours)) != 0) remove_cache_file(folder, name);
        else if (!partial) files[kept++] = files[i];
    }
    while (kept > keep) {
        size_t oldest = 0;
        for (size_t i = 1; i < kept; i++)
            if (files[i].age > files[oldest].age) oldest = i;
        remove_cache_file(folder, files[oldest].name);
        files[oldest] = files[--kept];
    }
}

/* Keeps bytes at path. They are written under another name first, so that a program that runs at the same time never
   reads half of them. */
static void save_file(Text path, const char *bytes, size_t size) {
    char partial[4200];
    write_text(partial, sizeof partial, "%s.%u", path, (unsigned)clock());
    FILE *file = open_file(partial, "wb");
    if (!file) return;
    bool written = fwrite(bytes, 1, size, file) == size;
    fclose(file);
#ifdef _WIN32
    wchar_t from[4200], to[4200];
    MultiByteToWideChar(CP_UTF8, 0, partial, -1, from, 4200);
    MultiByteToWideChar(CP_UTF8, 0, path, -1, to, 4200);
    if (!written || !MoveFileExW(from, to, MOVEFILE_REPLACE_EXISTING)) DeleteFileW(from);
#else
    if (!written || rename(partial, path) != 0) remove(partial);
#endif
}

/* The settings for machine code that is kept in a file and put in place when it is loaded: on Intel and AMD
   processors, plain addresses of 64 bits, which LLVM can always fill in, wherever the code ends up. */
static Ref machine_for_memory(Ref code, bool improve) {
    Text triple;
    GetTarget(code, &triple);
    bool is_x64 = strncmp(triple, "x86_64", 6) == 0;
    return make_machine(code, is_x64 ? "static" : "pic", is_x64 ? "large" : "jitdefault", JIT_TRIPLE_END, improve);
}

static Ref kept_machine(Ref code) {
    return machine_for_memory(code, true);
}

/* Turns the rest into machine code and keeps it at path, in folder. */
static bool make_heavy_code(Parts *parts, Text path, Text folder) {
    if (isatty(2)) fputs("Kurz is getting ready, which takes some seconds the first time...\n", stderr);
    Out code = {0};
    for (size_t p = 0; p < parts->count; p++) {
        Part *part = &parts->items[p];
        if (is_shared(part)) add_shared(&code, parts, part);
        else copy_code(&code, parts, part->start, part->end);
    }
    Text problem = "";
    Ref module_of_rest = ParseAssembly(GetGlobalContext(), code.text, &problem);
    free(code.text);
    if (!module_of_rest) return false;
    Ref memory = TargetMachineEmitToMemory(kept_machine(module_of_rest), module_of_rest, 1, &problem);
    if (!memory) return false;
    heavy_size = GetBufferSize(memory);
    heavy_code = malloc(heavy_size);
    memcpy(heavy_code, GetBufferStart(memory), heavy_size);
    save_file(path, heavy_code, heavy_size);
    char ours[64];
    write_text(ours, sizeof ours, "heavy-%d-%d-", SPLIT_VERSION, SMALL_FUNCTION);
    clean_cache(folder, "heavy", ours, KEEP_HEAVY);
    return true;
}

/* Whether a function can stay with the program: it is short, and uses no globals and no outside functions, such as
   those of the C library. Only the other half has those, so that there is one of each, which all the code shares. */
static bool can_stay(Parts *parts, Part *function) {
    if (function->lines > SMALL_FUNCTION) return false;
    for (Text at = function->start; (at = memchr(at, '@', (size_t)(function->end - at))) != NULL;) {
        Text name;
        size_t length;
        at = name_after(at + 1, &name, &length);
        if (!length || (length > 5 && strncmp(name, "llvm.", 5) == 0)) continue;
        Part *part = find_part(parts, name, length);
        if (!part || part->kind == 'g') return false;
    }
    return true;
}

/* Gives back the small half, to go with the program's code, and gets the machine code of the rest ready for llvm_run.
   "" if it cannot, and then the whole support code is used as before. folder: where the machine code is kept. */
Text llvm_split(Text support, Text folder) {
    cache_folder = folder;
    Parts parts = parts_of(support);
    for (size_t p = 0; p < parts.count; p++) {
        Part *part = &parts.items[p];
        if (part->kind == 'f') part->small = can_stay(&parts, part);
        if (part->name_length > 5 && strncmp(part->name, "llvm.", 5) == 0) {
            free(parts.items);
            free(parts.table);
            return "";
        }
    }
    char path[4200];
    write_text(path, sizeof path, "%s/heavy-%d-%d-%016llx.o", folder, SPLIT_VERSION, SMALL_FUNCTION,
               (unsigned long long)name_hash(support, strlen(support)));
    Out small = {0};
    heavy_code = read_file(path, &heavy_size);
    bool worked = heavy_code || make_heavy_code(&parts, path, folder);
    for (size_t p = 0; worked && p < parts.count; p++) {
        Part *part = &parts.items[p];
        if (part->kind == 'g' && !part->outside) worked = add_global_declaration(&small, &parts, part);
        else if (part->kind == 'f' && !part->small) worked = add_declaration(&small, &parts, part);
        else copy_code(&small, &parts, part->start, part->end);
    }
    free(parts.items);
    free(parts.table);
    if (!worked) {
        free(heavy_code);
        heavy_code = NULL;
        free(small.text);
        return "";
    }
    return small.text;
}

/* Adds code to the program. Gives back the problem, or "". */
Text llvm_add(Text code) {
    if (cache_folder && waiting_count < 64) {
        size_t length = strlen(code) + 1;
        waiting[waiting_count] = malloc(length);
        memcpy(waiting[waiting_count++], code, length);
        return "";
    }
    Text problem = "";
    Ref added = ParseAssembly(GetGlobalContext(), code, &problem);
    if (!added) return problem;
#ifdef _WIN32
    add_system_functions(code);
#endif
    if (!module) {
        module = added;
    } else if (LinkModules(module, added, &problem)) {
        return problem;
    }
    return VerifyModule(module, &problem) ? problem : ""; /* true when the code is broken */
}

/* Lets LLVM improve the whole program, or the rest of the support code. */
static Ref make_machine(Ref code, Text relocations, Text code_model, Text triple_end, bool improve) {
    Text triple, layout, problem;
    char full[256];
    GetTarget(code, &triple);
    write_text(full, sizeof full, "%s%s", triple, triple_end);
    Ref target = GetTargetFromTriple(triple, &problem);
    /* Any 64-bit Intel or AMD processor. Naming it lets LLVM use what is fastest on them, such as quicker division. */
    Text processor = strncmp(triple, "x86_64", 6) == 0 ? "x86-64" : "";
    Ref machine = target ? CreateTargetMachine(target, full, processor, "", 2, relocations, code_model, 0, 0, "") : NULL;
    if (!machine) {
        fputs("LLVM does not support ", stderr);
        fputs(triple, stderr);
        fputs("\n", stderr);
        exit(1);
    }
    CopyStringRepOfTargetData(CreateTargetMachineData(machine), &layout);
    SetDataLayout(code, layout);
    if (!improve) return machine;
    Ref builder = CreatePassBuilder(machine, CreatePipelineTuningOptions());
    RunNewModulePassManager(buildPerModuleDefaultPipeline(builder, 2), code, builder);
    return machine;
}

static Ref optimise(Ref code, Text relocations, Text code_model, Text triple_end) {
    return make_machine(code, relocations, code_model, triple_end, true);
}

#define PROGRAM_VERSION 1

static Ref make_engine(Ref code, Ref machine) {
    Text problem;
#if defined(__aarch64__)
    Ref engine = CreateMCJITCompiler(code, machine, true, &problem);
#else
    Ref engine = CreateMCJITCompiler(code, machine, false, &problem);
#endif
    if (!engine) {
        fputs("LLVM cannot run this program: ", stderr);
        fputs(problem, stderr);
        fputs("\n", stderr);
        exit(1);
    }
    return engine;
}

/* The machine code of the waiting code: kept from an earlier run, or made now and kept. */
static char *program_code(size_t *size) {
    size_t hash = PROGRAM_VERSION;
    for (size_t i = 0; i < waiting_count; i++) hash = hash * 31 + name_hash(waiting[i], strlen(waiting[i])) + strlen(waiting[i]);
    char path[4200], ours[64];
    write_text(ours, sizeof ours, "program-%d-", PROGRAM_VERSION);
    write_text(path, sizeof path, "%s/%s%016llx.o", cache_folder, ours, (unsigned long long)hash);
    char *code = read_file(path, size);
    if (code) return code;
    for (size_t i = 0; i < waiting_count; i++) {
        Text problem = "";
        Ref added = ParseAssembly(GetGlobalContext(), waiting[i], &problem);
        if (added && module && LinkModules(module, added, &problem)) added = NULL;
        else if (added && !module) module = added;
        if (!added || (i == waiting_count - 1 && VerifyModule(module, &problem))) {
            fputs("LLVM rejected Kurz's output. This is a bug in Kurz:\n", stderr);
            fputs(problem, stderr);
            fputs("\n", stderr);
            exit(1);
        }
    }
    Text problem;
    Ref memory = TargetMachineEmitToMemory(kept_machine(module), module, 1, &problem);
    if (!memory) return NULL;
    *size = GetBufferSize(memory);
    code = malloc(*size);
    memcpy(code, GetBufferStart(memory), *size);
    save_file(path, code, *size);
    clean_cache(cache_folder, "program", ours, KEEP_PROGRAMS);
    return code;
}

/* An engine that runs machine code: the program's, and that of the rest of the support code. */
static Ref engine_of_kept_code(void) {
    size_t size;
    char *code = program_code(&size);
    if (!code) return NULL;
#ifdef _WIN32
    for (size_t i = 0; i < waiting_count; i++) add_system_functions(waiting[i]);
#endif
    /* An empty module, which only names the system, to make the engine with */
    Text triple = strstr(waiting[0], "target triple = \"");
    if (!triple) return NULL;
    char empty[512];
    write_text(empty, sizeof empty, "%.*s\n", (int)(strchr(triple + 17, '"') + 1 - triple), triple);
    Text problem;
    Ref nothing = ParseAssembly(GetGlobalContext(), empty, &problem);
    if (!nothing) return NULL;
    Ref engine = make_engine(nothing, kept_machine(nothing));
    if (heavy_code) MCJITAddObjectFile(engine, CreateObjectFile(heavy_code, heavy_size));
    MCJITAddObjectFile(engine, CreateObjectFile(code, size));
    return engine;
}

/* A large C file goes to the program as finished machine code, which is made once: LLVM would need a minute to improve
   it again each time the program changes. Gives back the problem, or "". */
static char *library_codes[64];
static size_t library_sizes[64], library_count;

Text llvm_add_library(Text code, Text folder) {
    if (library_count == 64) return "there are too many C files";
    char path[4200], ours[64];
    write_text(ours, sizeof ours, "library-%d-", PROGRAM_VERSION);
    write_text(path, sizeof path, "%s/%s%016llx.o", folder, ours, (unsigned long long)name_hash(code, strlen(code)));
    size_t size;
    char *machine_code = read_file(path, &size);
    if (!machine_code) {
        Text problem = "";
        Ref library = ParseAssembly(GetGlobalContext(), code, &problem);
        if (!library) return problem;
        Ref memory = TargetMachineEmitToMemory(machine_for_memory(library, false), library, 1, &problem);
        if (!memory) return problem;
        size = GetBufferSize(memory);
        machine_code = malloc(size);
        memcpy(machine_code, GetBufferStart(memory), size);
        save_file(path, machine_code, size);
        clean_cache(folder, "library", ours, KEEP_HEAVY);
    }
#ifdef _WIN32
    add_system_functions(code);
#endif
    library_codes[library_count] = machine_code;
    library_sizes[library_count++] = size;
    return "";
}

/* When a file was changed and how long it is, to see whether it is still the same */
Text file_stamp(Text path) {
    static char stamp[64];
#ifdef _WIN32
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4096);
    WIN32_FILE_ATTRIBUTE_DATA data;
    if (!GetFileAttributesExW(wide, GetFileExInfoStandard, &data)) return "";
    write_text(stamp, sizeof stamp, "%lx%08lx-%lu", data.ftLastWriteTime.dwHighDateTime, data.ftLastWriteTime.dwLowDateTime, data.nFileSizeLow);
#else
    struct stat info;
    if (stat(path, &info)) return "";
#ifdef __APPLE__
    long parts = info.st_mtimespec.tv_nsec;
#else
    long parts = info.st_mtim.tv_nsec;
#endif
    write_text(stamp, sizeof stamp, "%lld.%09ld-%lld", (long long)info.st_mtime, parts, (long long)info.st_size);
#endif
    return stamp;
}

/* Runs the program straight from memory. Gives back its exit code. */
int64_t llvm_run(Text *arguments, int64_t count) {
    Ref engine = cache_folder ? engine_of_kept_code() : NULL;
    if (!engine) {
        /* the machine code could not be kept: the code goes to LLVM as before, unless it is there already */
        cache_folder = NULL;
        bool parsed = module != NULL;
        for (size_t i = 0; !parsed && i < waiting_count; i++) {
            Text problem = llvm_add(waiting[i]);
            if (*problem) {
                fputs("LLVM rejected Kurz's output. This is a bug in Kurz:\n", stderr);
                fputs(problem, stderr);
                fputs("\n", stderr);
                exit(1);
            }
        }
        engine = make_engine(module, optimise(module, "pic", "jitdefault", JIT_TRIPLE_END));
        if (heavy_code) MCJITAddObjectFile(engine, CreateObjectFile(heavy_code, heavy_size));
    }
    for (size_t i = 0; i < library_count; i++) MCJITAddObjectFile(engine, CreateObjectFile(library_codes[i], library_sizes[i]));
    FinalizeObject(engine);
    int (*start)(int, Text *) = (int (*)(int, Text *))GetFunctionAddress(engine, "kurz_main");
    return start((int)count, arguments);
}

/* Saves the program as an object file, ready to be turned into a program file. */
int64_t llvm_save(Text path) {
    Text problem;
    Ref memory = TargetMachineEmitToMemory(optimise(module, "pic", "default", ""), module, 1, &problem);
    if (!memory) return 0;
#ifdef _WIN32
    wchar_t wide[4096];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide, 4096);
    FILE *file = _wfopen(wide, L"wb");
#else
    FILE *file = fopen(path, "wb");
#endif
    if (!file) return 0;
    size_t size = GetBufferSize(memory), written = fwrite(GetBufferStart(memory), 1, size, file);
    return fclose(file) == 0 && written == size;
}

/* The value of an environment variable, or "" */
Text setting(Text name) {
    static char value[4096];
#ifdef _WIN32
    wchar_t wide_name[256], wide_value[2048];
    MultiByteToWideChar(CP_UTF8, 0, name, -1, wide_name, 256);
    if (!GetEnvironmentVariableW(wide_name, wide_value, 2048)) return "";
    WideCharToMultiByte(CP_UTF8, 0, wide_value, -1, value, sizeof value, NULL, NULL);
    return value;
#else
    Text found = getenv(name);
    if (!found) return "";
    write_text(value, sizeof value, "%s", found);
    return value;
#endif
}

/* Whether there is a folder with this name */
int64_t has_folder(Text path) {
#ifdef _WIN32
    wchar_t wide_path[2048];
    MultiByteToWideChar(CP_UTF8, 0, path, -1, wide_path, 2048);
    DWORD found = GetFileAttributesW(wide_path);
    return found != INVALID_FILE_ATTRIBUTES && (found & FILE_ATTRIBUTE_DIRECTORY);
#else
    struct stat details;
    return stat(path, &details) == 0 && S_ISDIR(details.st_mode);
#endif
}

/* Waits, such as for a virus scanner to let go of a file */
void pause_for(int64_t milliseconds) {
#ifdef _WIN32
    Sleep((DWORD)milliseconds);
#else
    usleep((useconds_t)(milliseconds * 1000));
#endif
}

/* Whether a program file cannot get this name, because a folder has it */
int64_t is_folder(Text path) {
#ifdef _WIN32
    return 0; /* program files end in .exe there */
#else
    struct stat details;
    return stat(path, &details) == 0 && S_ISDIR(details.st_mode);
#endif
}
