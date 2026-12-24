# Plans tasks that depend on each other, one after another, on work days.
from dataclasses import dataclass, field
from datetime import date, timedelta


@dataclass
class Task:
    name: str
    days: int
    needs: list = field(default_factory=list)
    person: str = "Ana"


TASKS = [
    Task("design", 3),
    Task("texts", 2, person="Bo"),
    Task("database", 4, ["design"]),
    Task("pages", 5, ["design", "texts"], "Bo"),
    Task("payments", 3, ["database"]),
    Task("testing", 2, ["pages", "payments"], "Cy"),
    Task("launch", 1, ["testing"]),
]


def in_order(tasks):
    by_name = {task.name: task for task in tasks}
    done, order = set(), []

    def visit(task, path):
        if task.name in path:
            raise ValueError("a circle: " + " -> ".join(path + [task.name]))
        if task.name in done:
            return
        for need in task.needs:
            if need not in by_name:
                raise ValueError(f"{task.name} needs {need}, which does not exist")
            visit(by_name[need], path + [task.name])
        done.add(task.name)
        order.append(task)

    for task in tasks:
        visit(task, [])
    return order


def next_work_day(day):
    while day.weekday() >= 5:
        day += timedelta(days=1)
    return day


def plan(tasks, start):
    free, ends = {}, {}
    result = []
    for task in in_order(tasks):
        day = max([start, free.get(task.person, start)] + [ends[need] for need in task.needs])
        first = day = next_work_day(day)
        for _ in range(task.days - 1):
            day = next_work_day(day + timedelta(days=1))
        free[task.person] = ends[task.name] = day + timedelta(days=1)
        result.append((task, first, day))
    return result


start = date(2026, 12, 21)
rows = plan(TASKS, start)
for task, first, last in rows:
    width = (last - first).days + 1
    chart = "." * (first - start).days + "#" * width
    print(f"{task.name:<10}{task.person:<5}{first} to {last} {chart}")
finish = max(last for _, _, last in rows)
print(f"finished on {finish}, after {(finish - start).days + 1} days")
for person in sorted({task.person for task in TASKS}):
    print(f"{person}: {sum(task.days for task in TASKS if task.person == person)} days of work")
for bad in ([Task("a", 1, ["b"]), Task("b", 1, ["a"])], [Task("a", 1, ["x"])]):
    try:
        plan(bad, start)
    except ValueError as problem:
        print("cannot plan:", problem)
