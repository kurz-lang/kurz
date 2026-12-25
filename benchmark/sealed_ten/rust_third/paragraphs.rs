use std::ops::Range;

const LINE_WIDTH: usize = 50;
const PARAGRAPH_COUNT: usize = 400;
const WIDE_GAP: usize = 3;
const PRINTED_LINES: usize = 8;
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

type Words = [&'static str];
type Line = Range<usize>;

fn line_length(words: &Words) -> usize {
    words.iter().map(|word| word.len()).sum::<usize>() + words.len() - 1
}

fn line_penalty(words: &Words) -> usize {
    (LINE_WIDTH - line_length(words)).pow(2)
}

fn possible_ends(words: &Words, start: usize) -> impl Iterator<Item = usize> {
    (start + 1..=words.len()).take_while(move |&end| line_length(&words[start..end]) <= LINE_WIDTH)
}

fn break_greedily(words: &Words) -> Vec<Line> {
    let mut lines = Vec::new();
    let mut start = 0;
    while start < words.len() {
        let end = possible_ends(words, start)
            .last()
            .expect("every word fits in a line");
        lines.push(start..end);
        start = end;
    }
    lines
}

fn break_best(words: &Words) -> Vec<Line> {
    let mut smallest_sums = vec![0; words.len() + 1];
    let mut best_ends = vec![words.len(); words.len()];
    for start in (0..words.len()).rev() {
        let mut smallest = usize::MAX;
        for end in possible_ends(words, start) {
            let sum = if end == words.len() {
                0
            } else {
                line_penalty(&words[start..end]) + smallest_sums[end]
            };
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

fn stretched_gaps(words: &Words) -> Vec<usize> {
    let gaps = words.len() - 1;
    if gaps == 0 {
        return Vec::new();
    }
    let spaces = LINE_WIDTH - line_length(words) + gaps;
    (0..gaps)
        .map(|gap| spaces / gaps + usize::from(gap < spaces % gaps))
        .collect()
}

fn stretch(words: &Words) -> String {
    let mut line = words[0].to_string();
    for (gap, word) in stretched_gaps(words).into_iter().zip(&words[1..]) {
        line.push_str(&" ".repeat(gap));
        line.push_str(word);
    }
    line
}

struct Layout<'a> {
    words: &'a Words,
    lines: Vec<Line>,
}

impl<'a> Layout<'a> {
    fn new(words: &'a Words, break_lines: fn(&Words) -> Vec<Line>) -> Self {
        Self {
            words,
            lines: break_lines(words),
        }
    }

    fn full_lines(&self) -> impl Iterator<Item = &'a Words> {
        self.lines[..self.lines.len() - 1]
            .iter()
            .map(|line| &self.words[line.clone()])
    }

    fn last_line(&self) -> &'a Words {
        &self.words[self.lines[self.lines.len() - 1].clone()]
    }

    fn penalty(&self) -> usize {
        self.full_lines().map(line_penalty).sum()
    }

    fn wide_line_count(&self) -> usize {
        self.full_lines()
            .filter(|line| stretched_gaps(line).iter().any(|&gap| gap >= WIDE_GAP))
            .count()
    }

    fn print(&self) {
        for line in self.full_lines().take(PRINTED_LINES) {
            println!("{}", stretch(line));
        }
        println!("{}", self.last_line().join(" "));
    }
}

fn print_summary(name: &str, layouts: &[Layout]) {
    let lines: usize = layouts.iter().map(|layout| layout.lines.len()).sum();
    let penalties: usize = layouts.iter().map(Layout::penalty).sum();
    let wide_lines: usize = layouts.iter().map(Layout::wide_line_count).sum();
    println!("{name} {lines} {penalties} {wide_lines}");
}

fn make_paragraph(random: &mut Random) -> Vec<&'static str> {
    let length = 80 + random.next(120);
    (0..length)
        .map(|_| WORDS[random.next(WORDS.len())])
        .collect()
}

fn main() {
    let mut random = Random::new();
    let paragraphs: Vec<_> = (0..PARAGRAPH_COUNT)
        .map(|_| make_paragraph(&mut random))
        .collect();
    let lay_out = |break_lines: fn(&Words) -> Vec<Line>| -> Vec<Layout> {
        paragraphs
            .iter()
            .map(|words| Layout::new(words, break_lines))
            .collect()
    };
    let greedy = lay_out(break_greedily);
    let best = lay_out(break_best);

    print_summary("greedy", &greedy);
    print_summary("best", &best);

    let same_breaks = greedy
        .iter()
        .zip(&best)
        .filter(|(greedy, best)| greedy.lines == best.lines)
        .count();
    println!("{same_breaks}");

    let mut greatest_gain = 0;
    let mut winner = 0;
    for (i, (greedy, best)) in greedy.iter().zip(&best).enumerate() {
        let gain = greedy.penalty() - best.penalty();
        if gain > greatest_gain {
            greatest_gain = gain;
            winner = i;
        }
    }
    println!("{} {greatest_gain}", winner + 1);
    for layout in [&greedy[winner], &best[winner]] {
        println!();
        layout.print();
    }
}
