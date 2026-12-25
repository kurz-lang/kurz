use std::collections::{BTreeMap, HashSet};

const BELLS: usize = 6;
const MAX_LEADS: usize = 10;
const ROUNDS: Row = *b"123456";
const CALLS: [(char, &str); 3] = [('P', "12"), ('B', "14"), ('S', "1234")];
const FIRST_METHOD: &str = "x.16.x.16.x.16.x.16.x.16.x";
const SECOND_METHOD: &str = "x.16.x.36.x.36.x.36.x.16.x";

type Row = [u8; BELLS];
type Change = Row;

struct Touch {
    calls: String,
    music: usize,
    rows: usize,
}

struct Lead {
    call: char,
    changes: Vec<Change>,
}

struct Search {
    leads: Vec<Lead>,
    seen: HashSet<Row>,
    rung: Vec<Row>,
    calls: String,
    touches: Vec<Touch>,
}

impl Search {
    fn new(method: &str) -> Self {
        Search {
            leads: CALLS
                .iter()
                .map(|&(call, places)| Lead {
                    call,
                    changes: lead_changes(method, places),
                })
                .collect(),
            seen: HashSet::new(),
            rung: Vec::new(),
            calls: String::new(),
            touches: Vec::new(),
        }
    }

    fn extend(&mut self, start: Row) {
        if self.calls.len() == MAX_LEADS {
            return;
        }
        for index in 0..self.leads.len() {
            let rung_before = self.rung.len();
            self.calls.push(self.leads[index].call);
            if let Some(end) = self.ring_lead(index, start) {
                if end == ROUNDS {
                    self.record_touch();
                } else {
                    self.extend(end);
                }
            }
            self.calls.pop();
            for row in self.rung.drain(rung_before..) {
                self.seen.remove(&row);
            }
        }
    }

    fn ring_lead(&mut self, index: usize, start: Row) -> Option<Row> {
        let changes = &self.leads[index].changes;
        let mut row = start;
        for (position, change) in changes.iter().enumerate() {
            row = apply(row, change);
            let comes_too_early = row == ROUNDS && position + 1 < changes.len();
            if comes_too_early || !self.seen.insert(row) {
                return None;
            }
            self.rung.push(row);
        }
        Some(row)
    }

    fn record_touch(&mut self) {
        self.touches.push(Touch {
            calls: self.calls.clone(),
            music: self.rung.iter().filter(|row| row.ends_with(b"56")).count(),
            rows: self.rung.len(),
        });
    }
}

fn parse_change(places: &str) -> Change {
    let mut sources = std::array::from_fn(|place| place as u8);
    let stays = |place: usize| places.as_bytes().contains(&(b'1' + place as u8));
    let mut place = 0;
    while place < BELLS {
        if stays(place) {
            place += 1;
        } else {
            sources.swap(place, place + 1);
            place += 2;
        }
    }
    sources
}

fn lead_changes(method: &str, call_places: &str) -> Vec<Change> {
    method
        .split('.')
        .chain([call_places])
        .map(parse_change)
        .collect()
}

fn apply(row: Row, change: &Change) -> Row {
    change.map(|source| row[usize::from(source)])
}

fn report(name: &str, method: &str) {
    let mut search = Search::new(method);
    search.extend(ROUNDS);

    println!("{name} method");
    let mut by_length: BTreeMap<usize, Vec<&Touch>> = BTreeMap::new();
    for touch in &search.touches {
        by_length.entry(touch.calls.len()).or_default().push(touch);
    }
    for (leads, touches) in &by_length {
        println!(
            "{leads} leads: {} touches, first {}",
            touches.len(),
            touches[0].calls
        );
    }
    let most_music = search
        .touches
        .iter()
        .rev()
        .max_by_key(|touch| touch.music);
    if let Some(touch) = most_music {
        println!(
            "most music: {} with {} of {} rows",
            touch.calls, touch.music, touch.rows
        );
    }
}

fn main() {
    report("first", FIRST_METHOD);
    report("second", SECOND_METHOD);

    let mut row = ROUNDS;
    let mut rows = vec![row];
    for change in lead_changes(SECOND_METHOD, "14") {
        row = apply(row, &change);
        rows.push(row);
    }
    let texts: Vec<_> = rows.iter().map(|row| String::from_utf8_lossy(row)).collect();
    println!("{}", texts.join(" "));
}
