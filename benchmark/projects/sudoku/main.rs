// Solves sudokus: always tries the empty cell with the fewest possible digits
type Table = [[bool; 10]; 9];

struct Sudoku {
    cells: [usize; 81],
    rows: Table,
    columns: Table,
    boxes: Table,
    tries: u32,
    solution: String,
}

impl Sudoku {
    fn new(text: &str) -> Sudoku {
        let empty = [[false; 10]; 9];
        let mut sudoku = Sudoku { cells: [0; 81], rows: empty, columns: empty, boxes: empty, tries: 0, solution: String::new() };
        for (cell, c) in text.chars().enumerate() {
            if c != '0' {
                sudoku.put(cell, c.to_digit(10).unwrap() as usize, true);
            }
        }
        sudoku
    }

    fn put(&mut self, cell: usize, digit: usize, is_there: bool) {
        let (row, column) = (cell / 9, cell % 9);
        self.cells[cell] = if is_there { digit } else { 0 };
        self.rows[row][digit] = is_there;
        self.columns[column][digit] = is_there;
        self.boxes[row / 3 * 3 + column / 3][digit] = is_there;
    }

    fn possible(&self, cell: usize) -> Vec<usize> {
        let (row, column) = (cell / 9, cell % 9);
        let (in_row, in_column, in_box) = (&self.rows[row], &self.columns[column], &self.boxes[row / 3 * 3 + column / 3]);
        (1..10).filter(|&d| !(in_row[d] || in_column[d] || in_box[d])).collect()
    }

    /// How many solutions there are, but at most 2
    fn solve(&mut self) -> u32 {
        let mut best: Option<(usize, Vec<usize>)> = None;
        for cell in 0..81 {
            if self.cells[cell] == 0 {
                let digits = self.possible(cell);
                if best.as_ref().is_none_or(|(_, least)| digits.len() < least.len()) {
                    let is_enough = digits.len() < 2;
                    best = Some((cell, digits));
                    if is_enough {
                        break;
                    }
                }
            }
        }
        let Some((cell, digits)) = best else {
            self.solution = self.cells.iter().map(usize::to_string).collect();
            return 1;
        };
        let mut found = 0;
        for digit in digits {
            self.tries += 1;
            self.put(cell, digit, true);
            found += self.solve();
            self.put(cell, digit, false);
            if found > 1 {
                break;
            }
        }
        found
    }
}

fn main() {
    let puzzles = std::fs::read_to_string(std::env::args().nth(1).unwrap()).unwrap();
    let mut total = 0;
    for (i, line) in puzzles.lines().enumerate() {
        let mut sudoku = Sudoku::new(line);
        let found = sudoku.solve();
        total += sudoku.tries;
        if i == 0 {
            for row in 0..9 {
                if row == 3 || row == 6 {
                    println!("------+-------+------");
                }
                let digits: Vec<&str> = (row * 9..row * 9 + 9).map(|k| &sudoku.solution[k..k + 1]).collect();
                let parts: Vec<String> = digits.chunks(3).map(|three| three.join(" ")).collect();
                println!("{}", parts.join(" | "));
            }
        }
        let result = if found == 1 { "one solution" } else { "more solutions" };
        println!("{:>2} {} {result}, {} tries", i + 1, sudoku.solution, sudoku.tries);
    }
    println!("{total} tries");
}
