use std::cmp::Reverse;
use std::collections::HashMap;

const SYLLABLES: [&str; 20] = [
    "ka", "lo", "mi", "ne", "ru", "ta", "shi", "po", "ve", "da",
    "gu", "ri", "so", "be", "fa", "no", "li", "tu", "ma", "ze",
];

#[derive(Default)]
struct Node {
    children: HashMap<char, Node>,
    count: usize,
}

struct Random {
    seed: usize,
}

impl Random {
    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

fn make_word(random: &mut Random) -> String {
    let length = 2 + random.next(3);
    (0..length).map(|_| SYLLABLES[random.next(20)]).collect()
}

fn insert(root: &mut Node, word: &str) {
    let mut node = root;
    for letter in word.chars() {
        node = node.children.entry(letter).or_default();
    }
    node.count += 1;
}

fn collect(node: &Node, word: &str, found: &mut Vec<(String, usize)>) {
    if node.count > 0 {
        found.push((word.to_string(), node.count));
    }
    for (letter, child) in &node.children {
        collect(child, &format!("{word}{letter}"), found);
    }
}

fn complete(root: &Node, prefix: &str) -> Vec<(String, usize)> {
    let mut found = Vec::new();
    let mut node = root;
    for letter in prefix.chars() {
        match node.children.get(&letter) {
            Some(child) => node = child,
            None => return found,
        }
    }
    collect(node, prefix, &mut found);
    found.sort_by(|a, b| (Reverse(a.1), &a.0).cmp(&(Reverse(b.1), &b.0)));
    found
}

fn main() {
    let mut random = Random { seed: 42 };
    let mut root = Node::default();
    for _ in 0..100000 {
        insert(&mut root, &make_word(&mut random));
    }
    let mut matches = 0;
    let mut best_total = 0;
    for i in 0..3000 {
        let word = make_word(&mut random);
        let prefix = &word[..4];
        let found = complete(&root, prefix);
        let best = &found[..found.len().min(3)];
        matches += found.len();
        best_total += best.iter().map(|m| m.1).sum::<usize>();
        if i < 5 {
            let parts: Vec<String> = best.iter().map(|(word, count)| format!("{word} {count}")).collect();
            println!("{prefix}: {}", parts.join(", "));
        }
    }
    println!("matches {matches}");
    println!("best {best_total}");
}
