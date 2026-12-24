// Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
const BASE: u64 = 10000;

type Big = Vec<u64>;

fn trim(mut parts: Big) -> Big {
    while parts.len() > 1 && parts.last() == Some(&0) {
        parts.pop();
    }
    parts
}

fn add(a: &[u64], b: &[u64]) -> Big {
    let (a, b) = if a.len() < b.len() { (b, a) } else { (a, b) };
    let mut result = Vec::with_capacity(a.len() + 1);
    let mut carry = 0;
    for (i, part) in a.iter().enumerate() {
        carry += part + b.get(i).unwrap_or(&0);
        result.push(carry % BASE);
        carry /= BASE;
    }
    if carry > 0 {
        result.push(carry);
    }
    result
}

/// a - b, where a is not smaller than b
fn subtract(a: &[u64], b: &[u64]) -> Big {
    let mut result = Vec::with_capacity(a.len());
    let mut borrow = 0;
    for (i, part) in a.iter().enumerate() {
        let less = borrow + b.get(i).unwrap_or(&0);
        borrow = u64::from(*part < less);
        result.push(part + BASE * borrow - less);
    }
    trim(result)
}

fn multiply(a: &[u64], b: &[u64]) -> Big {
    let mut result = vec![0; a.len() + b.len()];
    for (i, x) in a.iter().enumerate() {
        let mut carry = 0;
        for (j, y) in b.iter().enumerate() {
            carry += result[i + j] + x * y;
            result[i + j] = carry % BASE;
            carry /= BASE;
        }
        result[i + b.len()] = carry;
    }
    trim(result)
}

fn divide(a: &[u64], small: u64) -> Big {
    let mut result = vec![0; a.len()];
    let mut rest = 0;
    for i in (0..a.len()).rev() {
        rest = rest * BASE + a[i];
        result[i] = rest / small;
        rest %= small;
    }
    trim(result)
}

fn power(number: u64, mut times: u32) -> Big {
    let (mut result, mut a) = (vec![1], vec![number]);
    while times > 0 {
        if times % 2 == 1 {
            result = multiply(&result, &a);
        }
        a = multiply(&a, &a);
        times /= 2;
    }
    result
}

fn text(a: &[u64]) -> String {
    let (first, others) = a.split_last().unwrap();
    first.to_string() + &others.iter().rev().map(|part| format!("{part:04}")).collect::<String>()
}

fn factorial(n: u64) -> Big {
    (2..=n).fold(vec![1], |result, i| multiply(&result, &[i]))
}

fn fibonacci(n: u32) -> Big {
    let (mut a, mut b) = (vec![0], vec![1]);
    for _ in 0..n {
        let sum = add(&a, &b);
        a = std::mem::replace(&mut b, sum);
    }
    a
}

/// The arctangent of 1/x, times one
fn arctangent(x: u64, one: &[u64]) -> Big {
    let mut term = divide(one, x);
    let (mut total, mut n, mut is_minus) = (term.clone(), 1, false);
    while term != [0] {
        term = divide(&term, x * x);
        n += 2;
        is_minus = !is_minus;
        let part = divide(&term, n);
        total = if is_minus { subtract(&total, &part) } else { add(&total, &part) };
    }
    total
}

fn pi(digits: usize) -> String {
    let one = power(10, digits as u32 + 8);
    let (a, b) = (multiply(&arctangent(5, &one), &[16]), multiply(&arctangent(239, &one), &[4]));
    text(&subtract(&a, &b))[..=digits].to_string()
}

fn show(name: &str, number: &str) {
    let sum: u32 = number.bytes().map(|c| u32::from(c - b'0')).sum();
    println!("{name}: {} digits, sum {sum}, {}...{}", number.len(), &number[..20], &number[number.len() - 20..]);
}

fn main() {
    show("900!", &text(&factorial(900)));
    show("fibonacci 6000", &text(&fibonacci(6000)));
    show("7^3000", &text(&power(7, 3000)));
    show("pi", &pi(1000));
    let digits = pi(300);
    for i in (1..=300).step_by(50) {
        let parts: Vec<&str> = (i..i + 50).step_by(10).map(|k| &digits[k..k + 10]).collect();
        println!("{}", parts.join(" "));
    }
    let left = multiply(&factorial(60), &power(3, 100));
    let right = add(&subtract(&left, &fibonacci(300)), &fibonacci(300));
    println!("{} {}", if left == right { "same" } else { "different" }, text(&divide(&left, 9999)));
}
