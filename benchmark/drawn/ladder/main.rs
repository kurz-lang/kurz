use std::collections::{HashMap, HashSet};

const WORDS: &str = "cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx";

type Near<'a> = HashMap<&'a str, Vec<&'a str>>;

// The words that differ in one letter, for each word
fn neighbours<'a>(words: &[&'a str]) -> Near<'a> {
    let mut groups: HashMap<String, Vec<&str>> = HashMap::new();
    for word in words {
        for i in 0..word.len() {
            groups.entry(format!("{}_{}", &word[..i], &word[i + 1..])).or_default().push(word);
        }
    }
    let mut near: Near = words.iter().map(|&word| (word, Vec::new())).collect();
    for group in groups.values() {
        for a in group {
            near.get_mut(a).unwrap().extend(group.iter().filter(|b| *b != a));
        }
    }
    for others in near.values_mut() {
        others.sort();
    }
    near
}

// Every word that can be reached, with the word before it, and the words in order
fn explore<'a>(near: &Near<'a>, start: &'a str) -> (HashMap<&'a str, &'a str>, Vec<&'a str>) {
    let mut before = HashMap::from([(start, "")]);
    let mut queue = vec![start];
    let mut i = 0;
    while i < queue.len() {
        let word = queue[i];
        for &other in &near[word] {
            if !before.contains_key(other) {
                before.insert(other, word);
                queue.push(other);
            }
        }
        i += 1;
    }
    (before, queue)
}

fn ladder<'a>(before: &HashMap<&'a str, &'a str>, last: &'a str) -> Vec<&'a str> {
    let mut path = Vec::new();
    let mut word = last;
    while !word.is_empty() {
        path.push(word);
        word = before[word];
    }
    path.reverse();
    path
}

fn show(near: &Near, start: &str, end: &str) {
    let (before, _) = explore(near, start);
    if before.contains_key(end) {
        let path = ladder(&before, end);
        println!("{start} to {end} in {}: {}", path.len() - 1, path.join(" "));
    } else {
        println!("{start} to {end}: no way");
    }
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

fn main() {
    let words: Vec<&str> = WORDS.split_whitespace().collect();
    let near = neighbours(&words);
    for (start, end) in [("cold", "warm"), ("lead", "gold"), ("wise", "fool"), ("zebu", "onyx")] {
        show(&near, start, end);
    }
    let mut seen = HashSet::new();
    let mut sizes = Vec::new();
    for word in &words {
        if !seen.contains(word) {
            let (_, group) = explore(&near, word);
            sizes.push(group.len());
            seen.extend(group);
        }
    }
    sizes.sort_by(|a, b| b.cmp(a));
    let sizes: Vec<String> = sizes.iter().map(|size| size.to_string()).collect();
    println!("groups: {}", sizes.join(" "));

    let mut random = Random(3);
    let mut known = HashSet::new();
    let mut made: Vec<String> = (0..6000)
        .map(|_| (0..5).map(|_| b"aeiolnrst"[random.below(9) as usize] as char).collect())
        .collect();
    made.retain(|word: &String| known.insert(word.clone()));
    let made: Vec<&str> = made.iter().map(|word| word.as_str()).collect();
    let near = neighbours(&made);
    println!("{} made words, {} pairs", made.len(), near.values().map(|others| others.len()).sum::<usize>() / 2);
    let mut longest = Vec::new();
    for start in &made[..40] {
        let (before, queue) = explore(&near, start);
        let path = ladder(&before, queue[queue.len() - 1]);
        if path.len() > longest.len() {
            longest = path;
        }
    }
    println!("longest: {}", longest.join(" "));
}
