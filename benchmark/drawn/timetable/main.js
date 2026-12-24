const DAYS = ["Mon", "Tue", "Wed", "Thu", "Fri"];
const HOURS = 5;
const CLASSES = ["1A", "1B", "2A", "2B", "3A"];
const PLAN = `maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab`;
const AWAY = { Khan: ["Fri"], Vega: ["Mon", "Tue"], Berg: ["Wed"] };

class Timetable {
  busy = new Set();
  tries = 0;

  constructor(lessons) {
    this.lessons = lessons;
  }

  // What the lesson takes at that time
  keys({ group, subject, teacher, room }, day, hour) {
    const keys = [`${group} ${day} ${hour}`, `${teacher} ${day} ${hour}`, `${group} ${subject} ${day}`];
    if (room) keys.push(`${room} ${day} ${hour}`);
    return keys;
  }

  isFree(lesson, day, hour) {
    if (AWAY[lesson.teacher]?.includes(DAYS[day])) return false;
    return !this.keys(lesson, day, hour).some((key) => this.busy.has(key));
  }

  options(lesson) {
    const options = [];
    for (let hour = 0; hour < HOURS; hour++) {
      for (let day = 0; day < DAYS.length; day++) {
        if (this.isFree(lesson, day, hour)) options.push({ day, hour });
      }
    }
    return options;
  }

  // Places the lesson with the fewest options first, and goes back if one has none
  solve() {
    let best = null, bestOptions = [];
    for (const lesson of this.lessons) {
      if (!lesson.slot) {
        const options = this.options(lesson);
        if (!best || options.length < bestOptions.length) [best, bestOptions] = [lesson, options];
      }
    }
    if (!best) return true;
    for (const slot of bestOptions) {
      this.tries++;
      const keys = this.keys(best, slot.day, slot.hour);
      for (const key of keys) this.busy.add(key);
      best.slot = slot;
      if (this.solve()) return true;
      for (const key of keys) this.busy.delete(key);
      best.slot = null;
    }
    return false;
  }

  show(group) {
    console.log((group.padEnd(4) + DAYS.map((day) => day.padEnd(10)).join("")).trimEnd());
    for (let hour = 0; hour < HOURS; hour++) {
      const cells = DAYS.map((_, day) => {
        const found = this.lessons.find((x) => x.group === group && x.slot?.day === day && x.slot.hour === hour);
        return (found?.subject ?? "-").padEnd(10);
      });
      console.log((String(hour + 1).padEnd(4) + cells.join("")).trimEnd());
    }
  }
}

const lessons = [];
for (const group of CLASSES) {
  for (const line of PLAN.split("\n")) {
    const [subject, teacher, count, room] = line.split(" ");
    for (let i = 0; i < Number(count); i++) lessons.push({ group, subject, teacher, room, slot: null });
  }
}
const table = new Timetable(lessons);
const solved = table.solve();
console.log(`${lessons.length} lessons, ${solved ? "solved" : "no solution"} after ${table.tries} tries`);
for (const group of CLASSES) table.show(group);
const teachers = Object.groupBy(lessons, (lesson) => lesson.teacher);
for (const teacher of Object.keys(teachers).sort()) {
  const days = [...new Set(teachers[teacher].map((lesson) => lesson.slot.day))].sort();
  console.log(`${teacher}: ${teachers[teacher].length} hours on ${days.map((day) => DAYS[day]).join(" ")}`);
}
