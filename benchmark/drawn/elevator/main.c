#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

#define FLOORS 24
#define CAPACITY 6
#define PEOPLE 4000

typedef struct {
    int time, start, target;
} Person;

typedef struct {
    int floor, direction, count, moved;
    const Person *riders[CAPACITY];
} Lift;

typedef struct {
    const Person *items[PEOPLE];
    int first, end;
} Queue;

typedef struct {
    Queue waiting[FLOORS];
    Lift lifts[5];
    int lift_count, wait_count, trip_count;
    int waits[PEOPLE], trips[PEOPLE];
} Building;

static long state = 5;

static int below(int limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

// People get out, then others get in while there is room
static void stop(Building *b, Lift *lift, int time) {
    int stay = 0;
    for (int i = 0; i < lift->count; i++) {
        const Person *person = lift->riders[i];
        if (person->target == lift->floor) b->trips[b->trip_count++] = time - person->time;
        else lift->riders[stay++] = person;
    }
    lift->count = stay;
    Queue *queue = &b->waiting[lift->floor];
    while (queue->first < queue->end && lift->count < CAPACITY) {
        const Person *person = queue->items[queue->first++];
        b->waits[b->wait_count++] = time - person->time;
        lift->riders[lift->count++] = person;
    }
}

// The floors where this lift has something to do
static int find_goals(const Building *b, const Lift *lift, int *goals) {
    int count = 0;
    for (int i = 0; i < lift->count; i++) goals[count++] = lift->riders[i]->target;
    if (lift->count < CAPACITY)
        for (int floor = 0; floor < FLOORS; floor++)
            if (b->waiting[floor].first < b->waiting[floor].end) goals[count++] = floor;
    return count;
}

// It goes on in its direction while there is a goal, and otherwise to the nearest one
static int choose(const Building *b, const Lift *lift) {
    int goals[FLOORS + CAPACITY], nearest = lift->floor, distance = INT_MAX;
    int count = find_goals(b, lift, goals);
    for (int i = 0; i < count; i++) {
        int far = abs(goals[i] - lift->floor);
        if ((goals[i] - lift->floor) * lift->direction > 0) return lift->direction;
        if (far < distance || (far == distance && goals[i] < nearest)) {
            nearest = goals[i];
            distance = far;
        }
    }
    return (nearest > lift->floor) - (nearest < lift->floor);
}

static int run(Building *b, const Person *people) {
    int time = 0, arrived = 0;
    while (b->trip_count < PEOPLE) {
        while (arrived < PEOPLE && people[arrived].time <= time) {
            Queue *queue = &b->waiting[people[arrived].start];
            queue->items[queue->end++] = &people[arrived++];
        }
        for (int i = 0; i < b->lift_count; i++) {
            Lift *lift = &b->lifts[i];
            stop(b, lift, time);
            lift->direction = choose(b, lift);
            lift->floor += lift->direction;
            lift->moved += abs(lift->direction);
        }
        time++;
    }
    return time;
}

static int compare(const void *a, const void *b) {
    return *(const int *)a - *(const int *)b;
}

static int average(const int *numbers) {
    long sum = 0;
    for (int i = 0; i < PEOPLE; i++) sum += numbers[i];
    return sum / PEOPLE;
}

int main(void) {
    static Person people[PEOPLE];
    int time = 0;
    for (int i = 0; i < PEOPLE; i++) {
        time += below(5);
        int start = below(3) == 0 ? 0 : below(FLOORS);
        people[i] = (Person){time, start, (start + 1 + below(FLOORS - 1)) % FLOORS};
    }
    printf("%d people, the last one comes at %d\n", PEOPLE, time);
    for (int count = 2; count <= 5; count++) {
        Building *b = calloc(1, sizeof *b);
        b->lift_count = count;
        for (int i = 0; i < count; i++) b->lifts[i].floor = i * 5;
        int end = run(b, people);
        qsort(b->waits, PEOPLE, sizeof(int), compare);
        qsort(b->trips, PEOPLE, sizeof(int), compare);
        printf("%d lifts: done at %d\n", count, end);
        printf("  wait: average %d, half below %d, longest %d\n", average(b->waits), b->waits[PEOPLE / 2], b->waits[PEOPLE - 1]);
        printf("  trip: average %d, longest %d\n", average(b->trips), b->trips[PEOPLE - 1]);
        printf("  floors moved:");
        for (int i = 0; i < count; i++) printf(" %d", b->lifts[i].moved);
        printf("\n");
        free(b);
    }
}
