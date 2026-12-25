use std::collections::BTreeMap;

const BELLS: usize = 6;
const MOST_LEADS: usize = 10;
const ROUNDS: Row = *b"123456";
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
        let moving: Vec<usize> = (0..BELLS)
            .filter(|place| !text.contains(&(place + 1).to_string()))
            .collect();
        Change {
            swaps: moving.chunks_exact(2).map(|pair| pair[0]).collect(),
        }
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

fn leads_of(method: &str) -> Vec<Lead> {
    let fixed: Vec<Change> = method.split('.').map(Change::parse).collect();
    CALLS
        .iter()
        .map(|&(call, last)| {
            let mut changes = fixed.clone();
            changes.push(Change::parse(last));
            Lead { call, changes }
        })
        .collect()
}

struct Touch {
    calls: String,
    music: usize,
    rows: usize,
}

struct Search {
    leads: Vec<Lead>,
    calls: String,
    rows: Vec<Row>,
    touches: Vec<Touch>,
}

enum LeadEnd {
    Repeated,
    Home,
    Open,
}

impl Search {
    fn new(leads: Vec<Lead>) -> Self {
        Search {
            leads,
            calls: String::new(),
            rows: vec![ROUNDS],
            touches: Vec::new(),
        }
    }

    fn ring(&mut self, lead: usize) -> LeadEnd {
        let changes = &self.leads[lead].changes;
        let mut row = self.rows[self.rows.len() - 1];
        for (index, change) in changes.iter().enumerate() {
            row = change.apply(row);
            if row == ROUNDS && index + 1 == changes.len() {
                self.rows.push(row);
                return LeadEnd::Home;
            }
            if self.rows.contains(&row) {
                return LeadEnd::Repeated;
            }
            self.rows.push(row);
        }
        LeadEnd::Open
    }

    fn explore(&mut self) {
        if self.calls.len() == MOST_LEADS {
            return;
        }
        let rows_before = self.rows.len();
        for lead in 0..self.leads.len() {
            self.calls.push(self.leads[lead].call);
            match self.ring(lead) {
                LeadEnd::Repeated => {}
                LeadEnd::Home => self.record_touch(),
                LeadEnd::Open => self.explore(),
            }
            self.calls.pop();
            self.rows.truncate(rows_before);
        }
    }

    fn record_touch(&mut self) {
        let rows = &self.rows[1..];
        self.touches.push(Touch {
            calls: self.calls.clone(),
            music: rows.iter().filter(|row| row.ends_with(b"56")).count(),
            rows: rows.len(),
        });
    }
}

fn report(name: &str, method: &str) {
    let mut search = Search::new(leads_of(method));
    search.explore();

    println!("{name} method");
    let mut by_length: BTreeMap<usize, Vec<&Touch>> = BTreeMap::new();
    for touch in &search.touches {
        by_length.entry(touch.calls.len()).or_default().push(touch);
    }
    for (length, touches) in by_length {
        println!(
            "{length} leads: {} touches, first {}",
            touches.len(),
            touches[0].calls
        );
    }
    let best = search
        .touches
        .iter()
        .reduce(|best, touch| if touch.music > best.music { touch } else { best });
    if let Some(best) = best {
        println!(
            "most music: {} with {} of {} rows",
            best.calls, best.music, best.rows
        );
    }
}

fn main() {
    report("first", FIRST_METHOD);
    report("second", SECOND_METHOD);

    let leads = leads_of(SECOND_METHOD);
    let bob = leads
        .iter()
        .find(|lead| lead.call == 'B')
        .expect("B is one of the calls");
    let mut row = ROUNDS;
    let mut texts = vec![String::from_utf8_lossy(&row).into_owned()];
    for change in &bob.changes {
        row = change.apply(row);
        texts.push(String::from_utf8_lossy(&row).into_owned());
    }
    println!("{}", texts.join(" "));
}
