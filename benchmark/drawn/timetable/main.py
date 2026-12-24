from dataclasses import dataclass

DAYS = ["Mon", "Tue", "Wed", "Thu", "Fri"]
HOURS = 5
CLASSES = ["1A", "1B", "2A", "2B", "3A"]
PLAN = """maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab"""
AWAY = {"Khan": ["Fri"], "Vega": ["Mon", "Tue"], "Berg": ["Wed"]}


@dataclass
class Lesson:
    group: str
    subject: str
    teacher: str
    room: str


class Timetable:
    def __init__(self, lessons):
        self.lessons = lessons
        self.slots = [None] * len(lessons)
        self.busy = set()  # (who or what, day, hour), and (group, subject, day)
        self.tries = 0

    def keys(self, lesson, day, hour):
        keys = [(lesson.group, day, hour), (lesson.teacher, day, hour), (lesson.group, lesson.subject, day)]
        if lesson.room:
            keys.append((lesson.room, day, hour))
        return keys

    def is_free(self, lesson, day, hour):
        if DAYS[day] in AWAY.get(lesson.teacher, []):
            return False
        return not any(key in self.busy for key in self.keys(lesson, day, hour))

    def options(self, lesson):
        return [(day, hour) for hour in range(HOURS) for day in range(len(DAYS)) if self.is_free(lesson, day, hour)]

    # Places the lesson with the fewest options first, and goes back if one has none
    def solve(self):
        best, best_options = -1, []
        for i, lesson in enumerate(self.lessons):
            if self.slots[i] is None:
                options = self.options(lesson)
                if best < 0 or len(options) < len(best_options):
                    best, best_options = i, options
        if best < 0:
            return True
        lesson = self.lessons[best]
        for day, hour in best_options:
            self.tries += 1
            keys = self.keys(lesson, day, hour)
            self.busy.update(keys)
            self.slots[best] = (day, hour)
            if self.solve():
                return True
            self.busy.difference_update(keys)
            self.slots[best] = None
        return False

    def show(self, group):
        print(f"{group:<4}" + "".join(f"{day:<10}" for day in DAYS).rstrip())
        for hour in range(HOURS):
            cells = []
            for day in range(len(DAYS)):
                found = [x.subject for x, slot in zip(self.lessons, self.slots) if x.group == group and slot == (day, hour)]
                cells.append(found[0] if found else "-")
            print(f"{hour + 1:<4}" + "".join(f"{cell:<10}" for cell in cells).rstrip())


lessons = []
for group in CLASSES:
    for line in PLAN.split("\n"):
        subject, teacher, count, *room = line.split()
        for _ in range(int(count)):
            lessons.append(Lesson(group, subject, teacher, room[0] if room else ""))
table = Timetable(lessons)
print(f"{len(lessons)} lessons, {'solved' if table.solve() else 'no solution'} after {table.tries} tries")
for group in CLASSES:
    table.show(group)
for teacher in sorted({lesson.teacher for lesson in lessons}):
    hours = sorted(slot for lesson, slot in zip(lessons, table.slots) if lesson.teacher == teacher)
    print(f"{teacher}: {len(hours)} hours on {' '.join(DAYS[day] for day in sorted({day for day, _ in hours}))}")
