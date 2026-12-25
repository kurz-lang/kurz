const GROUP_DIGITS: usize = 4;
const GROUP_BASE: u32 = 10_000;

struct LongNumber {
    groups: Vec<u32>,
}

impl LongNumber {
    fn one() -> Self {
        Self { groups: vec![1] }
    }

    fn multiply_by(&mut self, factor: u32) {
        let mut carry = 0;
        for group in &mut self.groups {
            let value = *group * factor + carry;
            *group = value % GROUP_BASE;
            carry = value / GROUP_BASE;
        }
        while carry > 0 {
            self.groups.push(carry % GROUP_BASE);
            carry /= GROUP_BASE;
        }
    }

    fn plus(&self, other: &Self) -> Self {
        let length = self.groups.len().max(other.groups.len());
        let mut groups = Vec::with_capacity(length + 1);
        let mut carry = 0;
        for i in 0..length {
            let left = self.groups.get(i).copied().unwrap_or(0);
            let right = other.groups.get(i).copied().unwrap_or(0);
            let value = left + right + carry;
            groups.push(value % GROUP_BASE);
            carry = value / GROUP_BASE;
        }
        if carry > 0 {
            groups.push(carry);
        }
        Self { groups }
    }

    fn digit_count(&self) -> usize {
        let highest = self.groups[self.groups.len() - 1];
        (self.groups.len() - 1) * GROUP_DIGITS + highest.to_string().len()
    }

    fn to_digits(&self) -> String {
        let mut groups = self.groups.iter().rev();
        let mut digits = groups.next().map(u32::to_string).unwrap_or_default();
        for group in groups {
            digits.push_str(&format!("{group:04}"));
        }
        digits
    }
}

fn factorial(n: u32) -> LongNumber {
    let mut product = LongNumber::one();
    for factor in 2..=n {
        product.multiply_by(factor);
    }
    product
}

fn first_fibonacci_with_digits(digit_count: usize) -> (usize, LongNumber) {
    let mut previous = LongNumber::one();
    let mut current = LongNumber::one();
    let mut place = 2;
    while current.digit_count() < digit_count {
        let next = previous.plus(&current);
        previous = current;
        current = next;
        place += 1;
    }
    (place, current)
}

fn print_factorial_report() {
    let digits = factorial(3000).to_digits();
    let mut occurrences = [0; 10];
    for digit in digits.bytes() {
        occurrences[usize::from(digit - b'0')] += 1;
    }
    let digit_sum: usize = occurrences
        .iter()
        .enumerate()
        .map(|(digit, count)| digit * count)
        .sum();
    let trailing_zeros = digits.len() - digits.trim_end_matches('0').len();

    println!("{}", digits.len());
    println!("{digit_sum}");
    println!("{trailing_zeros}");
    println!("{}", &digits[..30]);
    for (digit, count) in occurrences.iter().enumerate() {
        println!("{digit}: {count}");
    }
}

fn print_fibonacci_report() {
    let (place, number) = first_fibonacci_with_digits(1000);
    let digits = number.to_digits();
    println!("{place}");
    println!("{} {}", &digits[..20], &digits[digits.len() - 20..]);
}

fn main() {
    print_factorial_report();
    print_fibonacci_report();
}
