use std::fmt;
use std::iter::Sum;
use std::ops::{Div, Mul, Neg, Sub};

#[derive(Clone, Copy)]
struct Fraction {
    top: i64,
    bottom: i64,
}

type Matrix = Vec<Vec<Fraction>>;

fn largest_divider(a: i64, b: i64) -> i64 {
    if b == 0 { a.abs() } else { largest_divider(b, a % b) }
}

impl Fraction {
    fn new(top: i64, bottom: i64) -> Self {
        let by = largest_divider(top, bottom) * bottom.signum();
        Fraction { top: top / by, bottom: bottom / by }
    }

    fn whole(top: i64) -> Self {
        Fraction { top, bottom: 1 }
    }
}

impl Sub for Fraction {
    type Output = Self;
    fn sub(self, other: Self) -> Self {
        Fraction::new(self.top * other.bottom - other.top * self.bottom, self.bottom * other.bottom)
    }
}

impl Mul for Fraction {
    type Output = Self;
    fn mul(self, other: Self) -> Self {
        Fraction::new(self.top * other.top, self.bottom * other.bottom)
    }
}

impl Div for Fraction {
    type Output = Self;
    fn div(self, other: Self) -> Self {
        Fraction::new(self.top * other.bottom, self.bottom * other.top)
    }
}

impl Neg for Fraction {
    type Output = Self;
    fn neg(self) -> Self {
        Fraction { top: -self.top, ..self }
    }
}

impl Sum for Fraction {
    fn sum<I: Iterator<Item = Self>>(numbers: I) -> Self {
        numbers.fold(Fraction::whole(0), |a, b| Fraction::new(a.top * b.bottom + b.top * a.bottom, a.bottom * b.bottom))
    }
}

impl fmt::Display for Fraction {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        if self.bottom == 1 { f.pad(&self.top.to_string()) } else { f.pad(&format!("{}/{}", self.top, self.bottom)) }
    }
}

struct Random(i64);

impl Random {
    fn below(&mut self, limit: i64) -> i64 {
        self.0 = self.0 * 48271 % 2147483647;
        self.0 % limit
    }
}

// Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
fn reduce(rows: &mut Matrix) -> Fraction {
    let mut determinant = Fraction::whole(1);
    for i in 0..rows.len() {
        let Some(pivot) = (i..rows.len()).find(|&r| rows[r][i].top != 0) else {
            return Fraction::whole(0);
        };
        if pivot != i {
            rows.swap(i, pivot);
            determinant = -determinant;
        }
        let first = rows[i][i];
        determinant = determinant * first;
        let row: Vec<Fraction> = rows[i].iter().map(|&x| x / first).collect();
        for (r, other) in rows.iter_mut().enumerate() {
            let times = other[i];
            if r != i && times.top != 0 {
                for (x, &y) in other.iter_mut().zip(&row) {
                    *x = *x - times * y;
                }
            }
        }
        rows[i] = row;
    }
    determinant
}

fn solve(mut rows: Matrix, right: &[Fraction]) -> (Fraction, Vec<Fraction>) {
    for (row, &value) in rows.iter_mut().zip(right) {
        row.push(value);
    }
    let determinant = reduce(&mut rows);
    (determinant, rows.iter().map(|row| row[row.len() - 1]).collect())
}

fn inverse(matrix: &Matrix) -> (Fraction, Matrix) {
    let size = matrix.len();
    let mut rows = matrix.clone();
    for (i, row) in rows.iter_mut().enumerate() {
        row.extend((0..size).map(|j| Fraction::whole((i == j) as i64)));
    }
    let determinant = reduce(&mut rows);
    (determinant, rows.iter().map(|row| row[size..].to_vec()).collect())
}

fn multiply(a: &Matrix, b: &Matrix) -> Matrix {
    let cell = |row: &[Fraction], j: usize| row.iter().zip(b).map(|(&x, other)| x * other[j]).sum();
    a.iter().map(|row| (0..b[0].len()).map(|j| cell(row, j)).collect()).collect()
}

fn join(numbers: &[Fraction], width: usize) -> String {
    let numbers: Vec<String> = numbers.iter().map(|x| format!("{x:>width$}")).collect();
    numbers.join(" ")
}

fn show(matrix: &Matrix) {
    let width = matrix.iter().flatten().map(|x| x.to_string().len()).max().unwrap_or(0);
    for row in matrix {
        println!("  {}", join(row, width));
    }
}

fn fractions(numbers: &[i64]) -> Vec<Fraction> {
    numbers.iter().map(|&x| Fraction::whole(x)).collect()
}

fn numbers(text: &str) -> Matrix {
    text.split('/').map(|row| row.split(' ').map(|x| Fraction::whole(x.parse().unwrap())).collect()).collect()
}

fn main() {
    let (determinant, answer) = solve(numbers("2 1 -1/-3 -1 2/-2 1 2"), &fractions(&[8, -11, -3]));
    println!("determinant {determinant}, answer {}", join(&answer, 0));
    let matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2");
    let (determinant, other) = inverse(&matrix);
    println!("determinant {determinant}, inverse:");
    show(&other);
    println!("times the matrix:");
    show(&multiply(&matrix, &other));
    println!("determinant {}", solve(numbers("1 2/2 4"), &fractions(&[1, 2])).0);

    let mut random = Random(21);
    let mut total = Vec::new();
    let (mut singular, mut largest) = (0, 0);
    for _ in 0..3000 {
        let matrix = (0..4).map(|_| (0..4).map(|_| Fraction::whole(random.below(9) - 4)).collect()).collect();
        let right: Vec<Fraction> = (0..4).map(|_| Fraction::whole(random.below(9))).collect();
        let (determinant, answer) = solve(matrix, &right);
        if determinant.top == 0 {
            singular += 1;
            continue;
        }
        largest = answer.iter().map(|x| x.bottom).fold(largest, i64::max);
        total.push(Fraction { top: determinant.top.abs(), ..determinant });
    }
    let total: Fraction = total.into_iter().sum();
    println!("{singular} without an answer, largest denominator {largest}, determinants together {total}");
}
