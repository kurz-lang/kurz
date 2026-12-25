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
    targets: Vec<Option<usize>>,
    order: Vec<usize>,
}

struct Lake {
    first_cell: usize,
    cells: usize,
    water: i64,
}

fn is_edge(cell: usize) -> bool {
    let (row, column) = (cell / SIZE, cell % SIZE);
    row == 0 || row == SIZE - 1 || column == 0 || column == SIZE - 1
}

fn neighbours(cell: usize) -> impl Iterator<Item = usize> {
    let (row, column) = (cell / SIZE, cell % SIZE);
    [
        (row > 0).then(|| cell - SIZE),
        (row < SIZE - 1).then(|| cell + SIZE),
        (column > 0).then(|| cell - 1),
        (column < SIZE - 1).then(|| cell + 1),
    ]
    .into_iter()
    .flatten()
}

fn smooth(heights: &[i64]) -> Vec<i64> {
    (0..CELLS)
        .map(|cell| {
            let (row, column) = (cell / SIZE, cell % SIZE);
            let mut sum = 0;
            let mut count = 0;
            for near_row in row.saturating_sub(1)..=(row + 1).min(SIZE - 1) {
                for near_column in column.saturating_sub(1)..=(column + 1).min(SIZE - 1) {
                    sum += heights[near_row * SIZE + near_column];
                    count += 1;
                }
            }
            sum / count
        })
        .collect()
}

fn flood(heights: &[i64]) -> Flood {
    let mut levels = heights.to_vec();
    let mut targets = vec![None; CELLS];
    let mut order = Vec::with_capacity(CELLS);
    let mut queued = vec![false; CELLS];
    let mut queue = BinaryHeap::new();
    let mut entries = 0;

    for cell in (0..CELLS).filter(|&cell| is_edge(cell)) {
        queued[cell] = true;
        queue.push(Reverse((heights[cell], entries, cell)));
        entries += 1;
    }
    while let Some(Reverse((level, _, cell))) = queue.pop() {
        order.push(cell);
        for neighbour in neighbours(cell) {
            if queued[neighbour] {
                continue;
            }
            queued[neighbour] = true;
            levels[neighbour] = heights[neighbour].max(level);
            targets[neighbour] = Some(cell);
            queue.push(Reverse((levels[neighbour], entries, neighbour)));
            entries += 1;
        }
    }
    Flood {
        levels,
        targets,
        order,
    }
}

fn find_lakes(depths: &[i64]) -> Vec<Lake> {
    let mut seen = vec![false; CELLS];
    let mut lakes = Vec::new();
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
        let mut stack = vec![first_cell];
        while let Some(cell) = stack.pop() {
            lake.cells += 1;
            lake.water += depths[cell];
            for neighbour in neighbours(cell) {
                if !seen[neighbour] && depths[neighbour] > 0 {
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
    let lowest = heights.iter().min().expect("the landscape has cells");
    let highest = heights.iter().max().expect("the landscape has cells");
    println!("lowest {lowest} highest {highest}");

    let flood = flood(&heights);
    let depths: Vec<i64> = flood
        .levels
        .iter()
        .zip(&heights)
        .map(|(level, height)| level - height)
        .collect();

    let mut areas = vec![1usize; CELLS];
    let mut lengths = vec![0usize; CELLS];
    for &cell in flood.order.iter().rev() {
        if let Some(target) = flood.targets[cell] {
            areas[target] += areas[cell];
            lengths[target] = lengths[target].max(lengths[cell] + 1);
        }
    }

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
