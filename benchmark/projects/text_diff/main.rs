// Compares two texts line by line and shows the changes like diff -u
use std::collections::HashMap;

const CONTEXT: usize = 3;

type Change<'a> = (char, &'a str);

/// table[i][j] is the length of the longest common part of old[i..] and new[j..]
fn common_lengths(old: &[usize], new: &[usize]) -> Vec<Vec<u32>> {
    let mut table = vec![vec![0; new.len() + 1]; old.len() + 1];
    for i in (0..old.len()).rev() {
        let (upper, lower) = table.split_at_mut(i + 1);
        let (row, below) = (&mut upper[i], &lower[0]);
        for j in (0..new.len()).rev() {
            row[j] = if old[i] == new[j] { below[j + 1] + 1 } else { below[j].max(row[j + 1]) };
        }
    }
    table
}

fn compare<'a>(old: &[&'a str], new: &[&'a str]) -> Vec<Change<'a>> {
    let mut numbers = HashMap::new();
    let mut number_lines = |lines: &[&'a str]| -> Vec<usize> {
        lines.iter().map(|line| { let next = numbers.len(); *numbers.entry(*line).or_insert(next) }).collect()
    };
    let (a, b) = (number_lines(old), number_lines(new));
    let table = common_lengths(&a, &b);
    let mut changes = Vec::new();
    let (mut i, mut j) = (0, 0);
    while i < a.len() || j < b.len() {
        if i < a.len() && j < b.len() && a[i] == b[j] {
            changes.push((' ', old[i]));
            i += 1;
            j += 1;
        } else if j == b.len() || i < a.len() && table[i + 1][j] >= table[i][j + 1] {
            changes.push(('-', old[i]));
            i += 1;
        } else {
            changes.push(('+', new[j]));
            j += 1;
        }
    }
    changes
}

fn count(changes: &[Change], sign: char) -> usize {
    changes.iter().filter(|change| change.0 == sign).count()
}

/// Prints each group of changes with the lines around it
fn show(changes: &[Change]) -> usize {
    let changed: Vec<usize> = (0..changes.len()).filter(|&i| changes[i].0 != ' ').collect();
    let (mut groups, mut old_line, mut new_line, mut at) = (0, 1, 1, 0);
    let mut out = String::new();
    for group in changed.chunk_by(|a, b| b - a <= 2 * CONTEXT) {
        let start = group[0].saturating_sub(CONTEXT);
        let end = (group[group.len() - 1] + CONTEXT + 1).min(changes.len());
        old_line += start - at;
        new_line += start - at;
        let part = &changes[start..end];
        let (old_count, new_count) = (part.len() - count(part, '+'), part.len() - count(part, '-'));
        out += &format!("@@ -{old_line},{old_count} +{new_line},{new_count} @@\n");
        for (sign, line) in part {
            out += &format!("{sign}{line}\n");
        }
        old_line += old_count;
        new_line += new_count;
        at = end;
        groups += 1;
    }
    print!("{out}");
    groups
}

fn main() {
    let source = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let lines: Vec<&str> = source.lines().collect();
    let middle = lines.iter().position(|line| *line == "=====").unwrap();
    let changes = compare(&lines[..middle], &lines[middle + 1..]);
    let groups = show(&changes);
    let (added, removed) = (count(&changes, '+'), count(&changes, '-'));
    println!("{groups} groups, {added} lines added, {removed} removed, {} the same", changes.len() - added - removed);
}
