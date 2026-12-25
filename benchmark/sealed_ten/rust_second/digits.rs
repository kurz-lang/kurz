const BASE: u32 = 10_000;
const GROUP_DIGITS: usize = 4;

struct LongNumber {
    groups: Vec<u32>,
}

impl LongNumber {
    fn one() -> Self {
        Self { groups: vec![1] }
    }

    fn multiply(&mut self, factor: u32) {
        let mut carry = 0;
        for group in &mut self.groups {
            let product = *group * factor + carry;
            *group = product % BASE;
            carry = product / BASE;
        }
        while carry > 0 {
            self.groups.push(carry % BASE);
            carry /= BASE;
        }
    }

    fn add(&mut self, other: &LongNumber) {
        if self.groups.len() < other.groups.len() {
            self.groups.resize(other.groups.len(), 0);
        }
        let mut carry = 0;
        for (i, group) in self.groups.iter_mut().enumerate() {
            let sum = *group + other.groups.get(i).copied().unwrap_or(0) + carry;
            *group = sum % BASE;
            carry = sum / BASE;
        }
        if carry > 0 {
            self.groups.push(carry);
        }
    }

    fn digit_count(&self) -> usize {
        let highest = self.groups[self.groups.len() - 1];
        (self.groups.len() - 1) * GROUP_DIGITS + highest.to_string().len()
    }

    fn to_digits(&self) -> String {
        let (highest, rest) = self.groups.split_last().expect("a number has groups");
        let mut digits = highest.to_string();
        for group in rest.iter().rev() {
            digits.push_str(&format!("{group:04}"));
        }
        digits
    }
}

fn print_factorial(n: u32) {
    let mut factorial = LongNumber::one();
    for factor in 2..=n {
        factorial.multiply(factor);
    }

    let digits = factorial.to_digits();
    let mut counts = [0; 10];
    for digit in digits.bytes() {
        counts[usize::from(digit - b'0')] += 1;
    }
    let digit_sum: usize = counts.iter().enumerate().map(|(digit, count)| digit * count).sum();
    let trailing_zeros = digits.len() - digits.trim_end_matches('0').len();

    println!("{}", digits.len());
    println!("{digit_sum}");
    println!("{trailing_zeros}");
    println!("{}", &digits[..30]);
    for (digit, count) in counts.iter().enumerate() {
        println!("{digit}: {count}");
    }
}

fn print_first_fibonacci_with(digit_count: usize) {
    let mut previous = LongNumber::one();
    let mut current = LongNumber::one();
    let mut place = 2;
    while current.digit_count() < digit_count {
        previous.add(&current);
        std::mem::swap(&mut previous, &mut current);
        place += 1;
    }

    let digits = current.to_digits();
    println!("{place}");
    println!("{} {}", &digits[..20], &digits[digits.len() - 20..]);
}

fn main() {
    print_factorial(3000);
    print_first_fibonacci_with(1000);
}
