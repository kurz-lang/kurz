// Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
use std::cmp::Reverse;
use std::collections::HashMap;

const LIMIT: usize = 2;

type Found = (usize, Reverse<u32>, String); // distance, how often it is used, word

struct Trie {
    next: Vec<[usize; 26]>, // 0 is no node
    used: Vec<u32>,         // how often the word that ends here is used
}

fn letters(word: &str) -> impl Iterator<Item = usize> + '_ {
    word.bytes().map(|c| usize::from(c - b'a'))
}

impl Trie {
    fn new() -> Trie {
        Trie { next: vec![[0; 26]], used: vec![0] }
    }

    fn add(&mut self, word: &str, used: u32) {
        let mut node = 0;
        for c in letters(word) {
            if self.next[node][c] == 0 {
                self.next[node][c] = self.used.len();
                self.next.push([0; 26]);
                self.used.push(0);
            }
            node = self.next[node][c];
        }
        self.used[node] = used;
    }

    fn has(&self, word: &str) -> bool {
        let mut node = 0;
        for c in letters(word) {
            node = self.next[node][c];
            if node == 0 {
                return false;
            }
        }
        self.used[node] > 0
    }

    fn suggest(&self, word: &str) -> Vec<String> {
        let word: Vec<usize> = letters(word).collect();
        let row: Vec<usize> = (0..=word.len()).collect();
        let mut found = Vec::new();
        self.visit(0, &mut String::new(), &word, &row, &mut found);
        found.sort();
        found.into_iter().take(3).map(|x| x.2).collect()
    }

    /// row has the distances between the text of this node and each start of the word
    fn visit(&self, node: usize, text: &mut String, word: &[usize], row: &[usize], found: &mut Vec<Found>) {
        if self.used[node] > 0 && row[word.len()] <= LIMIT {
            found.push((row[word.len()], Reverse(self.used[node]), text.clone()));
        }
        for (letter, &child) in self.next[node].iter().enumerate() {
            if child == 0 {
                continue;
            }
            let mut last = row[0] + 1;
            let mut nearest = last;
            let mut below = Vec::with_capacity(row.len());
            below.push(last);
            for (i, &c) in word.iter().enumerate() {
                last = (row[i + 1] + 1).min(last + 1).min(row[i] + usize::from(c != letter));
                below.push(last);
                nearest = nearest.min(last);
            }
            if nearest <= LIMIT {
                text.push((b'a' + letter as u8) as char);
                self.visit(child, text, word, &below, found);
                text.pop();
            }
        }
    }
}

fn main() {
    let source = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let mut lines = source.lines();
    let mut trie = Trie::new();
    for line in lines.by_ref().take_while(|line| *line != "=====") {
        let (word, used) = line.split_once(' ').unwrap();
        trie.add(word, used.parse().unwrap());
    }

    let mut wrong: HashMap<&str, u32> = HashMap::new();
    let mut total = 0;
    for (i, line) in lines.enumerate() {
        for word in line.split_whitespace() {
            total += 1;
            if trie.has(word) {
                continue;
            }
            let count = wrong.entry(word).or_default();
            if *count == 0 {
                let best = trie.suggest(word);
                println!("line {}: {word} -> {}", i + 1, if best.is_empty() { "no idea".to_string() } else { best.join(", ") });
            }
            *count += 1;
        }
    }
    println!("{total} words, {} wrong, {} different, {} nodes", wrong.values().sum::<u32>(), wrong.len(), trie.used.len());
    let mut often: Vec<_> = wrong.into_iter().collect();
    often.sort_by_key(|&(word, count)| (Reverse(count), word));
    for (word, count) in &often[..5] {
        println!("  {word} {count}");
    }
}
