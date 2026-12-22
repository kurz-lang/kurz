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
#ifdef _WIN32
#include <windows.h>
#else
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

/* The same layout as in runtime.c */
typedef struct List {
    int64_t length, capacity;
    int64_t *items;
    int64_t pointers;
} List;

/* result, name, inputs */
#define LLVM_FUNCTIONS(F) \
    F(void, InitializeNativeTarget, (void)) \
    F(void, InitializeNativeAsmPrinter, (void)) \
    F(Ref, GetGlobalContext, (void)) \
    F(Ref, ParseAssembly, (Ref, Text, Text *)) \
    F(int, LinkModules, (Ref, Ref, Text *)) \
    F(bool, VerifyModule, (Ref, Text *)) \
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
    void *library = dlopen(path, RTLD_NOW | RTLD_LOCAL);
#endif
    if (!library) return 0;
#define LOAD(result, name, inputs) \
    if (!(name = (result(*) inputs)find(library, "LLVMPY_" #name))) return 0;
    LLVM_FUNCTIONS(LOAD)
    InitializeNativeTarget();
    InitializeNativeAsmPrinter();
    return 1;
}

#ifdef _WIN32
/* Takes every system function from the same library, so that they all share one output. */
static void add_system_functions(Text code) {
    Text libraries[] = {"ucrtbase.dll", "kernel32.dll", "shell32.dll", "ws2_32.dll"};
    for (Text line = code; (line = strstr(line, "\ndeclare ")); line++) {
        Text start = strchr(line, '@') + 1, end = strpbrk(start, "(\"");
        char name[256];
        if (*start == '"' || end - start >= 256 || strncmp(start, "llvm.", 5) == 0) continue;
        memcpy(name, start, end - start);
        name[end - start] = '\0';
        for (int i = 0; i < 4; i++) {
            void *found = find(LoadLibraryA(libraries[i]), strcmp(name, "_setjmp") ? name : "__intrinsic_setjmp");
            if (found) {
                AddSymbol(name, found);
                break;
            }
        }
    }
    AddSymbol("___chkstk_ms", find(GetModuleHandleA("ntdll.dll"), "__chkstk"));
}
#endif

/* The parts of the support code: a function, a global or a line that always stays */
typedef struct Part {
    Text start, end, name;
    size_t name_length;
    bool needed;
} Part;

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

/* Marks each part that the code from start to end names, and the parts that those name, and so on. */
static void mark_named(Text start, Text end, Part *parts, size_t *table, size_t table_size, size_t *waiting,
                       size_t *waiting_count) {
    for (Text at = start; (at = memchr(at, '@', (size_t)(end - at))) != NULL;) {
        Text name;
        size_t length;
        at = name_after(at + 1, &name, &length);
        if (!length) continue;
        for (size_t i = name_hash(name, length) & (table_size - 1); table[i]; i = (i + 1) & (table_size - 1)) {
            Part *part = &parts[table[i] - 1];
            if (part->name_length == length && memcmp(part->name, name, length) == 0) {
                if (!part->needed) {
                    part->needed = true;
                    waiting[(*waiting_count)++] = table[i] - 1;
                }
                break;
            }
        }
    }
}

/* Leaves out the functions and globals of the support code that the program can never reach, so that LLVM does not
   improve and translate them each time. used: the program's own code. */
Text llvm_reachable(Text support, Text used) {
    size_t count = 0, capacity = 1024;
    Part *parts = malloc(capacity * sizeof *parts);
    for (Text line = support; *line;) {
        Text end = strchr(line, '\n');
        end = end ? end + 1 : line + strlen(line);
        bool is_function = strncmp(line, "define ", 7) == 0, is_global = *line == '@';
        Text last = end;
        /* a function's body goes on until a line that is only }, with Windows line ends too */
        while (is_function && *last && !(last[0] == '}' && (last[1] == '\n' || last[1] == '\r' || !last[1]))) {
            Text next = strchr(last, '\n');
            last = next ? next + 1 : last + strlen(last);
        }
        if (is_function && *last) {
            Text next = strchr(last, '\n');
            last = next ? next + 1 : last + strlen(last);
        }
        if (count == capacity) parts = realloc(parts, (capacity *= 2) * sizeof *parts);
        Part *part = &parts[count++];
        part->start = line;
        part->end = last;
        part->name = NULL;
        part->name_length = 0;
        part->needed = true;
        if (is_function || is_global) {
            Text at = is_global ? line : memchr(line, '@', (size_t)(end - line));
            if (at) {
                name_after(at + 1, &part->name, &part->name_length);
                /* LLVM's own lists, such as @llvm.used, always stay */
                part->needed = part->name_length > 5 && strncmp(part->name, "llvm.", 5) == 0;
            }
        }
        line = last;
    }
    size_t table_size = 64;
    while (table_size < count * 2) table_size *= 2;
    size_t *table = calloc(table_size, sizeof *table), *waiting = malloc(count * sizeof *waiting), waiting_count = 0;
    for (size_t p = 0; p < count; p++) {
        if (!parts[p].name_length) continue;
        size_t i = name_hash(parts[p].name, parts[p].name_length) & (table_size - 1);
        while (table[i]) i = (i + 1) & (table_size - 1);
        table[i] = p + 1;
    }
    for (size_t p = 0; p < count; p++) {
        if (parts[p].needed) waiting[waiting_count++] = p;
    }
    mark_named(used, used + strlen(used), parts, table, table_size, waiting, &waiting_count);
    while (waiting_count) {
        Part *part = &parts[waiting[--waiting_count]];
        mark_named(part->start, part->end, parts, table, table_size, waiting, &waiting_count);
    }
    char *result = malloc(strlen(support) + 1), *out = result;
    for (size_t p = 0; p < count; p++) {
        if (!parts[p].needed) continue;
        memcpy(out, parts[p].start, (size_t)(parts[p].end - parts[p].start));
        out += parts[p].end - parts[p].start;
    }
    *out = 0;
    free(parts);
    free(table);
    free(waiting);
    return result;
}

/* Adds code to the program. Gives back the problem, or "". */
Text llvm_add(Text code) {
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
    return VerifyModule(module, &problem) ? "" : problem;
}

/* Lets LLVM improve the whole program. */
static Ref optimise(Text code_model, Text triple_end) {
    Text triple, layout, problem;
    char full[256];
    GetTarget(module, &triple);
    write_text(full, sizeof full, "%s%s", triple, triple_end);
    Ref target = GetTargetFromTriple(triple, &problem);
    /* Any 64-bit Intel or AMD processor. Naming it lets LLVM use what is fastest on them, such as quicker division. */
    Text processor = strncmp(triple, "x86_64", 6) == 0 ? "x86-64" : "";
    Ref machine = target ? CreateTargetMachine(target, full, processor, "", 2, "pic", code_model, 0, 0, "") : NULL;
    if (!machine) {
        fputs("LLVM does not support ", stderr);
        fputs(triple, stderr);
        fputs("\n", stderr);
        exit(1);
    }
    CopyStringRepOfTargetData(CreateTargetMachineData(machine), &layout);
    SetDataLayout(module, layout);
    Ref builder = CreatePassBuilder(machine, CreatePipelineTuningOptions());
    RunNewModulePassManager(buildPerModuleDefaultPipeline(builder, 2), module, builder);
    return machine;
}

/* Runs the program straight from memory. Gives back its exit code. */
int64_t llvm_run(List *arguments) {
#ifdef _WIN32
    Ref machine = optimise("jitdefault", "-elf");
#else
    Ref machine = optimise("jitdefault", "");
#endif
    Text problem;
#if defined(__aarch64__)
    Ref engine = CreateMCJITCompiler(module, machine, true, &problem);
#else
    Ref engine = CreateMCJITCompiler(module, machine, false, &problem);
#endif
    if (!engine) {
        fputs("LLVM cannot run this program: ", stderr);
        fputs(problem, stderr);
        fputs("\n", stderr);
        return 1;
    }
    FinalizeObject(engine);
    int (*start)(int, int64_t *) = (int (*)(int, int64_t *))GetFunctionAddress(engine, "kurz_main");
    return start((int)arguments->length, arguments->items);
}

/* Saves the program as an object file, ready to be turned into a program file. */
int64_t llvm_save(Text path) {
    Text problem;
    Ref memory = TargetMachineEmitToMemory(optimise("default", ""), module, 1, &problem);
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
