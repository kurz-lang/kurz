use std::cmp::Reverse;
use std::collections::BinaryHeap;

const SIZE: usize = 220;
const CELLS: usize = SIZE * SIZE;

struct Random {
    seed: i64,
}

impl Random {
    fn next(&mut self, limit: i64) -> i64 {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Flood {
    levels: Vec<i64>,
    runs_to: Vec<Option<usize>>,
    order: Vec<usize>,
}

struct Lake {
    first_cell: usize,
    cells: usize,
    water: i64,
}

fn smooth(heights: &[i64]) -> Vec<i64> {
    (0..CELLS)
        .map(|cell| {
            let (row, column) = (cell / SIZE, cell % SIZE);
            let mut sum = 0;
            let mut count = 0;
            for r in row.saturating_sub(1)..=(row + 1).min(SIZE - 1) {
                for c in column.saturating_sub(1)..=(column + 1).min(SIZE - 1) {
                    sum += heights[r * SIZE + c];
                    count += 1;
                }
            }
            sum / count
        })
        .collect()
}

fn neighbours(cell: usize) -> impl Iterator<Item = usize> {
    let (row, column) = (cell / SIZE, cell % SIZE);
    [
        (row > 0).then(|| cell - SIZE),
        (row + 1 < SIZE).then_some(cell + SIZE),
        (column > 0).then(|| cell - 1),
        (column + 1 < SIZE).then_some(cell + 1),
    ]
    .into_iter()
    .flatten()
}

fn is_edge(cell: usize) -> bool {
    let (row, column) = (cell / SIZE, cell % SIZE);
    row == 0 || column == 0 || row == SIZE - 1 || column == SIZE - 1
}

fn flood(heights: &[i64]) -> Flood {
    let mut levels = heights.to_vec();
    let mut runs_to = vec![None; CELLS];
    let mut order: Vec<usize> = (0..CELLS).filter(|&cell| is_edge(cell)).collect();
    let mut queued = vec![false; CELLS];
    let mut queue = BinaryHeap::new();
    for (number, &cell) in order.iter().enumerate() {
        queued[cell] = true;
        queue.push(Reverse((levels[cell], number, cell)));
    }
    while let Some(Reverse((level, _, cell))) = queue.pop() {
        for neighbour in neighbours(cell) {
            if queued[neighbour] {
                continue;
            }
            queued[neighbour] = true;
            levels[neighbour] = heights[neighbour].max(level);
            runs_to[neighbour] = Some(cell);
            queue.push(Reverse((levels[neighbour], order.len(), neighbour)));
            order.push(neighbour);
        }
    }
    Flood {
        levels,
        runs_to,
        order,
    }
}

fn find_lakes(depths: &[i64]) -> Vec<Lake> {
    let mut seen = vec![false; CELLS];
    let mut lakes = Vec::new();
    for first_cell in 0..CELLS {
        if depths[first_cell] == 0 || seen[first_cell] {
            continue;
        }
        let mut lake = Lake {
            first_cell,
            cells: 0,
            water: 0,
        };
        seen[first_cell] = true;
        let mut stack = vec![first_cell];
        while let Some(cell) = stack.pop() {
            lake.cells += 1;
            lake.water += depths[cell];
            for neighbour in neighbours(cell) {
                if depths[neighbour] > 0 && !seen[neighbour] {
                    seen[neighbour] = true;
                    stack.push(neighbour);
                }
            }
        }
        lakes.push(lake);
    }
    lakes
}

fn main() {
    let mut random = Random { seed: 42 };
    let mut heights: Vec<i64> = (0..CELLS).map(|_| random.next(10000)).collect();
    for _ in 0..3 {
        heights = smooth(&heights);
    }
    let lowest = heights.iter().min().expect("there are cells");
    let highest = heights.iter().max().expect("there are cells");
    println!("lowest {lowest} highest {highest}");

    let Flood {
        levels,
        runs_to,
        order,
    } = flood(&heights);
    let depths: Vec<i64> = levels.iter().zip(&heights).map(|(l, h)| l - h).collect();

    let mut lakes = find_lakes(&depths);
    println!(
        "lakes: {} cells: {} water: {}",
        lakes.len(),
        lakes.iter().map(|lake| lake.cells).sum::<usize>(),
        lakes.iter().map(|lake| lake.water).sum::<i64>()
    );
    lakes.sort_by_key(|lake| Reverse(lake.water));
    for lake in lakes.iter().take(4) {
        println!(
            "lake at {} {}: {} cells, water {}",
            lake.first_cell / SIZE,
            lake.first_cell % SIZE,
            lake.cells,
            lake.water
        );
    }

    let mut areas = vec![1_usize; CELLS];
    let mut lengths = vec![0_usize; CELLS];
    for &cell in order.iter().rev() {
        if let Some(target) = runs_to[cell] {
            areas[target] += areas[cell];
            lengths[target] = lengths[target].max(lengths[cell] + 1);
        }
    }
    let mut mouths: Vec<usize> = (0..CELLS).filter(|&cell| is_edge(cell)).collect();
    mouths.sort_by_key(|&cell| Reverse(areas[cell]));
    for &cell in mouths.iter().take(4) {
        println!(
            "river to {} {}: area {}, length {}",
            cell / SIZE,
            cell % SIZE,
            areas[cell],
            lengths[cell]
        );
    }

    for row in 70..90 {
        let line: String = (70..120)
            .map(|column| row * SIZE + column)
            .map(|cell| match areas[cell] {
                _ if depths[cell] > 0 => '~',
                100.. => '#',
                10.. => '+',
                _ => '.',
            })
            .collect();
        println!("{line}");
    }
}
