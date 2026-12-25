use std::cmp::Reverse;
use std::collections::{BTreeMap, BTreeSet, HashSet};

const WORDS: usize = 24000;

const RULES: &str = "\
h > / _
[ptk] > [bdg] / V _ V
s > z / V _ V
[aeiou] > / V _
k > ch / _ [ei]
n > m / _ [pb]
l > r / _ C V
[ei] > [ie] / _ C #
p > f / # _
u > o / _ [rl]
[aeo] > / V C _ #
[bdg] > [ptk] / _ #";

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }

    fn letter(&mut self, letters: &str) -> char {
        char::from(letters.as_bytes()[self.next(letters.len())])
    }
}

enum Part {
    OneOf(Vec<char>),
    Vowel,
    Consonant,
    Edge,
}

impl Part {
    fn parse(text: &str) -> Self {
        match text {
            "V" => Part::Vowel,
            "C" => Part::Consonant,
            "#" => Part::Edge,
            _ => Part::OneOf(letters_of(text)),
        }
    }

    fn fits(&self, word: &[char], position: isize) -> bool {
        let letter = usize::try_from(position)
            .ok()
            .and_then(|index| word.get(index));
        match (self, letter) {
            (Part::Edge, _) => position == -1 || position == word.len() as isize,
            (_, None) => false,
            (Part::OneOf(letters), Some(letter)) => letters.contains(letter),
            (Part::Vowel, Some(&letter)) => is_vowel(letter),
            (Part::Consonant, Some(&letter)) => !is_vowel(letter),
        }
    }
}

enum Replacement {
    Text(Vec<char>),
    Matching(Vec<char>),
}

struct Rule {
    old: Vec<char>,
    new: Replacement,
    left: Vec<Part>,
    right: Vec<Part>,
}

impl Rule {
    fn parse(text: &str) -> Option<Self> {
        let (old, rest) = text.split_once('>')?;
        let (new, context) = rest.split_once('/')?;
        let (left, right) = context.split_once('_')?;
        let new = new.trim();
        let parts = |side: &str| side.split_whitespace().map(Part::parse).collect();
        Some(Rule {
            old: letters_of(old.trim()),
            new: if new.starts_with('[') {
                Replacement::Matching(letters_of(new))
            } else {
                Replacement::Text(letters_of(new))
            },
            left: parts(left),
            right: parts(right),
        })
    }

    fn context_fits(&self, word: &[char], index: usize) -> bool {
        let position = index as isize;
        let start = position - self.left.len() as isize;
        let left = (start..).zip(&self.left);
        let right = (position + 1..).zip(&self.right);
        left.chain(right).all(|(place, part)| part.fits(word, place))
    }

    fn apply(&self, word: &[char]) -> (Vec<char>, usize) {
        let mut result = Vec::with_capacity(word.len() + 2);
        let mut applied = 0;
        for (index, letter) in word.iter().enumerate() {
            match self.old.iter().position(|old| old == letter) {
                Some(choice) if self.context_fits(word, index) => {
                    applied += 1;
                    match &self.new {
                        Replacement::Text(text) => result.extend(text),
                        Replacement::Matching(letters) => result.push(letters[choice]),
                    }
                }
                _ => result.push(*letter),
            }
        }
        (result, applied)
    }
}

fn letters_of(text: &str) -> Vec<char> {
    text.chars().filter(|c| !matches!(c, '[' | ']')).collect()
}

fn is_vowel(letter: char) -> bool {
    "aeiou".contains(letter)
}

fn make_word(random: &mut Random) -> Vec<char> {
    let mut word = Vec::new();
    for _ in 0..2 + random.next(2) {
        word.push(random.letter("ptkbdgsmnlrh"));
        word.push(random.letter("aeiou"));
        if random.next(4) == 0 {
            word.push(random.letter("nslr"));
        }
    }
    word
}

fn count_different(words: &[Vec<char>]) -> usize {
    words.iter().collect::<HashSet<_>>().len()
}

fn count_letters(words: &[Vec<char>]) -> usize {
    words.iter().map(Vec::len).sum()
}

fn main() {
    let mut random = Random { seed: 42 };
    let old_words: Vec<Vec<char>> = (0..WORDS).map(|_| make_word(&mut random)).collect();
    let mut words = old_words.clone();

    for (index, text) in RULES.lines().enumerate() {
        let rule = Rule::parse(text).expect("the rule is well formed");
        let mut changed = 0;
        let mut applied = 0;
        for word in &mut words {
            let (new_word, times) = rule.apply(word);
            applied += times;
            if new_word != *word {
                changed += 1;
                *word = new_word;
            }
        }
        println!("{:2}  {text:<24}{changed:8}{applied:8}", index + 1);
    }

    println!(
        "different words: {} -> {}",
        count_different(&old_words),
        count_different(&words)
    );
    println!(
        "letters: {} -> {}",
        count_letters(&old_words),
        count_letters(&words)
    );

    let mut origins: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for (index, (old, new)) in old_words.iter().zip(&words).enumerate() {
        let old: String = old.iter().collect();
        let new: String = new.iter().collect();
        if index < 5 {
            println!("{old} -> {new}");
        }
        origins.entry(new).or_default().insert(old);
    }

    let mut merged: Vec<_> = origins.iter().filter(|(_, old)| old.len() > 1).collect();
    println!("words with several origins: {}", merged.len());
    merged.sort_by_key(|(_, old)| Reverse(old.len()));
    for (new, old) in merged.into_iter().take(5) {
        let examples: Vec<&str> = old.iter().take(4).map(String::as_str).collect();
        println!("{new}: {} origins, {}", old.len(), examples.join(" "));
    }
}
