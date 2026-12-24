const SIZE = 200, STEPS = 500;

function step(plate, next) {
    for (let r = 1; r < SIZE - 1; r++) {
        for (let c = 1; c < SIZE - 1; c++) {
            next[r][c] = (plate[r - 1][c] + plate[r + 1][c] + plate[r][c - 1] + plate[r][c + 1]) / 4;
        }
    }
}

function makePlate() {
    const plate = Array.from({ length: SIZE }, () => Array(SIZE).fill(0));
    plate[0].fill(100);
    return plate;
}

let plate = makePlate();
let next = makePlate();
for (let i = 0; i < STEPS; i++) {
    step(plate, next);
    [plate, next] = [next, plate];
}
const total = plate.map(row => row.reduce((a, b) => a + b, 0)).reduce((a, b) => a + b, 0);
console.log(`total ${total.toFixed(3)}`);
for (const r of [1, 10, 50, 100]) {
    console.log(`row ${r}: ${plate[r][SIZE / 2].toFixed(4)}`);
}
