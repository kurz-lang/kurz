#include <ctype.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MOST 16
#define LONGEST 128

typedef struct {
    const char *name, *shorter, *kind, *about, *other;
} Option;

typedef struct {
    const char *name, *about;
    int input_count, option_count;
    const char *inputs[2];
    Option options[3];
} Command;

static const Command COMMANDS[] = {
    {"add", "Add a task", 1, 3, {"title"}, {
        {"level", "l", "low|normal|high", "How urgent it is", "normal"},
        {"days", "d", "int", "Days until it is due", "7"},
        {"quiet", "q", "flag", "Show nothing", ""},
    }},
    {"list", "Show the tasks", 0, 3, {0}, {
        {"find", "f", "text", "Only tasks with this text", ""},
        {"all", "a", "flag", "Also those that are done", ""},
        {"count", "c", "int", "At most this many", "20"},
    }},
    {"move", "Move a task to another place", 2, 0, {"from", "to"}},
};

typedef struct {
    const char *names[MOST];
    char values[MOST][LONGEST];
    int count;
} Values;

static char problem[2 * LONGEST];

static bool wrong(const char *form, ...) {
    va_list values;
    va_start(values, form);
    vsnprintf(problem, sizeof problem, form, values);
    va_end(values);
    return false;
}

// Splits a line at spaces, but not inside quotes; gives how many parts there are, or -1
static int split_line(const char *line, char parts[][LONGEST]) {
    int count = 0, length = 0;
    bool quoted = false, started = false;
    for (const char *c = line;; c++) {
        if (*c == '"') {
            quoted = !quoted;
            started = true;
        } else if (!*c || (*c == ' ' && !quoted)) {
            if (quoted) {
                wrong("a quote is not closed");
                return -1;
            }
            if (started) parts[count++][length] = 0;
            length = 0;
            started = false;
            if (!*c) return count;
        } else {
            parts[count][length++] = *c;
            started = true;
        }
    }
}

static bool is_choice(const char *kind, const char *value) {
    size_t length = strlen(value);
    for (const char *at = kind; at; at = strchr(at, '|')) {
        if (*at == '|') at++;
        if (strncmp(at, value, length) == 0 && (at[length] == '|' || !at[length])) return true;
    }
    return false;
}

static bool read_value(const Option *option, const char *value, char *out) {
    if (strcmp(option->kind, "int") == 0) {
        for (const char *c = value; *c || c == value; c++)
            if (!isdigit((unsigned char)*c)) return wrong("--%s needs a number, not %s", option->name, value);
        sprintf(out, "%lld", atoll(value));
        return true;
    }
    if (strchr(option->kind, '|') && !is_choice(option->kind, value)) {
        char choices[LONGEST] = "";
        for (const char *c = option->kind; *c; c++) strncat(choices, *c == '|' ? " or " : c, *c == '|' ? 4 : 1);
        return wrong("--%s must be %s, not %s", option->name, choices, value);
    }
    strcpy(out, value);
    return true;
}

static int find_option(const Command *command, const char *part) {
    for (int i = 0; i < command->option_count; i++) {
        const Option *option = &command->options[i];
        if (strncmp(part, "--", 2) == 0 ? strcmp(part + 2, option->name) == 0 : strcmp(part + 1, option->shorter) == 0) return i;
    }
    wrong("%s has no option %s", command->name, part);
    return -1;
}

static const Command *find_command(const char *name) {
    for (size_t i = 0; i < sizeof COMMANDS / sizeof *COMMANDS; i++)
        if (strcmp(COMMANDS[i].name, name) == 0) return &COMMANDS[i];
    wrong("unknown command %s", name);
    return NULL;
}

// Gives NULL if something is wrong
static const Command *parse(const char *line, Values *values) {
    char parts[MOST][LONGEST];
    int count = split_line(line, parts), inputs = 0;
    if (count < 0) return NULL;
    if (count == 0) {
        wrong("no command");
        return NULL;
    }
    const Command *command = find_command(parts[0]);
    if (!command) return NULL;
    int wanted = command->input_count;
    values->count = wanted + command->option_count;
    for (int i = 0; i < wanted; i++) values->names[i] = command->inputs[i];
    for (int i = 0; i < command->option_count; i++) {
        const Option *option = &command->options[i];
        values->names[wanted + i] = option->name;
        strcpy(values->values[wanted + i], strcmp(option->kind, "flag") == 0 ? "no" : option->other);
    }
    for (int i = 1; i < count; i++) {
        char *part = parts[i];
        if (part[0] != '-' || !part[1]) {
            if (inputs < wanted) strcpy(values->values[inputs], part);
            inputs++;
            continue;
        }
        char *value = strchr(part, '=');
        if (value) *value++ = 0;
        int found = find_option(command, part);
        if (found < 0) return NULL;
        const Option *option = &command->options[found];
        char *out = values->values[wanted + found];
        if (strcmp(option->kind, "flag") == 0) {
            if (value) {
                wrong("--%s takes no value", option->name);
                return NULL;
            }
            strcpy(out, "yes");
            continue;
        }
        if (!value) {
            if (++i == count) {
                wrong("--%s needs a value", option->name);
                return NULL;
            }
            value = parts[i];
        }
        if (!read_value(option, value, out)) return NULL;
    }
    if (inputs != wanted) {
        wrong("%s needs %d inputs, not %d", command->name, wanted, inputs);
        return NULL;
    }
    return command;
}

static void show_help(const Command *command) {
    printf("%s", command->name);
    for (int i = 0; i < command->input_count; i++) printf(" <%s>", command->inputs[i]);
    printf(": %s\n", command->about);
    for (int i = 0; i < command->option_count; i++) {
        const Option *option = &command->options[i];
        char left[LONGEST];
        int length = sprintf(left, "-%s, --%s", option->shorter, option->name);
        if (strcmp(option->kind, "flag") != 0) sprintf(left + length, " <%s>", option->kind);
        printf("  %-34s%s", left, option->about);
        if (*option->other) printf(" (%s)", option->other);
        printf("\n");
    }
}

static const char *LINES[] = {
    "add \"Buy tea\" --level high -d 2", "add Call -q --level=low", "add", "add Tea --level soon", "add Tea -d two",
    "add Tea --days", "add \"Tea", "list --all -f \"tea and cake\" --count=007", "list --quiet", "list --all=3",
    "move 3 1", "move 3", "fly away", "move - 4",
};
#define LINE_COUNT (sizeof LINES / sizeof *LINES)

int main(void) {
    Values values;
    for (size_t i = 0; i < sizeof COMMANDS / sizeof *COMMANDS; i++) show_help(&COMMANDS[i]);
    for (size_t l = 0; l < LINE_COUNT; l++) {
        const Command *command = parse(LINES[l], &values);
        if (!command) {
            printf("error: %s\n", problem);
            continue;
        }
        printf("%s: ", command->name);
        for (int i = 0; i < values.count; i++) printf("%s%s=%s", i ? ", " : "", values.names[i], values.values[i]);
        printf("\n");
    }
    long good = 0, letters = 0;
    for (int n = 0; n < 8000; n++) {
        for (size_t l = 0; l < LINE_COUNT; l++) {
            char line[LONGEST];
            snprintf(line, sizeof line, "%s %d", LINES[l], n);
            if (parse(line, &values)) {
                good++;
                for (int i = 0; i < values.count; i++) letters += strlen(values.values[i]);
            } else letters += strlen(problem);
        }
    }
    printf("%ld good lines, %ld letters\n", good, letters);
}
