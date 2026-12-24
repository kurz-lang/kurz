const WIDTH = 600, HEIGHT = 400, LIMIT = 200;

function escapeTime(cx, cy) {
    let x = 0, y = 0;
    for (let i = 0; i < LIMIT; i++) {
        const x2 = x * x;
        const y2 = y * y;
        if (x2 + y2 > 4) return i;
        y = 2 * x * y + cy;
        x = x2 - y2 + cx;
    }
    return LIMIT;
}

let inside = 0;
let total = 0;
for (let row = 0; row < HEIGHT; row++) {
    for (let col = 0; col < WIDTH; col++) {
        const n = escapeTime(col * 3 / WIDTH - 2, row * 2 / HEIGHT - 1);
        total += n;
        if (n === LIMIT) inside++;
    }
}
console.log(`inside ${inside}, total ${total}`);
