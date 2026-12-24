const SIZE: usize = 200;
const STEPS: usize = 500;

type Plate = Vec<Vec<f64>>;

fn step(plate: &Plate, next: &mut Plate) {
    for r in 1..SIZE - 1 {
        for c in 1..SIZE - 1 {
            next[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4.0;
        }
    }
}

fn make_plate() -> Plate {
    let mut plate = vec![vec![0.0; SIZE]; SIZE];
    plate[0].fill(100.0);
    plate
}

fn main() {
    let mut plate = make_plate();
    let mut next = make_plate();
    for _ in 0..STEPS {
        step(&plate, &mut next);
        std::mem::swap(&mut plate, &mut next);
    }
    let total: f64 = plate.iter().map(|row| row.iter().sum::<f64>()).sum();
    println!("total {total:.3}");
    for r in [1, 10, 50, 100] {
        println!("row {r}: {:.4}", plate[r][SIZE / 2]);
    }
}
