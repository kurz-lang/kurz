const SIZE = 700;
const CELLS = SIZE * SIZE;

class Heap {
    items = [];

    push(item) {
        const items = this.items;
        let i = items.length;
        items.push(item);
        while (i > 0) {
            const parent = (i - 1) >> 1;
            if (items[parent] <= item) break;
            items[i] = items[parent];
            i = parent;
        }
        items[i] = item;
    }

    pop() {
        const items = this.items;
        const top = items[0];
        const last = items.pop();
        if (items.length === 0) return top;
        let i = 0;
        while (2 * i + 1 < items.length) {
            let child = 2 * i + 1;
            if (child + 1 < items.length && items[child + 1] < items[child]) child++;
            if (items[child] >= last) break;
            items[i] = items[child];
            i = child;
        }
        items[i] = last;
        return top;
    }
}

function makeCosts() {
    let seed = 42;
    const costs = [];
    for (let i = 0; i < CELLS; i++) {
        seed = (seed * 3877 + 29573) % 139968;
        costs.push(1 + seed % 9);
    }
    return costs;
}

function neighbours(cell) {
    const row = Math.floor(cell / SIZE);
    const col = cell % SIZE;
    const found = [];
    if (row > 0) found.push(cell - SIZE);
    if (row < SIZE - 1) found.push(cell + SIZE);
    if (col > 0) found.push(cell - 1);
    if (col < SIZE - 1) found.push(cell + 1);
    return found;
}

function findRoad(costs) {
    const distance = Array(CELLS).fill(-1);
    const previous = Array(CELLS).fill(-1);
    distance[0] = costs[0];
    const heap = new Heap();
    heap.push(costs[0] * CELLS);
    let settled = 0;
    while (heap.items.length > 0) {
        const key = heap.pop();
        const dist = Math.floor(key / CELLS);
        const cell = key % CELLS;
        if (dist > distance[cell]) continue;
        settled++;
        if (cell === CELLS - 1) break;
        for (const other of neighbours(cell)) {
            const next = dist + costs[other];
            if (distance[other] === -1 || next < distance[other]) {
                distance[other] = next;
                previous[other] = cell;
                heap.push(next * CELLS + other);
            }
        }
    }
    return { distance, previous, settled };
}

const { distance, previous, settled } = findRoad(makeCosts());
let length = 0;
let turns = 0;
let lastMove = 0;
let cell = CELLS - 1;
while (cell !== -1) {
    length++;
    if (previous[cell] !== -1) {
        const move = cell - previous[cell];
        if (lastMove !== 0 && move !== lastMove) turns++;
        lastMove = move;
    }
    cell = previous[cell];
}
console.log("cost", distance[CELLS - 1]);
console.log("cells", length);
console.log("turns", turns);
console.log("settled", settled);
