use std::cmp::Reverse;
use std::collections::BinaryHeap;

const ROWS: usize = 220;
const COLUMNS: usize = 220;
const CELLS: usize = ROWS * COLUMNS;

struct Random {
    seed: i64,
}

impl Random {
    fn next(&mut self, limit: i64) -> i64 {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Lake {
    first_cell: usize,
    cells: usize,
    water: i64,
}

struct Flood {
    levels: Vec<i64>,
    runs_to: Vec<Option<usize>>,
    order: Vec<usize>,
}

fn smooth(heights: &[i64]) -> Vec<i64> {
    (0..CELLS)
        .map(|cell| {
            let (row, column) = (cell / COLUMNS, cell % COLUMNS);
            let mut sum = 0;
            let mut count = 0;
            for r in row.saturating_sub(1)..=(row + 1).min(ROWS - 1) {
                for c in column.saturating_sub(1)..=(column + 1).min(COLUMNS - 1) {
                    sum += heights[r * COLUMNS + c];
                    count += 1;
                }
            }
            sum / count
        })
        .collect()
}

fn neighbours(cell: usize) -> impl Iterator<Item = usize> {
    let (row, column) = (cell / COLUMNS, cell % COLUMNS);
    [
        (row > 0).then(|| cell - COLUMNS),
        (row + 1 < ROWS).then_some(cell + COLUMNS),
        (column > 0).then(|| cell - 1),
        (column + 1 < COLUMNS).then_some(cell + 1),
    ]
    .into_iter()
    .flatten()
}

fn is_edge(cell: usize) -> bool {
    let (row, column) = (cell / COLUMNS, cell % COLUMNS);
    row == 0 || row == ROWS - 1 || column == 0 || column == COLUMNS - 1
}

fn flood(heights: &[i64]) -> Flood {
    let mut levels = heights.to_vec();
    let mut runs_to = vec![None; CELLS];
    let mut order = Vec::with_capacity(CELLS);
    let mut seen = vec![false; CELLS];
    let mut queue = BinaryHeap::new();
    let mut queued = 0;

    for cell in (0..CELLS).filter(|&cell| is_edge(cell)) {
        seen[cell] = true;
        queue.push(Reverse((levels[cell], queued, cell)));
        queued += 1;
    }
    while let Some(Reverse((level, _, cell))) = queue.pop() {
        order.push(cell);
        for neighbour in neighbours(cell) {
            if seen[neighbour] {
                continue;
            }
            seen[neighbour] = true;
            levels[neighbour] = heights[neighbour].max(level);
            runs_to[neighbour] = Some(cell);
            queue.push(Reverse((levels[neighbour], queued, neighbour)));
            queued += 1;
        }
    }
    Flood {
        levels,
        runs_to,
        order,
    }
}

fn find_lakes(depths: &[i64]) -> Vec<Lake> {
    let mut lakes = Vec::new();
    let mut seen = vec![false; CELLS];
    for first_cell in 0..CELLS {
        if seen[first_cell] || depths[first_cell] == 0 {
            continue;
        }
        let mut lake = Lake {
            first_cell,
            cells: 0,
            water: 0,
        };
        seen[first_cell] = true;
        let mut pending = vec![first_cell];
        while let Some(cell) = pending.pop() {
            lake.cells += 1;
            lake.water += depths[cell];
            for neighbour in neighbours(cell) {
                if depths[neighbour] > 0 && !seen[neighbour] {
                    seen[neighbour] = true;
                    pending.push(neighbour);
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

    let flood = flood(&heights);
    let depths: Vec<i64> = flood
        .levels
        .iter()
        .zip(&heights)
        .map(|(level, height)| level - height)
        .collect();

    let mut areas = vec![1; CELLS];
    let mut lengths = vec![0; CELLS];
    for &cell in flood.order.iter().rev() {
        if let Some(target) = flood.runs_to[cell] {
            areas[target] += areas[cell];
            lengths[target] = lengths[target].max(lengths[cell] + 1);
        }
    }

    let lowest = heights.iter().min().expect("the landscape has cells");
    let highest = heights.iter().max().expect("the landscape has cells");
    println!("lowest {lowest} highest {highest}");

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
            lake.first_cell / COLUMNS,
            lake.first_cell % COLUMNS,
            lake.cells,
            lake.water
        );
    }

    let mut mouths: Vec<usize> = (0..CELLS).filter(|&cell| is_edge(cell)).collect();
    mouths.sort_by_key(|&cell| Reverse(areas[cell]));
    for &cell in mouths.iter().take(4) {
        println!(
            "river to {} {}: area {}, length {}",
            cell / COLUMNS,
            cell % COLUMNS,
            areas[cell],
            lengths[cell]
        );
    }

    for row in 70..90 {
        let line: String = (70..120)
            .map(|column| row * COLUMNS + column)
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
