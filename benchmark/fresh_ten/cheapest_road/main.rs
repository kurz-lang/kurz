use std::cmp::Reverse;
use std::collections::BinaryHeap;

const SIZE: usize = 700;
const CELLS: usize = SIZE * SIZE;

fn make_costs() -> Vec<i32> {
    let mut seed = 42;
    let mut costs = Vec::new();
    for _ in 0..CELLS {
        seed = (seed * 3877 + 29573) % 139968;
        costs.push(1 + seed % 9);
    }
    costs
}

fn neighbours(cell: usize) -> Vec<usize> {
    let (row, col) = (cell / SIZE, cell % SIZE);
    let mut found = Vec::with_capacity(4);
    if row > 0 {
        found.push(cell - SIZE);
    }
    if row < SIZE - 1 {
        found.push(cell + SIZE);
    }
    if col > 0 {
        found.push(cell - 1);
    }
    if col < SIZE - 1 {
        found.push(cell + 1);
    }
    found
}

fn find_road(costs: &[i32]) -> (Vec<i32>, Vec<Option<usize>>, i32) {
    let mut distance = vec![i32::MAX; CELLS];
    let mut previous = vec![None; CELLS];
    distance[0] = costs[0];
    let mut heap = BinaryHeap::from([Reverse((costs[0], 0))]);
    let mut settled = 0;
    while let Some(Reverse((dist, cell))) = heap.pop() {
        if dist > distance[cell] {
            continue;
        }
        settled += 1;
        if cell == CELLS - 1 {
            break;
        }
        for other in neighbours(cell) {
            let next = dist + costs[other];
            if next < distance[other] {
                distance[other] = next;
                previous[other] = Some(cell);
                heap.push(Reverse((next, other)));
            }
        }
    }
    (distance, previous, settled)
}

fn main() {
    let (distance, previous, settled) = find_road(&make_costs());
    let mut length = 1;
    let mut turns = 0;
    let mut last_move = 0;
    let mut cell = CELLS - 1;
    while let Some(before) = previous[cell] {
        length += 1;
        let step = cell as i32 - before as i32;
        if last_move != 0 && step != last_move {
            turns += 1;
        }
        last_move = step;
        cell = before;
    }
    println!("cost {}", distance[CELLS - 1]);
    println!("cells {length}");
    println!("turns {turns}");
    println!("settled {settled}");
}
