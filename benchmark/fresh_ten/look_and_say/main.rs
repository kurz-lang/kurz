fn next_term(term: &str) -> String {
    let bytes = term.as_bytes();
    let mut out = String::new();
    let mut i = 0;
    while i < bytes.len() {
        let mut j = i;
        while j < bytes.len() && bytes[j] == bytes[i] {
            j += 1;
        }
        out.push_str(&(j - i).to_string());
        out.push(bytes[i] as char);
        i = j;
    }
    out
}

fn main() {
    let mut term = String::from("1");
    for _ in 0..49 {
        term = next_term(&term);
    }
    println!("length {}", term.len());
    for digit in ["1", "2", "3"] {
        println!("{digit} {}", term.matches(digit).count());
    }
}
