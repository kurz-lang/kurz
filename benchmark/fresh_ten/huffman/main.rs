use std::cmp::Reverse;
use std::collections::{BTreeMap, BinaryHeap, HashMap};

#[derive(PartialEq, Eq, PartialOrd, Ord)]
enum Tree {
    Leaf(char),
    Branch(Box<Tree>, Box<Tree>),
}

fn make_text(length: usize) -> String {
    let mut seed = 42;
    let mut text = String::new();
    for _ in 0..length {
        seed = (seed * 3877 + 29573) % 139968;
        let a = seed % 26;
        seed = (seed * 3877 + 29573) % 139968;
        let b = seed % 26;
        text.push((b'a' + a.min(b) as u8) as char);
    }
    text
}

fn build_tree(counts: &BTreeMap<char, i32>) -> Tree {
    let mut heap = BinaryHeap::new();
    for (order, (&letter, &count)) in counts.iter().enumerate() {
        heap.push(Reverse((count, order, Tree::Leaf(letter))));
    }
    let mut order = heap.len();
    loop {
        let Reverse((left_count, _, left)) = heap.pop().unwrap();
        let Some(Reverse((right_count, _, right))) = heap.pop() else {
            return left;
        };
        let branch = Tree::Branch(Box::new(left), Box::new(right));
        heap.push(Reverse((left_count + right_count, order, branch)));
        order += 1;
    }
}

fn fill_codes(tree: &Tree, code: String, codes: &mut HashMap<char, String>) {
    match tree {
        Tree::Leaf(letter) => {
            codes.insert(*letter, code);
        }
        Tree::Branch(left, right) => {
            fill_codes(left, format!("{code}0"), codes);
            fill_codes(right, format!("{code}1"), codes);
        }
    }
}

fn decode(bits: &str, root: &Tree) -> String {
    let mut text = String::new();
    let mut node = root;
    for bit in bits.chars() {
        if let Tree::Branch(left, right) = node {
            node = if bit == '0' { left } else { right };
        }
        if let Tree::Leaf(letter) = node {
            text.push(*letter);
            node = root;
        }
    }
    text
}

fn main() {
    let text = make_text(1000000);
    let mut counts = BTreeMap::new();
    for letter in text.chars() {
        *counts.entry(letter).or_insert(0) += 1;
    }
    let root = build_tree(&counts);
    let mut codes = HashMap::new();
    fill_codes(&root, String::new(), &mut codes);
    let mut bits = String::new();
    for letter in text.chars() {
        bits.push_str(&codes[&letter]);
    }
    for (letter, count) in &counts {
        println!("{letter} {count} {}", codes[letter]);
    }
    println!("bits {}", bits.len());
    println!("same {}", if decode(&bits, &root) == text { "yes" } else { "no" });
}
