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

    fn letter(&mut self, letters: &[u8]) -> char {
        char::from(letters[self.next(letters.len())])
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

    fn fits(&self, letter: Option<char>) -> bool {
        match (self, letter) {
            (Part::Edge, letter) => letter.is_none(),
            (_, None) => false,
            (Part::Letters(letters), Some(letter)) => letters.contains(&letter),
            (Part::Vowel, Some(letter)) => is_vowel(letter),
            (Part::Consonant, Some(letter)) => !is_vowel(letter),
        }
    }
}

enum Replacement {
    Text(String),
    Matching(Vec<char>),
}

struct Rule {
    text: &'static str,
    old: Vec<char>,
    new: Replacement,
    left: Vec<Part>,
    right: Vec<Part>,
}

impl Rule {
    fn parse(text: &'static str) -> Option<Self> {
        let (change, context) = text.split_once('/')?;
        let (old, new) = change.split_once('>')?;
        let (left, right) = context.split_once('_')?;
        let new = new.trim();
        let new = if new.starts_with('[') {
            Replacement::Matching(letters_of(new))
        } else {
            Replacement::Text(new.to_string())
        };
        Some(Rule {
            text,
            old: letters_of(old.trim()),
            new,
            left: left.split_whitespace().map(Part::parse).collect(),
            right: right.split_whitespace().map(Part::parse).collect(),
        })
    }

    fn fits_at(&self, word: &[char], position: usize) -> bool {
        let before = word[..position].iter().rev().copied();
        let after = word[position + 1..].iter().copied();
        context_fits(self.left.iter().rev(), before) && context_fits(self.right.iter(), after)
    }

    fn apply(&self, word: &str) -> (String, usize) {
        let letters: Vec<char> = word.chars().collect();
        let mut result = String::with_capacity(word.len() + 1);
        let mut applied = 0;
        for (position, &letter) in letters.iter().enumerate() {
            let index = self.old.iter().position(|&old| old == letter);
            match index.filter(|_| self.fits_at(&letters, position)) {
                Some(index) => {
                    applied += 1;
                    match &self.new {
                        Replacement::Text(text) => result.push_str(text),
                        Replacement::Matching(group) => result.push(group[index]),
                    }
                }
                None => result.push(letter),
            }
        }
        (result, applied)
    }
}

fn context_fits<'a>(
    mut parts: impl Iterator<Item = &'a Part>,
    letters: impl Iterator<Item = char>,
) -> bool {
    let mut positions = letters.map(Some).chain([None]);
    parts.all(|part| positions.next().is_some_and(|letter| part.fits(letter)))
}

fn is_vowel(letter: char) -> bool {
    "aeiou".contains(letter)
}

fn letters_of(text: &str) -> Vec<char> {
    text.trim_matches(['[', ']']).chars().collect()
}

fn make_word(random: &mut Random) -> String {
    let mut word = String::new();
    for _ in 0..2 + random.next(2) {
        word.push(random.letter(b"ptkbdgsmnlrh"));
        word.push(random.letter(b"aeiou"));
        if random.next(4) == 0 {
            word.push(random.letter(b"nslr"));
        }
    }
    word
}

fn count_different(words: &[String]) -> usize {
    words.iter().collect::<HashSet<_>>().len()
}

fn count_letters(words: &[String]) -> usize {
    words.iter().map(String::len).sum()
}

fn main() {
    let rules: Vec<Rule> = RULES
        .lines()
        .map(|line| Rule::parse(line).expect("every rule is well formed"))
        .collect();
    let mut random = Random { seed: 42 };
    let old_words: Vec<String> = (0..WORD_COUNT).map(|_| make_word(&mut random)).collect();
    let mut words = old_words.clone();

    for (index, rule) in rules.iter().enumerate() {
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
    for (old, new) in old_words.iter().zip(&words).take(5) {
        println!("{old} -> {new}");
    }

    let mut origins: BTreeMap<&str, BTreeSet<&str>> = BTreeMap::new();
    for (old, new) in old_words.iter().zip(&words) {
        origins.entry(new).or_default().insert(old);
    }
    let several = origins.values().filter(|olds| olds.len() > 1).count();
    println!("words with several origins: {several}");

    let mut ranking: Vec<_> = origins.iter().collect();
    ranking.sort_by_key(|(_, olds)| Reverse(olds.len()));
    for (word, olds) in ranking.into_iter().take(5) {
        let first: Vec<&str> = olds.iter().copied().take(4).collect();
        println!("{word}: {} origins, {}", olds.len(), first.join(" "));
    }
}
