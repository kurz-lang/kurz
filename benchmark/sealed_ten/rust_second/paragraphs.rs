use std::ops::Range;

const LINE_WIDTH: usize = 50;
const PARAGRAPH_COUNT: usize = 400;
const SHOWN_LINES: usize = 8;
const WORDS: [&str; 14] = [
    "a",
    "of",
    "the",
    "and",
    "rain",
    "cloud",
    "window",
    "yellow",
    "evening",
    "mountain",
    "butterfly",
    "understand",
    "comfortable",
    "neighbourhood",
];

type Paragraph = Vec<&'static str>;
type Line = Range<usize>;

struct Random {
    seed: u64,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        (self.seed * limit as u64 / 139968) as usize
    }
}

fn make_paragraph(random: &mut Random) -> Paragraph {
    let length = 80 + random.next(120);
    (0..length).map(|_| WORDS[random.next(WORDS.len())]).collect()
}

fn line_ends(words: &[&str], start: usize) -> impl Iterator<Item = (usize, usize)> {
    words[start..]
        .iter()
        .enumerate()
        .scan(0, move |length, (i, word)| {
            *length += word.len() + usize::from(i > 0);
            Some((start + i + 1, *length))
        })
        .take_while(|&(_, length)| length <= LINE_WIDTH)
}

fn line_penalty(length: usize) -> usize {
    (LINE_WIDTH - length).pow(2)
}

fn break_greedy(words: &[&str]) -> Vec<Line> {
    let mut lines = Vec::new();
    let mut start = 0;
    while start < words.len() {
        let (end, _) = line_ends(words, start).last().expect("every word fits in a line");
        lines.push(start..end);
        start = end;
    }
    lines
}

fn break_best(words: &[&str]) -> Vec<Line> {
    let mut smallest_sums = vec![0; words.len() + 1];
    let mut best_ends = vec![words.len(); words.len()];
    for start in (0..words.len()).rev() {
        let mut smallest = usize::MAX;
        for (end, length) in line_ends(words, start) {
            let penalty = if end == words.len() { 0 } else { line_penalty(length) };
            let sum = penalty + smallest_sums[end];
            if sum <= smallest {
                smallest = sum;
                best_ends[start] = end;
            }
        }
        smallest_sums[start] = smallest;
    }

    let mut lines = Vec::new();
    let mut start = 0;
    while start < words.len() {
        lines.push(start..best_ends[start]);
        start = best_ends[start];
    }
    lines
}

fn without_last(lines: &[Line]) -> &[Line] {
    &lines[..lines.len() - 1]
}

fn total_penalty(words: &[&str], lines: &[Line]) -> usize {
    without_last(lines)
        .iter()
        .map(|line| line_penalty(words[line.clone()].join(" ").len()))
        .sum()
}

fn stretch(words: &[&str]) -> String {
    let gaps = words.len() - 1;
    if gaps == 0 {
        return words[0].to_string();
    }
    let letters: usize = words.iter().map(|word| word.len()).sum();
    let spaces = LINE_WIDTH - letters;
    let mut line = String::with_capacity(LINE_WIDTH);
    for (i, word) in words.iter().enumerate() {
        line.push_str(word);
        if i < gaps {
            let width = spaces / gaps + usize::from(i < spaces % gaps);
            line.push_str(&" ".repeat(width));
        }
    }
    line
}

fn count_wide_lines(words: &[&str], lines: &[Line]) -> usize {
    without_last(lines)
        .iter()
        .filter(|line| stretch(&words[(*line).clone()]).contains("   "))
        .count()
}

#[derive(Default)]
struct Totals {
    lines: usize,
    penalty: usize,
    wide_lines: usize,
}

impl Totals {
    fn add(&mut self, words: &[&str], lines: &[Line], penalty: usize) {
        self.lines += lines.len();
        self.penalty += penalty;
        self.wide_lines += count_wide_lines(words, lines);
    }

    fn print(&self, name: &str) {
        println!("{name} {} {} {}", self.lines, self.penalty, self.wide_lines);
    }
}

fn print_shortened(words: &[&str], lines: &[Line]) {
    println!();
    for line in without_last(lines).iter().take(SHOWN_LINES) {
        println!("{}", stretch(&words[line.clone()]));
    }
    println!("{}", words[lines[lines.len() - 1].clone()].join(" "));
}

fn main() {
    let mut random = Random::new();
    let paragraphs: Vec<Paragraph> =
        (0..PARAGRAPH_COUNT).map(|_| make_paragraph(&mut random)).collect();

    let mut greedy_totals = Totals::default();
    let mut best_totals = Totals::default();
    let mut same_breaks = 0;
    let mut greatest_gain = 0;
    let mut greatest_gain_index = 0;
    for (i, words) in paragraphs.iter().enumerate() {
        let greedy = break_greedy(words);
        let best = break_best(words);
        let greedy_penalty = total_penalty(words, &greedy);
        let best_penalty = total_penalty(words, &best);
        greedy_totals.add(words, &greedy, greedy_penalty);
        best_totals.add(words, &best, best_penalty);
        if greedy == best {
            same_breaks += 1;
        }
        let gain = greedy_penalty - best_penalty;
        if gain > greatest_gain {
            greatest_gain = gain;
            greatest_gain_index = i;
        }
    }

    greedy_totals.print("greedy");
    best_totals.print("best");
    println!("{same_breaks}");
    println!("{} {greatest_gain}", greatest_gain_index + 1);
    let words = &paragraphs[greatest_gain_index];
    print_shortened(words, &break_greedy(words));
    print_shortened(words, &break_best(words));
}
