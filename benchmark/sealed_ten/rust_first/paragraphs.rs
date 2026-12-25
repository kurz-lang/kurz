use std::ops::Range;

const LINE_WIDTH: usize = 50;
const PARAGRAPH_COUNT: usize = 400;
const WIDE_GAP: usize = 3;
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

struct Random {
    seed: usize,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

type Paragraph = Vec<&'static str>;
type Lines = Vec<Range<usize>>;

fn line_length(words: &[&str]) -> usize {
    words.iter().map(|word| word.len()).sum::<usize>() + words.len() - 1
}

fn line_penalty(length: usize) -> usize {
    (LINE_WIDTH - length).pow(2)
}

fn break_greedy(words: &[&str]) -> Lines {
    let mut lines = Vec::new();
    let mut start = 0;
    let mut length = words[0].len();
    for (i, word) in words.iter().enumerate().skip(1) {
        length += 1 + word.len();
        if length > LINE_WIDTH {
            lines.push(start..i);
            start = i;
            length = word.len();
        }
    }
    lines.push(start..words.len());
    lines
}

fn break_best(words: &[&str]) -> Lines {
    let count = words.len();
    let mut smallest_sums = vec![usize::MAX; count];
    let mut line_ends = vec![count; count];
    for start in (0..count).rev() {
        let mut length = words[start].len();
        for end in start + 1..=count {
            let sum = if end == count {
                0
            } else {
                line_penalty(length) + smallest_sums[end]
            };
            if sum <= smallest_sums[start] {
                smallest_sums[start] = sum;
                line_ends[start] = end;
            }
            if end < count {
                length += 1 + words[end].len();
                if length > LINE_WIDTH {
                    break;
                }
            }
        }
    }

    let mut lines = Vec::new();
    let mut start = 0;
    while start < count {
        lines.push(start..line_ends[start]);
        start = line_ends[start];
    }
    lines
}

fn gap_widths(words: &[&str]) -> Vec<usize> {
    let gaps = words.len() - 1;
    if gaps == 0 {
        return Vec::new();
    }
    let spaces = LINE_WIDTH - words.iter().map(|word| word.len()).sum::<usize>();
    (0..gaps)
        .map(|gap| spaces / gaps + usize::from(gap < spaces % gaps))
        .collect()
}

fn stretch(words: &[&str]) -> String {
    let mut line = words[0].to_string();
    for (word, width) in words[1..].iter().zip(gap_widths(words)) {
        line.push_str(&" ".repeat(width));
        line.push_str(word);
    }
    line
}

fn split_last(lines: &Lines) -> (&Range<usize>, &[Range<usize>]) {
    lines.split_last().expect("a paragraph has at least one line")
}

fn total_penalty(words: &[&str], lines: &Lines) -> usize {
    let (_, stretched) = split_last(lines);
    stretched
        .iter()
        .map(|line| line_penalty(line_length(&words[line.clone()])))
        .sum()
}

fn count_wide_lines(words: &[&str], lines: &Lines) -> usize {
    let (_, stretched) = split_last(lines);
    stretched
        .iter()
        .filter(|line| gap_widths(&words[(*line).clone()]).iter().any(|&width| width >= WIDE_GAP))
        .count()
}

#[derive(Default)]
struct Summary {
    lines: usize,
    penalty: usize,
    wide_lines: usize,
}

impl Summary {
    fn add(&mut self, words: &[&str], lines: &Lines) {
        self.lines += lines.len();
        self.penalty += total_penalty(words, lines);
        self.wide_lines += count_wide_lines(words, lines);
    }

    fn print(&self, name: &str) {
        println!("{name} {} {} {}", self.lines, self.penalty, self.wide_lines);
    }
}

fn print_excerpt(words: &[&str], lines: &Lines) {
    let (last, stretched) = split_last(lines);
    println!();
    for line in stretched.iter().take(8) {
        println!("{}", stretch(&words[line.clone()]));
    }
    println!("{}", words[last.clone()].join(" "));
}

fn make_paragraph(random: &mut Random) -> Paragraph {
    let count = 80 + random.next(120);
    (0..count).map(|_| WORDS[random.next(WORDS.len())]).collect()
}

fn main() {
    let mut random = Random::new();
    let paragraphs: Vec<Paragraph> = (0..PARAGRAPH_COUNT)
        .map(|_| make_paragraph(&mut random))
        .collect();

    let mut greedy_summary = Summary::default();
    let mut best_summary = Summary::default();
    let mut same_breaks = 0;
    let mut greatest_gain = 0;
    let mut greatest_gain_index = 0;
    for (i, words) in paragraphs.iter().enumerate() {
        let greedy = break_greedy(words);
        let best = break_best(words);
        greedy_summary.add(words, &greedy);
        best_summary.add(words, &best);
        if greedy == best {
            same_breaks += 1;
        }
        let gain = total_penalty(words, &greedy) - total_penalty(words, &best);
        if gain > greatest_gain {
            greatest_gain = gain;
            greatest_gain_index = i;
        }
    }

    greedy_summary.print("greedy");
    best_summary.print("best");
    println!("{same_breaks}");
    println!("{} {greatest_gain}", greatest_gain_index + 1);
    let words = &paragraphs[greatest_gain_index];
    print_excerpt(words, &break_greedy(words));
    print_excerpt(words, &break_best(words));
}
