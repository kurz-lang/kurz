use std::collections::{BTreeMap, HashSet};

const BELLS: usize = 6;
const MAX_LEADS: usize = 10;
const START: Row = [1, 2, 3, 4, 5, 6];
const CALLS: [(char, &str); 3] = [('P', "12"), ('B', "14"), ('S', "1234")];
const FIRST_METHOD: &str = "x.16.x.16.x.16.x.16.x.16.x";
const SECOND_METHOD: &str = "x.16.x.36.x.36.x.36.x.16.x";

type Row = [u8; BELLS];

#[derive(Clone)]
struct Change {
    swaps: Vec<usize>,
}

impl Change {
    fn parse(text: &str) -> Self {
        let stays: Vec<usize> = text
            .chars()
            .filter_map(|place| place.to_digit(10))
            .map(|place| place as usize - 1)
            .collect();
        let mut swaps = Vec::new();
        let mut place = 0;
        while place < BELLS {
            if stays.contains(&place) {
                place += 1;
            } else {
                swaps.push(place);
                place += 2;
            }
        }
        Change { swaps }
    }

    fn apply(&self, mut row: Row) -> Row {
        for &place in &self.swaps {
            row.swap(place, place + 1);
        }
        row
    }
}

struct Lead {
    call: char,
    changes: Vec<Change>,
}

struct LengthSummary {
    count: usize,
    first: String,
}

struct MusicalTouch {
    calls: String,
    music: usize,
    rows: usize,
}

struct Search {
    leads: Vec<Lead>,
    rung: HashSet<Row>,
    calls: String,
    lengths: BTreeMap<usize, LengthSummary>,
    most_music: Option<MusicalTouch>,
}

impl Search {
    fn new(leads: Vec<Lead>) -> Self {
        Search {
            leads,
            rung: HashSet::from([START]),
            calls: String::new(),
            lengths: BTreeMap::new(),
            most_music: None,
        }
    }

    fn explore(&mut self, row: Row, music: usize) {
        if self.calls.len() == MAX_LEADS {
            return;
        }
        for index in 0..self.leads.len() {
            self.calls.push(self.leads[index].call);
            self.ring_lead(index, row, music);
            self.calls.pop();
        }
    }

    fn ring_lead(&mut self, index: usize, start: Row, music: usize) {
        let rows = lead_rows(start, &self.leads[index].changes);
        let music = music + rows.iter().filter(|row| is_music(row)).count();
        let end = rows[rows.len() - 1];

        let mut added = 0;
        while added < rows.len() && self.rung.insert(rows[added]) {
            added += 1;
        }
        if added == rows.len() {
            self.explore(end, music);
        } else if added == rows.len() - 1 && end == START {
            self.record_touch(music, self.calls.len() * rows.len());
        }
        for row in &rows[..added] {
            self.rung.remove(row);
        }
    }

    fn record_touch(&mut self, music: usize, rows: usize) {
        self.lengths
            .entry(self.calls.len())
            .or_insert_with(|| LengthSummary {
                count: 0,
                first: self.calls.clone(),
            })
            .count += 1;
        if self.most_music.as_ref().is_none_or(|best| music > best.music) {
            self.most_music = Some(MusicalTouch {
                calls: self.calls.clone(),
                music,
                rows,
            });
        }
    }
}

fn is_music(row: &Row) -> bool {
    row.ends_with(&[5, 6])
}

fn lead_rows(start: Row, changes: &[Change]) -> Vec<Row> {
    changes
        .iter()
        .scan(start, |row, change| {
            *row = change.apply(*row);
            Some(*row)
        })
        .collect()
}

fn method_leads(method: &str) -> Vec<Lead> {
    let fixed: Vec<Change> = method.split('.').map(Change::parse).collect();
    CALLS
        .iter()
        .map(|&(call, last_change)| {
            let mut changes = fixed.clone();
            changes.push(Change::parse(last_change));
            Lead { call, changes }
        })
        .collect()
}

fn row_text(row: &Row) -> String {
    row.iter().map(u8::to_string).collect()
}

fn main() {
    for (name, method) in [("first", FIRST_METHOD), ("second", SECOND_METHOD)] {
        println!("{name} method");
        let mut search = Search::new(method_leads(method));
        search.explore(START, 0);
        for (leads, summary) in &search.lengths {
            println!(
                "{leads} leads: {} touches, first {}",
                summary.count, summary.first
            );
        }
        if let Some(best) = &search.most_music {
            println!(
                "most music: {} with {} of {} rows",
                best.calls, best.music, best.rows
            );
        }
    }

    let leads = method_leads(SECOND_METHOD);
    let bob = leads
        .iter()
        .find(|lead| lead.call == 'B')
        .expect("B is one of the calls");
    let mut rows = vec![START];
    rows.extend(lead_rows(START, &bob.changes));
    let texts: Vec<String> = rows.iter().map(row_text).collect();
    println!("{}", texts.join(" "));
}
