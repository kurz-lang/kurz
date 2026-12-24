const WIDTH: i32 = 600;
const HEIGHT: i32 = 400;
const LIMIT: i32 = 200;

fn escape_time(cx: f64, cy: f64) -> i32 {
    let (mut x, mut y) = (0.0, 0.0);
    for i in 0..LIMIT {
        let x2 = x * x;
        let y2 = y * y;
        if x2 + y2 > 4.0 {
            return i;
        }
        y = 2.0 * x * y + cy;
        x = x2 - y2 + cx;
    }
    LIMIT
}

fn main() {
    let mut inside = 0;
    let mut total = 0;
    for row in 0..HEIGHT {
        for col in 0..WIDTH {
            let cx = col as f64 * 3.0 / WIDTH as f64 - 2.0;
            let cy = row as f64 * 2.0 / HEIGHT as f64 - 1.0;
            let n = escape_time(cx, cy);
            total += n;
            if n == LIMIT {
                inside += 1;
            }
        }
    }
    println!("inside {inside}, total {total}");
}
