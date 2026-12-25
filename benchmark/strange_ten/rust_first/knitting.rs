use std::fmt;
use std::iter::Peekable;
use std::vec::IntoIter;

const BALL_LENGTH: usize = 200_000;
const SHAWL_ROWS: usize = 800;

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

struct Stitch {
    name: &'static str,
    uses: usize,
    makes: usize,
    yarn: usize,
}

const fn stitch(name: &'static str, uses: usize, makes: usize, yarn: usize) -> Stitch {
    Stitch {
        name,
        uses,
        makes,
        yarn,
    }
}

static STITCHES: [Stitch; 7] = [
    stitch("k", 1, 1, 9),
    stitch("p", 1, 1, 10),
    stitch("yo", 0, 1, 14),
    stitch("k2tog", 2, 1, 12),
    stitch("ssk", 2, 1, 12),
    stitch("kfb", 1, 2, 17),
    stitch("cdd", 3, 1, 15),
];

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

#[derive(PartialEq)]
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

fn tokenize(text: &str) -> Vec<Token> {
    let mut tokens = Vec::new();
    let mut chars = text.chars().peekable();
    while let Some(first) = chars.next() {
        if first == ' ' {
            continue;
        }
        if first.is_ascii_lowercase() {
            let mut word = String::from(first);
            while let Some(c) =
                chars.next_if(|c| c.is_ascii_lowercase() || c.is_ascii_digit())
            {
                word.push(c);
            }
            tokens.push(Token::Word(word));
        } else if let Some(digit) = first.to_digit(10) {
            let mut number = digit as usize;
            while let Some(digit) = chars.peek().and_then(|c| c.to_digit(10)) {
                number = number * 10 + digit as usize;
                chars.next();
            }
            tokens.push(Token::Number(number));
        } else {
            tokens.push(Token::Sign(first));
        }
    }
    tokens
}

enum Work {
    Stitch(&'static Stitch),
    List(Vec<Item>),
}

enum Repeat {
    Times(usize),
    Until(usize),
}

struct Item {
    work: Work,
    repeat: Repeat,
}

struct Parser {
    tokens: Peekable<IntoIter<Token>>,
}

impl Parser {
    fn parse_row(text: &str) -> Result<Vec<Item>, Problem> {
        let mut parser = Parser {
            tokens: tokenize(text).into_iter().peekable(),
        };
        let row = parser.list()?;
        match parser.tokens.next() {
            Some(token) => Err(Problem::Unexpected(token)),
            None => Ok(row),
        }
    }

    fn accept(&mut self, sign: char) -> bool {
        self.tokens.next_if_eq(&Token::Sign(sign)).is_some()
    }

    fn accept_word(&mut self, word: &str) -> bool {
        self.tokens
            .next_if(|token| matches!(token, Token::Word(w) if w == word))
            .is_some()
    }

    fn list(&mut self) -> Result<Vec<Item>, Problem> {
        let mut items = vec![self.item()?];
        while self.accept(',') {
            items.push(self.item()?);
        }
        Ok(items)
    }

    fn item(&mut self) -> Result<Item, Problem> {
        let work = match self.tokens.next() {
            Some(Token::Word(word)) => STITCHES
                .iter()
                .find(|stitch| stitch.name == word)
                .map(Work::Stitch)
                .ok_or(Problem::UnknownStitch(word))?,
            Some(Token::Sign('[')) => {
                let items = self.list()?;
                if !self.accept(']') {
                    return Err(Problem::BracketExpected);
                }
                Work::List(items)
            }
            _ => return Err(Problem::StitchExpected),
        };
        let repeat = if self.accept('*') {
            Repeat::Times(self.number()?)
        } else if self.accept_word("to") {
            Repeat::Until(self.number()?)
        } else {
            Repeat::Times(1)
        };
        Ok(Item { work, repeat })
    }

    fn number(&mut self) -> Result<usize, Problem> {
        match self.tokens.next() {
            Some(Token::Number(number)) => Ok(number),
            _ => Err(Problem::NumberExpected),
        }
    }
}

struct Needle {
    left: usize,
    done: Vec<&'static Stitch>,
}

impl Needle {
    fn knit_row(row: &[Item], stitches: usize) -> Result<Vec<&'static Stitch>, Problem> {
        let mut needle = Needle {
            left: stitches,
            done: Vec::new(),
        };
        needle.knit_list(row)?;
        match needle.left {
            0 => Ok(needle.done),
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
            Repeat::Until(rest) => {
                while self.left > rest {
                    let before = self.left;
                    self.knit_once(&item.work)?;
                    if self.left == before {
                        return Err(Problem::Endless);
                    }
                }
            }
        }
        Ok(())
    }

    fn knit_once(&mut self, work: &Work) -> Result<(), Problem> {
        match work {
            Work::Stitch(stitch) => {
                self.left = self
                    .left
                    .checked_sub(stitch.uses)
                    .ok_or(Problem::TooFewStitches)?;
                self.done.push(stitch);
                Ok(())
            }
            Work::List(items) => self.knit_list(items),
        }
    }
}

fn count_made(done: &[&Stitch]) -> usize {
    done.iter().map(|stitch| stitch.makes).sum()
}

fn practise() {
    let mut stitches = 12;
    for line in PRACTICE_ROWS.lines() {
        let result = Parser::parse_row(line).and_then(|row| Needle::knit_row(&row, stitches));
        match result {
            Ok(done) => {
                stitches = count_made(&done);
                println!("{line} -> {stitches}");
            }
            Err(problem) => println!("{line} -> {problem}"),
        }
    }
}

fn knit_shawl() -> Result<(), Problem> {
    let pattern = SHAWL_PATTERN
        .iter()
        .map(|line| Parser::parse_row(line))
        .collect::<Result<Vec<_>, _>>()?;

    let mut stitches = 7;
    let mut ball = 1;
    let mut yarn_left = BALL_LENGTH;
    let mut waste = 0;
    let mut counts = [0; STITCHES.len()];
    for (row_number, row) in (1..=SHAWL_ROWS).zip(pattern.iter().cycle()) {
        let done = Needle::knit_row(row, stitches)?;
        for (stitch_number, stitch) in (1..).zip(&done) {
            if stitch.yarn > yarn_left {
                waste += yarn_left;
                yarn_left = BALL_LENGTH;
                ball += 1;
                println!("ball {ball} from row {row_number}, stitch {stitch_number}");
            }
            yarn_left -= stitch.yarn;
        }
        for (count, stitch) in counts.iter_mut().zip(&STITCHES) {
            *count += done.iter().filter(|d| d.name == stitch.name).count();
        }
        stitches = count_made(&done);
    }

    println!("stitches at the end: {stitches}");
    let summary: Vec<String> = STITCHES
        .iter()
        .zip(counts)
        .filter(|&(_, count)| count > 0)
        .map(|(stitch, count)| format!("{}={count}", stitch.name))
        .collect();
    println!("{}", summary.join(" "));
    println!("waste {waste} left {yarn_left}");
    Ok(())
}

fn main() {
    practise();
    if let Err(problem) = knit_shawl() {
        eprintln!("the shawl failed: {problem}");
        std::process::exit(1);
    }
}
