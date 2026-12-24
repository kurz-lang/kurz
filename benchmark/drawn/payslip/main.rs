use std::collections::BTreeMap;

const BRACKETS: [(i64, i64); 5] = [(100000, 0), (300000, 10), (700000, 20), (1500000, 32), (i64::MAX, 45)];
const PENSION: i64 = 5;
const HOURS: i64 = 160;

struct Employee {
    name: String,
    department: &'static str,
    rate: i64,
    hours: i64,
    children: i64,
}

struct Payslip {
    employee: Employee,
    base: i64,
    overtime: i64,
    pension: i64,
    tax: i64,
    benefit: i64,
}

impl Payslip {
    fn new(employee: Employee) -> Self {
        let base = employee.hours.min(HOURS) * employee.rate;
        let overtime = (employee.hours - HOURS).max(0) * employee.rate * 3 / 2;
        let pension = (base + overtime) * PENSION / 100;
        let tax = tax_on(base + overtime - pension);
        let benefit = employee.children.min(3) * 5000;
        Payslip { employee, base, overtime, pension, tax, benefit }
    }

    fn gross(&self) -> i64 {
        self.base + self.overtime
    }

    fn net(&self) -> i64 {
        self.gross() - self.pension - self.tax + self.benefit
    }

    fn show(&self) {
        let person = &self.employee;
        println!("{} ({}), {} hours at {}", person.name, person.department, person.hours, money(person.rate));
        let lines = [("base pay", self.base), ("overtime", self.overtime), ("pension", -self.pension), ("tax", -self.tax), ("children", self.benefit)];
        for (label, amount) in lines {
            if amount != 0 {
                println!("  {label:<12}{}{:>12}", if amount < 0 { "-" } else { " " }, money(amount.abs()));
            }
        }
        println!("  {:<12} {:>12}", "to pay", money(self.net()));
    }
}

fn tax_on(amount: i64) -> i64 {
    let (mut tax, mut below) = (0, 0);
    for (limit, percent) in BRACKETS {
        if amount <= limit {
            return tax + (amount - below) * percent / 100;
        }
        tax += (limit - below) * percent / 100;
        below = limit;
    }
    tax
}

fn money(cents: i64) -> String {
    let digits = (cents / 100).to_string();
    let mut whole = String::new();
    for (i, digit) in digits.chars().enumerate() {
        if i > 0 && (digits.len() - i) % 3 == 0 {
            whole.push(',');
        }
        whole.push(digit);
    }
    format!("{whole}.{:02}", cents % 100)
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }

    fn pick(&mut self, items: &[&'static str]) -> &'static str {
        items[self.below(items.len() as i64) as usize]
    }
}

fn main() {
    let mut random = Random(11);
    let first = ["Ana", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal"];
    let departments = ["sales", "design", "support", "code", "cooking"];
    let mut slips: Vec<Payslip> = (1..=60000)
        .map(|i| {
            Payslip::new(Employee {
                name: format!("{} {i}", random.pick(&first)),
                department: random.pick(&departments),
                rate: 1200 + random.below(9000),
                hours: 100 + random.below(100),
                children: random.below(5),
            })
        })
        .collect();
    for slip in &slips[..3] {
        slip.show();
    }
    println!("{:<12}{:>7}{:>18}{:>16}{:>14}", "department", "people", "gross", "tax", "average net");
    let mut groups: BTreeMap<&str, Vec<&Payslip>> = BTreeMap::new();
    for slip in &slips {
        groups.entry(slip.employee.department).or_default().push(slip);
    }
    for (name, group) in &groups {
        let gross = group.iter().map(|slip| slip.gross()).sum();
        let tax = group.iter().map(|slip| slip.tax).sum();
        let net: i64 = group.iter().map(|slip| slip.net()).sum();
        println!("{name:<12}{:>7}{:>18}{:>16}{:>14}", group.len(), money(gross), money(tax), money(net / group.len() as i64));
    }
    slips.sort_by(|a, b| b.net().cmp(&a.net()).then_with(|| a.employee.name.cmp(&b.employee.name)));
    let best: Vec<String> = slips[..3].iter().map(|slip| format!("{} {}", slip.employee.name, money(slip.net()))).collect();
    println!("best paid: {}", best.join(", "));
}
