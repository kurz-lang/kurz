const GROUP_SIZE: u32 = 10_000;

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
            *group = product % GROUP_SIZE;
            carry = product / GROUP_SIZE;
        }
        while carry > 0 {
            self.groups.push(carry % GROUP_SIZE);
            carry /= GROUP_SIZE;
        }
    }

    fn add(&mut self, other: &Self) {
        if self.groups.len() < other.groups.len() {
            self.groups.resize(other.groups.len(), 0);
        }
        let mut carry = 0;
        for (i, group) in self.groups.iter_mut().enumerate() {
            let sum = *group + other.groups.get(i).unwrap_or(&0) + carry;
            *group = sum % GROUP_SIZE;
            carry = sum / GROUP_SIZE;
        }
        if carry > 0 {
            self.groups.push(carry);
        }
    }

    fn digit_count(&self) -> usize {
        let highest = self.groups[self.groups.len() - 1];
        (self.groups.len() - 1) * 4 + highest.to_string().len()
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
        product.multiply(factor);
    }
    product
}

fn first_fibonacci_with_digits(digit_count: usize) -> (usize, LongNumber) {
    let mut previous = LongNumber::one();
    let mut current = LongNumber::one();
    let mut place = 2;
    while current.digit_count() < digit_count {
        previous.add(&current);
        std::mem::swap(&mut previous, &mut current);
        place += 1;
    }
    (place, current)
}

fn main() {
    let digits = factorial(3000).to_digits();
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

    let (place, fibonacci) = first_fibonacci_with_digits(1000);
    let digits = fibonacci.to_digits();
    println!("{place}");
    println!("{} {}", &digits[..20], &digits[digits.len() - 20..]);
}
