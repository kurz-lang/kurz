#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PENSION 5
#define HOURS 160
#define PEOPLE 60000
#define ROW "%-12s%7s%18s%16s%14s\n"

typedef long long Money;

typedef struct {
    char name[16];
    const char *department;
    int rate, hours, children;
} Employee;

typedef struct {
    Employee employee;
    Money base, overtime, gross, pension, tax, benefit, net;
} Payslip;

static const struct {
    Money limit;
    int percent;
} BRACKETS[] = {{100000, 0}, {300000, 10}, {700000, 20}, {1500000, 32}, {1LL << 60, 45}};

static int min(int a, int b) { return a < b ? a : b; }
static int max(int a, int b) { return a > b ? a : b; }

static Money tax_on(Money amount) {
    Money tax = 0, below = 0;
    int i = 0;
    for (; amount > BRACKETS[i].limit; i++) {
        tax += (BRACKETS[i].limit - below) * BRACKETS[i].percent / 100;
        below = BRACKETS[i].limit;
    }
    return tax + (amount - below) * BRACKETS[i].percent / 100;
}

static Payslip make_payslip(Employee person) {
    Payslip slip = {.employee = person};
    slip.base = (Money)min(person.hours, HOURS) * person.rate;
    slip.overtime = (Money)max(0, person.hours - HOURS) * person.rate * 3 / 2;
    slip.gross = slip.base + slip.overtime;
    slip.pension = slip.gross * PENSION / 100;
    slip.tax = tax_on(slip.gross - slip.pension);
    slip.benefit = min(person.children, 3) * 5000;
    slip.net = slip.gross - slip.pension - slip.tax + slip.benefit;
    return slip;
}

static char *money(char *out, Money cents) {
    char digits[24], *to = out;
    int length = sprintf(digits, "%lld", cents / 100);
    for (int i = 0; i < length; i++) {
        if (i && (length - i) % 3 == 0) *to++ = ',';
        *to++ = digits[i];
    }
    sprintf(to, ".%02lld", cents % 100);
    return out;
}

static void show_line(const char *label, Money amount) {
    char out[32];
    if (amount) printf("  %-12s%s%12s\n", label, amount < 0 ? "-" : " ", money(out, llabs(amount)));
}

static void show(const Payslip *slip) {
    const Employee *person = &slip->employee;
    char out[32];
    printf("%s (%s), %d hours at %s\n", person->name, person->department, person->hours, money(out, person->rate));
    show_line("base pay", slip->base);
    show_line("overtime", slip->overtime);
    show_line("pension", -slip->pension);
    show_line("tax", -slip->tax);
    show_line("children", slip->benefit);
    printf("  %-12s %12s\n", "to pay", money(out, slip->net));
}

static long state = 11;

static int below(int limit) {
    state = (long long)state * 48271 % 2147483647;
    return state % limit;
}

static int better(const void *a, const void *b) {
    const Payslip *x = a, *y = b;
    if (x->net != y->net) return x->net < y->net ? 1 : -1;
    return strcmp(x->employee.name, y->employee.name);
}

int main(void) {
    static const char *FIRST[] = {"Ana", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal"};
    static const char *DEPARTMENTS[] = {"sales", "design", "support", "code", "cooking"};
    static const char *SORTED[] = {"code", "cooking", "design", "sales", "support"};
    Payslip *slips = malloc(PEOPLE * sizeof(Payslip));
    for (int i = 0; i < PEOPLE; i++) {
        Employee person;
        snprintf(person.name, sizeof person.name, "%s %d", FIRST[below(8)], i + 1);
        person.department = DEPARTMENTS[below(5)];
        person.rate = 1200 + below(9000);
        person.hours = 100 + below(100);
        person.children = below(5);
        slips[i] = make_payslip(person);
    }
    for (int i = 0; i < 3; i++) show(&slips[i]);
    printf(ROW, "department", "people", "gross", "tax", "average net");
    for (int d = 0; d < 5; d++) {
        Money gross = 0, tax = 0, net = 0;
        int count = 0;
        for (int i = 0; i < PEOPLE; i++) {
            if (strcmp(slips[i].employee.department, SORTED[d]) != 0) continue;
            count++;
            gross += slips[i].gross;
            tax += slips[i].tax;
            net += slips[i].net;
        }
        char people[12], a[32], b[32], c[32];
        sprintf(people, "%d", count);
        printf(ROW, SORTED[d], people, money(a, gross), money(b, tax), money(c, net / count));
    }
    qsort(slips, PEOPLE, sizeof(Payslip), better);
    printf("best paid: ");
    for (int i = 0; i < 3; i++) {
        char out[32];
        printf("%s%s %s", i ? ", " : "", slips[i].employee.name, money(out, slips[i].net));
    }
    printf("\n");
}
