use std::cmp::Reverse;
use std::collections::{BTreeMap, BTreeSet, HashSet};

const WORD_COUNT: usize = 24000;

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

    fn pick(&mut self, letters: &str) -> char {
        let index = self.next(letters.len());
        char::from(letters.as_bytes()[index])
    }
}

enum Part {
    Letters(Vec<char>),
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
            _ => Part::Letters(letters_of(text)),
        }
    }

    fn fits(&self, word: &[char], position: isize) -> bool {
        let letter = usize::try_from(position)
            .ok()
            .and_then(|index| word.get(index));
        match (self, letter) {
            (Part::Edge, _) => position == -1 || position == word.len() as isize,
            (_, None) => false,
            (Part::Letters(letters), Some(letter)) => letters.contains(letter),
            (Part::Vowel, Some(&letter)) => is_vowel(letter),
            (Part::Consonant, Some(&letter)) => !is_vowel(letter),
        }
    }
}

enum Replacement {
    Text(Vec<char>),
    Mapped(Vec<char>),
}

struct Rule<'a> {
    text: &'a str,
    old: Vec<char>,
    new: Replacement,
    left: Vec<Part>,
    right: Vec<Part>,
}

impl<'a> Rule<'a> {
    fn parse(text: &'a str) -> Option<Self> {
        let (change, context) = text.split_once('/')?;
        let (old, new) = change.split_once('>')?;
        let (left, right) = context.split_once('_')?;
        let new = new.trim();
        let new_letters = letters_of(new);
        Some(Rule {
            text,
            old: letters_of(old.trim()),
            new: if new.starts_with('[') {
                Replacement::Mapped(new_letters)
            } else {
                Replacement::Text(new_letters)
            },
            left: left.split_whitespace().map(Part::parse).collect(),
            right: right.split_whitespace().map(Part::parse).collect(),
        })
    }

    fn context_fits(&self, word: &[char], index: usize) -> bool {
        let index = index as isize;
        let left_start = index - self.left.len() as isize;
        let fits_from = |parts: &[Part], start: isize| {
            parts
                .iter()
                .zip(start..)
                .all(|(part, position)| part.fits(word, position))
        };
        fits_from(&self.left, left_start) && fits_from(&self.right, index + 1)
    }

    fn apply(&self, word: &[char]) -> (Vec<char>, usize) {
        let mut result = Vec::with_capacity(word.len() + 1);
        let mut applied = 0;
        for (index, &letter) in word.iter().enumerate() {
            match self.old.iter().position(|&old| old == letter) {
                Some(place) if self.context_fits(word, index) => {
                    applied += 1;
                    match &self.new {
                        Replacement::Text(letters) => result.extend(letters),
                        Replacement::Mapped(letters) => result.push(letters[place]),
                    }
                }
                _ => result.push(letter),
            }
        }
        (result, applied)
    }
}

fn is_vowel(letter: char) -> bool {
    "aeiou".contains(letter)
}

fn letters_of(text: &str) -> Vec<char> {
    text.chars().filter(|c| c.is_ascii_lowercase()).collect()
}

fn make_word(random: &mut Random) -> Vec<char> {
    let mut word = Vec::new();
    for _ in 0..2 + random.next(2) {
        word.push(random.pick("ptkbdgsmnlrh"));
        word.push(random.pick("aeiou"));
        if random.next(4) == 0 {
            word.push(random.pick("nslr"));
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
    let old_words: Vec<Vec<char>> = (0..WORD_COUNT).map(|_| make_word(&mut random)).collect();
    let mut words = old_words.clone();

    for (index, line) in RULES.lines().enumerate() {
        let rule = Rule::parse(line).expect("every rule is well formed");
        let mut changed_words = 0;
        let mut changed_letters = 0;
        for word in &mut words {
            let (new_word, applied) = rule.apply(word);
            if new_word != *word {
                changed_words += 1;
            }
            changed_letters += applied;
            *word = new_word;
        }
        println!(
            "{:>2}  {:<24}{changed_words:>8}{changed_letters:>8}",
            index + 1,
            rule.text
        );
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

    let mut merged: Vec<_> = origins.iter().filter(|(_, olds)| olds.len() > 1).collect();
    println!("words with several origins: {}", merged.len());
    merged.sort_by_key(|(_, olds)| Reverse(olds.len()));
    for (word, olds) in merged.iter().take(5) {
        let examples: Vec<&str> = olds.iter().take(4).map(String::as_str).collect();
        println!("{word}: {} origins, {}", olds.len(), examples.join(" "));
    }
}
