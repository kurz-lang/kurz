fn main() {
    let mut best = 0;
    let mut best_start = 0;
    for start in 1..=500000 {
        let mut n: i64 = start;
        let mut steps = 1;
        while n != 1 {
            if n % 2 == 0 {
                n /= 2;
            } else {
                n = 3 * n + 1;
            }
            steps += 1;
        }
        if steps > best {
            best = steps;
            best_start = start;
        }
    }
    println!("{best_start} has {best} steps");
}
