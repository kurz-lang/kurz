use std::collections::{BTreeMap, HashSet};

const DAYS: [&str; 5] = ["Mon", "Tue", "Wed", "Thu", "Fri"];
const HOURS: usize = 5;
const CLASSES: [&str; 5] = ["1A", "1B", "2A", "2B", "3A"];
const PLAN: &str = "maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab";
const AWAY: [(&str, &str); 4] = [("Khan", "Fri"), ("Vega", "Mon"), ("Vega", "Tue"), ("Berg", "Wed")];

type Slot = (usize, usize);

struct Lesson {
    group: &'static str,
    subject: &'static str,
    teacher: &'static str,
    room: Option<&'static str>,
    slot: Option<Slot>,
}

impl Lesson {
    // What the lesson takes at that time
    fn keys(&self, (day, hour): Slot) -> Vec<(&'static str, &'static str, usize, usize)> {
        let mut keys = vec![(self.group, "", day, hour), (self.teacher, "", day, hour), (self.group, self.subject, day, 0)];
        keys.extend(self.room.map(|room| (room, "", day, hour)));
        keys
    }
}

struct Timetable {
    lessons: Vec<Lesson>,
    busy: HashSet<(&'static str, &'static str, usize, usize)>,
    tries: usize,
}

impl Timetable {
    fn is_free(&self, lesson: &Lesson, slot: Slot) -> bool {
        !AWAY.contains(&(lesson.teacher, DAYS[slot.0])) && !lesson.keys(slot).iter().any(|key| self.busy.contains(key))
    }

    fn options(&self, lesson: &Lesson) -> Vec<Slot> {
        let slots = (0..HOURS).flat_map(|hour| (0..DAYS.len()).map(move |day| (day, hour)));
        slots.filter(|&slot| self.is_free(lesson, slot)).collect()
    }

    // Places the lesson with the fewest options first, and goes back if one has none
    fn solve(&mut self) -> bool {
        let open = self.lessons.iter().enumerate().filter(|(_, lesson)| lesson.slot.is_none());
        let Some((best, options)) = open.map(|(i, lesson)| (i, self.options(lesson))).min_by_key(|(_, options)| options.len()) else {
            return true;
        };
        for slot in options {
            self.tries += 1;
            let keys = self.lessons[best].keys(slot);
            self.busy.extend(&keys);
            self.lessons[best].slot = Some(slot);
            if self.solve() {
                return true;
            }
            for key in &keys {
                self.busy.remove(key);
            }
            self.lessons[best].slot = None;
        }
        false
    }

    fn show(&self, group: &str) {
        show_row(group, &DAYS);
        for hour in 0..HOURS {
            let mut cells = ["-"; DAYS.len()];
            for lesson in self.lessons.iter().filter(|lesson| lesson.group == group) {
                match lesson.slot {
                    Some((day, h)) if h == hour => cells[day] = lesson.subject,
                    _ => {}
                }
            }
            show_row(&(hour + 1).to_string(), &cells);
        }
    }
}

fn show_row(first: &str, cells: &[&str]) {
    let cells: String = cells.iter().map(|cell| format!("{cell:<10}")).collect();
    println!("{}", format!("{first:<4}{cells}").trim_end());
}

fn main() {
    let mut lessons = Vec::new();
    for group in CLASSES {
        for line in PLAN.lines() {
            let parts: Vec<&str> = line.split(' ').collect();
            for _ in 0..parts[2].parse().unwrap() {
                lessons.push(Lesson { group, subject: parts[0], teacher: parts[1], room: parts.get(3).copied(), slot: None });
            }
        }
    }
    let mut table = Timetable { lessons, busy: HashSet::new(), tries: 0 };
    let solved = if table.solve() { "solved" } else { "no solution" };
    println!("{} lessons, {solved} after {} tries", table.lessons.len(), table.tries);
    for group in CLASSES {
        table.show(group);
    }
    let mut teachers: BTreeMap<&str, Vec<usize>> = BTreeMap::new();
    for lesson in &table.lessons {
        teachers.entry(lesson.teacher).or_default().extend(lesson.slot.map(|(day, _)| day));
    }
    for (teacher, mut days) in teachers {
        let count = days.len();
        days.sort();
        days.dedup();
        let days: Vec<&str> = days.iter().map(|&day| DAYS[day]).collect();
        println!("{teacher}: {count} hours on {}", days.join(" "));
    }
}
