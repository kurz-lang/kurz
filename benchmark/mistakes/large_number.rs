fn main() {
    let mut x: i64 = std::env::args().count() as i64 + 9223372036854775806;
    for i in 1..2 { x += i; }
    println!("{x}");
}
