use std::collections::{BTreeMap, HashSet};

const CONSONANTS: &[u8] = b"bdfgklmnprst";
const VOWELS: &[u8] = b"aeiou";
const WORD_COUNT: usize = 500;
const MISSPELLED_COUNT: usize = 100;
const PRINTED_WORDS: usize = 12;
const PRINTED_SUGGESTIONS: usize = 4;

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

fn make_word(random: &mut Random) -> String {
    let syllables = 2 + random.next(3);
    let mut word = String::new();
    for _ in 0..syllables {
        word.push(char::from(CONSONANTS[random.next(CONSONANTS.len())]));
        word.push(char::from(VOWELS[random.next(VOWELS.len())]));
    }
    word
}

fn make_dictionary(random: &mut Random) -> Vec<String> {
    let mut seen = HashSet::new();
    let mut words = Vec::with_capacity(WORD_COUNT);
    while words.len() < WORD_COUNT {
        let word = make_word(random);
        if seen.insert(word.clone()) {
            words.push(word);
        }
    }
    words
}

fn random_letter(random: &mut Random) -> char {
    char::from(b'a' + random.next(26) as u8)
}

fn misspell(word: &str, random: &mut Random) -> String {
    let mut letters: Vec<char> = word.chars().collect();
    let changes = 1 + random.next(3);
    for _ in 0..changes {
        let length = letters.len();
        match random.next(4) {
            0 => {
                letters.remove(random.next(length));
            }
            1 => {
                let place = random.next(length + 1);
                letters.insert(place, random_letter(random));
            }
            2 => {
                let place = random.next(length);
                letters[place] = random_letter(random);
            }
            _ => {
                let place = random.next(length - 1);
                letters.swap(place, place + 1);
            }
        }
    }
    letters.into_iter().collect()
}

fn edit_distance(from: &str, to: &str) -> usize {
    let mut previous: Vec<usize> = (0..=to.len()).collect();
    for (i, from_letter) in from.bytes().enumerate() {
        let mut current = Vec::with_capacity(to.len() + 1);
        current.push(i + 1);
        for (j, to_letter) in to.bytes().enumerate() {
            let replaced = previous[j] + usize::from(from_letter != to_letter);
            let deleted = previous[j + 1] + 1;
            let inserted = current[j] + 1;
            current.push(replaced.min(deleted).min(inserted));
        }
        previous = current;
    }
    previous[to.len()]
}

fn suggest<'a>(misspelled: &str, dictionary: &'a [String]) -> (usize, Vec<&'a str>) {
    let mut smallest = usize::MAX;
    let mut suggestions = Vec::new();
    for word in dictionary {
        let distance = edit_distance(misspelled, word);
        if distance < smallest {
            smallest = distance;
            suggestions.clear();
        }
        if distance == smallest {
            suggestions.push(word.as_str());
        }
    }
    suggestions.sort_unstable();
    (smallest, suggestions)
}

fn main() {
    let mut random = Random::new();
    let dictionary = make_dictionary(&mut random);

    let mut distance_counts: BTreeMap<usize, usize> = BTreeMap::new();
    let mut first_was_original = 0;
    let mut several_suggestions = 0;

    for i in 0..MISSPELLED_COUNT {
        let original = &dictionary[random.next(WORD_COUNT)];
        let misspelled = misspell(original, &mut random);
        let (distance, suggestions) = suggest(&misspelled, &dictionary);

        *distance_counts.entry(distance).or_default() += 1;
        if suggestions[0] == original {
            first_was_original += 1;
        }
        if suggestions.len() > 1 {
            several_suggestions += 1;
        }
        if i < PRINTED_WORDS {
            let shown = &suggestions[..suggestions.len().min(PRINTED_SUGGESTIONS)];
            println!("{misspelled} ({original}): {distance} {}", shown.join(" "));
        }
    }

    for (distance, count) in &distance_counts {
        println!("distance {distance}: {count}");
    }
    println!("{first_was_original} {several_suggestions}");
}
