#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { FLIGHTS = 60000, RUNWAYS = 2, GATES = 22, AIRLINES = 6 };

typedef struct {
    int airline, arrival, deadline, ready;
    bool heavy, landing;
} Flight;

typedef struct {
    const char *name;
    int landed, diverted, departed, delay;
} Airline;

typedef enum { ARRIVE, RUNWAY_FREE, READY, STORM_OVER } Kind;

typedef struct {
    int time, order;
    Kind kind;
    Flight *flight;
} Event;

typedef struct {
    Event *events;
    int event_count, event_capacity, order;
    Flight *landing[FLIGHTS];
    int landing_count;
    Flight *leaving[FLIGHTS];
    int leaving_start, leaving_end;
    int runways, gates, longest_queue, time;
    Airline airlines[AIRLINES];
} Airport;

int random_below(int limit) {
    static int seed = 42;
    seed = (seed * 3877 + 29573) % 139968;
    return (long long)seed * limit / 139968;
}

bool before(const Event *a, const Event *b) {
    return a->time < b->time || (a->time == b->time && a->order < b->order);
}

void schedule(Airport *port, int time, Kind kind, Flight *flight) {
    if (port->event_count == port->event_capacity) {
        port->event_capacity = port->event_capacity ? port->event_capacity * 2 : 16;
        port->events = realloc(port->events, port->event_capacity * sizeof(Event));
    }
    Event event = {time, port->order++, kind, flight};
    Event *events = port->events;
    int i = port->event_count++;
    while (i > 0) {
        int parent = (i - 1) / 2;
        if (before(&events[parent], &event)) break;
        events[i] = events[parent];
        i = parent;
    }
    events[i] = event;
}

Event next_event(Airport *port) {
    Event *events = port->events;
    Event top = events[0];
    Event last = events[--port->event_count];
    int size = port->event_count;
    int i = 0;
    while (2 * i + 1 < size) {
        int child = 2 * i + 1;
        if (child + 1 < size && before(&events[child + 1], &events[child])) child++;
        if (before(&last, &events[child])) break;
        events[i] = events[child];
        i = child;
    }
    events[i] = last;
    return top;
}

int average_delay(const Airline *airline) {
    int landed = airline->landed > 0 ? airline->landed : 1;
    return (long long)airline->delay * 100 / landed;
}

void use_runway(Airport *port, Flight *flight, bool landing) {
    port->runways--;
    flight->landing = landing;
    schedule(port, port->time + (flight->heavy ? 3 : 2), RUNWAY_FREE, flight);
}

void runway_free(Airport *port, Flight *flight) {
    port->runways++;
    if (flight->landing) {
        schedule(port, port->time + (flight->heavy ? 65 : 40), READY, flight);
    } else {
        port->airlines[flight->airline].departed++;
    }
}

void divert(Airport *port) {
    int kept = 0;
    for (int i = 0; i < port->landing_count; i++) {
        Flight *flight = port->landing[i];
        if (flight->deadline < port->time) {
            port->airlines[flight->airline].diverted++;
        } else {
            port->landing[kept++] = flight;
        }
    }
    port->landing_count = kept;
}

void land_next(Airport *port) {
    int best = 0;
    for (int i = 1; i < port->landing_count; i++) {
        if (port->landing[i]->deadline < port->landing[best]->deadline) best = i;
    }
    Flight *flight = port->landing[best];
    port->landing_count--;
    memmove(&port->landing[best], &port->landing[best + 1], (port->landing_count - best) * sizeof(Flight *));
    port->gates--;
    Airline *airline = &port->airlines[flight->airline];
    airline->landed++;
    airline->delay += port->time - flight->arrival;
    use_runway(port, flight, true);
}

void leave_next(Airport *port) {
    Flight *flight = port->leaving[port->leaving_start++];
    port->gates++;
    port->airlines[flight->airline].delay += port->time - flight->ready;
    use_runway(port, flight, false);
}

void assign(Airport *port) {
    divert(port);
    if (port->landing_count > port->longest_queue) port->longest_queue = port->landing_count;
    if (port->time % 1000 < 50) return;
    while (port->runways > 0) {
        if (port->landing_count > 0 && port->gates > 0) {
            land_next(port);
        } else if (port->leaving_start < port->leaving_end) {
            leave_next(port);
        } else {
            break;
        }
    }
}

void run(Airport *port) {
    while (port->event_count > 0) {
        Event event = next_event(port);
        port->time = event.time;
        switch (event.kind) {
        case ARRIVE: port->landing[port->landing_count++] = event.flight; break;
        case RUNWAY_FREE: runway_free(port, event.flight); break;
        case READY:
            event.flight->ready = port->time;
            port->leaving[port->leaving_end++] = event.flight;
            break;
        case STORM_OVER: break;
        }
        assign(port);
    }
}

int compare(const void *a, const void *b) {
    int difference = average_delay(a) - average_delay(b);
    return difference ? difference : strcmp(((const Airline *)a)->name, ((const Airline *)b)->name);
}

int main(void) {
    static Airport port = {
        .runways = RUNWAYS,
        .gates = GATES,
        .airlines = {{"Aero"}, {"Borealis"}, {"Condor"}, {"Delta"}, {"Eagle"}, {"Falcon"}},
    };
    static Flight flights[FLIGHTS];
    int time = 0;
    for (int i = 0; i < FLIGHTS; i++) {
        time += random_below(6);
        int airline = random_below(6);
        int fuel = 20 + random_below(40);
        flights[i] = (Flight){airline, time, time + fuel, 0, random_below(5) == 0, true};
        schedule(&port, time, ARRIVE, &flights[i]);
    }
    for (int storm = 0; storm < time / 1000 + 2; storm++) {
        schedule(&port, storm * 1000 + 50, STORM_OVER, NULL);
    }
    run(&port);
    printf("%-10s%8s%10s%10s%8s\n", "airline", "landed", "diverted", "departed", "delay");
    qsort(port.airlines, AIRLINES, sizeof(Airline), compare);
    for (int i = 0; i < AIRLINES; i++) {
        Airline *a = &port.airlines[i];
        printf("%-10s%8d%10d%10d%8.2f\n", a->name, a->landed, a->diverted, a->departed, average_delay(a) / 100.0);
    }
    printf("longest queue %d\n", port.longest_queue);
    printf("end %d\n", port.time);
    free(port.events);
}
