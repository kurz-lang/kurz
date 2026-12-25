use std::fmt;

const STITCHES: [Stitch; 7] = [
    Stitch::new("k", 1, 1, 9),
    Stitch::new("p", 1, 1, 10),
    Stitch::new("yo", 0, 1, 14),
    Stitch::new("k2tog", 2, 1, 12),
    Stitch::new("ssk", 2, 1, 12),
    Stitch::new("kfb", 1, 2, 17),
    Stitch::new("cdd", 3, 1, 15),
];

const PRACTICE_ROWS: &str = "\
k * 12
[k, p] * 6
[k, p] to 0
k * 3, kfb to 3, k * 3
k, [k2tog, yo] to 1, k
k * 2, [p, [yo, k2tog] * 2, p] to 2, p * 2
k * 2, [p, [yo, k2tog] * 2] to 1, p
[ssk, k * 2, k2tog] * 3
k * 9
k * 13
k * 4, yo to 2, k * 8
k, [cdd, yo * 2] * 3, k * 2
[k, p * 2, k
k, purl, p
k * 2 p
[k, p] to, k
k * 2, , p
k * 2, [yo, cdd, yo] to 1, k
k] * 2
[[k, yo] * 2, [p, [kfb] * 2] * 2, k * 2] * 1, k";

const SHAWL_PATTERN: [&str; 4] = [
    "k * 2, yo, k to 2, yo, k * 2",
    "k * 2, p to 2, k * 2",
    "k * 2, yo, k, [k, yo, cdd, yo] to 2, yo, k * 2",
    "k * 2, p to 2, k * 2",
];
const SHAWL_ROWS: usize = 800;
const BALL_LENGTH: u64 = 200_000;

struct Stitch {
    name: &'static str,
    uses: usize,
    makes: usize,
    yarn: u64,
}

impl Stitch {
    const fn new(name: &'static str, uses: usize, makes: usize, yarn: u64) -> Self {
        Stitch {
            name,
            uses,
            makes,
            yarn,
        }
    }
}

#[derive(Clone, Debug, PartialEq)]
enum Token {
    Word(String),
    Number(usize),
    Sign(char),
}

impl fmt::Display for Token {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match self {
            Token::Word(word) => write!(f, "{word}"),
            Token::Number(number) => write!(f, "{number}"),
            Token::Sign(sign) => write!(f, "{sign}"),
        }
    }
}

#[derive(Debug)]
enum Problem {
    UnknownStitch(String),
    StitchExpected,
    BracketExpected,
    NumberExpected,
    Unexpected(Token),
    TooFewStitches,
    Endless,
    LeftOver(usize),
}

impl fmt::Display for Problem {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match self {
            Problem::UnknownStitch(word) => write!(f, "unknown stitch {word}"),
            Problem::StitchExpected => write!(f, "stitch expected"),
            Problem::BracketExpected => write!(f, "] expected"),
            Problem::NumberExpected => write!(f, "number expected"),
            Problem::Unexpected(token) => write!(f, "unexpected {token}"),
            Problem::TooFewStitches => write!(f, "too few stitches"),
            Problem::Endless => write!(f, "endless"),
            Problem::LeftOver(count) => write!(f, "{count} left over"),
        }
    }
}

enum Work {
    Stitch(usize),
    List(Vec<Item>),
}

enum Repeat {
    Times(usize),
    DownTo(usize),
}

struct Item {
    work: Work,
    repeat: Repeat,
}

fn tokenize(text: &str) -> Vec<Token> {
    let mut tokens = Vec::new();
    let mut rest = text.trim_start();
    while let Some(first) = rest.chars().next() {
        let length = if first.is_ascii_digit() {
            rest.find(|c: char| !c.is_ascii_digit())
        } else if first.is_ascii_lowercase() {
            rest.find(|c: char| !c.is_ascii_lowercase() && !c.is_ascii_digit())
        } else {
            Some(first.len_utf8())
        };
        let (part, remaining) = rest.split_at(length.unwrap_or(rest.len()));
        tokens.push(if first.is_ascii_digit() {
            Token::Number(part.parse().expect("numbers in patterns are small"))
        } else if first.is_ascii_lowercase() {
            Token::Word(part.to_string())
        } else {
            Token::Sign(first)
        });
        rest = remaining.trim_start();
    }
    tokens
}

struct Parser {
    tokens: Vec<Token>,
    position: usize,
}

impl Parser {
    fn parse_row(text: &str) -> Result<Vec<Item>, Problem> {
        let mut parser = Parser {
            tokens: tokenize(text),
            position: 0,
        };
        let row = parser.list()?;
        match parser.next() {
            Some(token) => Err(Problem::Unexpected(token)),
            None => Ok(row),
        }
    }

    fn next(&mut self) -> Option<Token> {
        let token = self.tokens.get(self.position).cloned();
        self.position += 1;
        token
    }

    fn accept(&mut self, expected: &Token) -> bool {
        let found = self.tokens.get(self.position) == Some(expected);
        if found {
            self.position += 1;
        }
        found
    }

    fn list(&mut self) -> Result<Vec<Item>, Problem> {
        let mut items = vec![self.item()?];
        while self.accept(&Token::Sign(',')) {
            items.push(self.item()?);
        }
        Ok(items)
    }

    fn item(&mut self) -> Result<Item, Problem> {
        let work = match self.next() {
            Some(Token::Word(word)) => STITCHES
                .iter()
                .position(|stitch| stitch.name == word)
                .map(Work::Stitch)
                .ok_or(Problem::UnknownStitch(word))?,
            Some(Token::Sign('[')) => {
                let items = self.list()?;
                if !self.accept(&Token::Sign(']')) {
                    return Err(Problem::BracketExpected);
                }
                Work::List(items)
            }
            _ => return Err(Problem::StitchExpected),
        };
        let repeat = if self.accept(&Token::Sign('*')) {
            Repeat::Times(self.number()?)
        } else if self.accept(&Token::Word("to".to_string())) {
            Repeat::DownTo(self.number()?)
        } else {
            Repeat::Times(1)
        };
        Ok(Item { work, repeat })
    }

    fn number(&mut self) -> Result<usize, Problem> {
        match self.next() {
            Some(Token::Number(number)) => Ok(number),
            _ => Err(Problem::NumberExpected),
        }
    }
}

struct Needle {
    old: usize,
    new: usize,
    done: Vec<usize>,
}

impl Needle {
    fn knit_row(row: &[Item], stitches: usize) -> Result<Needle, Problem> {
        let mut needle = Needle {
            old: stitches,
            new: 0,
            done: Vec::new(),
        };
        needle.knit_list(row)?;
        match needle.old {
            0 => Ok(needle),
            left => Err(Problem::LeftOver(left)),
        }
    }

    fn knit_list(&mut self, items: &[Item]) -> Result<(), Problem> {
        items.iter().try_for_each(|item| self.knit_item(item))
    }

    fn knit_item(&mut self, item: &Item) -> Result<(), Problem> {
        match item.repeat {
            Repeat::Times(times) => {
                for _ in 0..times {
                    self.knit_once(&item.work)?;
                }
            }
            Repeat::DownTo(rest) => {
                while self.old > rest {
                    let before = self.old;
                    self.knit_once(&item.work)?;
                    if self.old == before {
                        return Err(Problem::Endless);
                    }
                }
            }
        }
        Ok(())
    }

    fn knit_once(&mut self, work: &Work) -> Result<(), Problem> {
        match work {
            Work::List(items) => self.knit_list(items),
            Work::Stitch(index) => {
                let stitch = &STITCHES[*index];
                self.old = self
                    .old
                    .checked_sub(stitch.uses)
                    .ok_or(Problem::TooFewStitches)?;
                self.new += stitch.makes;
                self.done.push(*index);
                Ok(())
            }
        }
    }
}

fn knit_practice_rows() {
    let mut stitches = 12;
    for text in PRACTICE_ROWS.lines() {
        let result = Parser::parse_row(text).and_then(|row| Needle::knit_row(&row, stitches));
        match result {
            Ok(needle) => {
                stitches = needle.new;
                println!("{text} -> {stitches}");
            }
            Err(problem) => println!("{text} -> {problem}"),
        }
    }
}

fn knit_shawl() -> Result<(), Problem> {
    let pattern = SHAWL_PATTERN
        .into_iter()
        .map(Parser::parse_row)
        .collect::<Result<Vec<_>, _>>()?;
    let mut stitches = 7;
    let mut counts = [0; STITCHES.len()];
    let mut ball = 1;
    let mut yarn_left = BALL_LENGTH;
    let mut waste = 0;

    for (row_number, row) in (1..=SHAWL_ROWS).zip(pattern.iter().cycle()) {
        let needle = Needle::knit_row(row, stitches)?;
        for (stitch_number, &index) in (1..).zip(&needle.done) {
            let yarn = STITCHES[index].yarn;
            if yarn > yarn_left {
                waste += yarn_left;
                yarn_left = BALL_LENGTH;
                ball += 1;
                println!("ball {ball} from row {row_number}, stitch {stitch_number}");
            }
            yarn_left -= yarn;
            counts[index] += 1;
        }
        stitches = needle.new;
    }

    println!("stitches at the end: {stitches}");
    let used: Vec<String> = STITCHES
        .iter()
        .zip(counts)
        .filter(|&(_, count)| count > 0)
        .map(|(stitch, count)| format!("{}={count}", stitch.name))
        .collect();
    println!("{}", used.join(" "));
    println!("waste {waste} left {yarn_left}");
    Ok(())
}

fn main() -> Result<(), Problem> {
    knit_practice_rows();
    knit_shawl()
}
