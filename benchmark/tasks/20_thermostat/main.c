#include <stdbool.h>
#include <stdio.h>

#define WINDOW 3

int main(void) {
    const double readings[] = {18, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17};
    double recent[WINDOW] = {0}, total = 0;
    bool heating = false;
    for (int i = 0; i < (int)(sizeof readings / sizeof *readings); i++) {
        total += readings[i] - recent[i % WINDOW];
        recent[i % WINDOW] = readings[i];
        double average = total / (i < WINDOW ? i + 1 : WINDOW);
        if (average < 19) heating = true;
        if (average > 21) heating = false;
        printf("%.2f %s\n", average, heating ? "on" : "off");
    }
}
