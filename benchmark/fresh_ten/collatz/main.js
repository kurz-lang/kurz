let best = 0;
let bestStart = 0;
for (let start = 1; start <= 500000; start++) {
    let n = start;
    let steps = 1;
    while (n !== 1) {
        if (n % 2 === 0) {
            n /= 2;
        } else {
            n = 3 * n + 1;
        }
        steps++;
    }
    if (steps > best) {
        best = steps;
        bestStart = start;
    }
}
console.log(`${bestStart} has ${best} steps`);
