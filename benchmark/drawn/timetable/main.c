#include <stdbool.h>
#include <stdio.h>
#include <string.h>

#define DAYS 5
#define HOURS 5
#define CLASSES 5
#define TEACHERS 7
#define SUBJECTS 8
#define LESSONS (CLASSES * 20)

static const char *DAY_NAMES[] = {"Mon", "Tue", "Wed", "Thu", "Fri"};
static const char *CLASS_NAMES[] = {"1A", "1B", "2A", "2B", "3A"};

enum { BERG, COLE, DIAZ, KHAN, LEE, MOSS, VEGA };
enum { NO_ROOM, LAB, HALL };

static const struct {
    const char *name;
    bool away[DAYS];
} PEOPLE[TEACHERS] = {
    {"Berg", {0, 0, 1, 0, 0}}, {"Cole"}, {"Diaz"}, {"Khan", {0, 0, 0, 0, 1}}, {"Lee"}, {"Moss"}, {"Vega", {1, 1, 0, 0, 0}},
};

static const struct {
    const char *name;
    int teacher, count, room;
} PLAN[SUBJECTS] = {
    {"maths", KHAN, 4, NO_ROOM},  {"english", LEE, 4, NO_ROOM}, {"science", DIAZ, 2, LAB}, {"history", MOSS, 2, NO_ROOM},
    {"sport", BERG, 2, HALL},     {"art", COLE, 2, NO_ROOM},    {"music", VEGA, 2, HALL},  {"coding", DIAZ, 2, LAB},
};

typedef struct {
    int day, hour;
} Slot;

typedef struct {
    int group, subject;
    bool placed;
    Slot slot;
} Lesson;

static Lesson lessons[LESSONS];
static bool class_busy[CLASSES][DAYS][HOURS], teacher_busy[TEACHERS][DAYS][HOURS], room_busy[3][DAYS][HOURS];
static bool subject_busy[CLASSES][SUBJECTS][DAYS];
static int lesson_count, tries;

static bool is_free(const Lesson *x, int day, int hour) {
    int teacher = PLAN[x->subject].teacher, room = PLAN[x->subject].room;
    return !PEOPLE[teacher].away[day] && !class_busy[x->group][day][hour] && !teacher_busy[teacher][day][hour] &&
           !subject_busy[x->group][x->subject][day] && !(room && room_busy[room][day][hour]);
}

static void set_busy(const Lesson *x, Slot slot, bool busy) {
    int teacher = PLAN[x->subject].teacher, room = PLAN[x->subject].room;
    class_busy[x->group][slot.day][slot.hour] = busy;
    teacher_busy[teacher][slot.day][slot.hour] = busy;
    subject_busy[x->group][x->subject][slot.day] = busy;
    if (room) room_busy[room][slot.day][slot.hour] = busy;
}

static int find_options(const Lesson *lesson, Slot *options) {
    int count = 0;
    for (int hour = 0; hour < HOURS; hour++)
        for (int day = 0; day < DAYS; day++)
            if (is_free(lesson, day, hour)) options[count++] = (Slot){day, hour};
    return count;
}

// Places the lesson with the fewest options first, and goes back if one has none
static bool solve(void) {
    Lesson *best = NULL;
    Slot best_options[DAYS * HOURS], options[DAYS * HOURS];
    int best_count = 0;
    for (int i = 0; i < lesson_count; i++) {
        if (lessons[i].placed) continue;
        int count = find_options(&lessons[i], options);
        if (!best || count < best_count) {
            best = &lessons[i];
            best_count = count;
            memcpy(best_options, options, sizeof options);
        }
    }
    if (!best) return true;
    for (int i = 0; i < best_count; i++) {
        tries++;
        set_busy(best, best_options[i], true);
        best->slot = best_options[i];
        best->placed = true;
        if (solve()) return true;
        set_busy(best, best_options[i], false);
        best->placed = false;
    }
    return false;
}

// Prints cells without spaces after the last one
static void show_row(const char *first, const char **cells) {
    printf("%-4s", first);
    for (int day = 0; day < DAYS - 1; day++) printf("%-10s", cells[day]);
    printf("%s\n", cells[DAYS - 1]);
}

static void show(int group) {
    show_row(CLASS_NAMES[group], DAY_NAMES);
    for (int hour = 0; hour < HOURS; hour++) {
        const char *cells[DAYS] = {"-", "-", "-", "-", "-"};
        for (int i = 0; i < lesson_count; i++)
            if (lessons[i].group == group && lessons[i].slot.hour == hour) cells[lessons[i].slot.day] = PLAN[lessons[i].subject].name;
        char first[12];
        sprintf(first, "%d", hour + 1);
        show_row(first, cells);
    }
}

int main(void) {
    for (int group = 0; group < CLASSES; group++)
        for (int subject = 0; subject < SUBJECTS; subject++)
            for (int i = 0; i < PLAN[subject].count; i++) lessons[lesson_count++] = (Lesson){group, subject};
    bool solved = solve();
    printf("%d lessons, %s after %d tries\n", lesson_count, solved ? "solved" : "no solution", tries);
    for (int group = 0; group < CLASSES; group++) show(group);
    for (int teacher = 0; teacher < TEACHERS; teacher++) {
        bool days[DAYS] = {false};
        int count = 0;
        for (int i = 0; i < lesson_count; i++) {
            if (PLAN[lessons[i].subject].teacher != teacher) continue;
            days[lessons[i].slot.day] = true;
            count++;
        }
        printf("%s: %d hours on", PEOPLE[teacher].name, count);
        for (int day = 0; day < DAYS; day++)
            if (days[day]) printf(" %s", DAY_NAMES[day]);
        printf("\n");
    }
}
