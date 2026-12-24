// Solves sudokus: always tries the empty cell with the fewest possible digits
const fs = require("fs");

const table = () => Array.from({ length: 9 }, () => Array(10).fill(false));
const place = (cell) => {
  const [row, column] = [Math.floor(cell / 9), cell % 9];
  return [row, column, Math.floor(row / 3) * 3 + Math.floor(column / 3)];
};

class Sudoku {
  constructor(text) {
    this.cells = Array(81).fill(0);
    [this.rows, this.columns, this.boxes] = [table(), table(), table()];
    this.tries = 0;
    [...text].forEach((c, cell) => {
      if (c !== "0") this.put(cell, Number(c), true);
    });
  }

  put(cell, digit, isThere) {
    const [row, column, box] = place(cell);
    this.cells[cell] = isThere ? digit : 0;
    this.rows[row][digit] = this.columns[column][digit] = this.boxes[box][digit] = isThere;
  }

  possible(cell) {
    const [row, column, box] = place(cell);
    const [inRow, inColumn, inBox] = [this.rows[row], this.columns[column], this.boxes[box]];
    const digits = [];
    for (let d = 1; d <= 9; d++) if (!(inRow[d] || inColumn[d] || inBox[d])) digits.push(d);
    return digits;
  }

  // How many solutions there are, but at most 2
  solve() {
    let [bestCell, best] = [-1, []];
    for (let cell = 0; cell < 81; cell++) {
      if (this.cells[cell] !== 0) continue;
      const digits = this.possible(cell);
      if (bestCell < 0 || digits.length < best.length) {
        [bestCell, best] = [cell, digits];
        if (digits.length < 2) break;
      }
    }
    if (bestCell < 0) {
      this.solution = this.cells.join("");
      return 1;
    }
    let found = 0;
    for (const digit of best) {
      this.tries++;
      this.put(bestCell, digit, true);
      found += this.solve();
      this.put(bestCell, digit, false);
      if (found > 1) break;
    }
    return found;
  }
}

let total = 0;
fs.readFileSync(process.argv[2], "utf8").trim().split("\n").forEach((line, i) => {
  const sudoku = new Sudoku(line);
  const found = sudoku.solve();
  total += sudoku.tries;
  if (i === 0) {
    for (let row = 0; row < 9; row++) {
      if (row === 3 || row === 6) console.log("------+-------+------");
      const digits = [...sudoku.solution.slice(row * 9, row * 9 + 9)];
      console.log([0, 3, 6].map((k) => digits.slice(k, k + 3).join(" ")).join(" | "));
    }
  }
  const result = found === 1 ? "one solution" : "more solutions";
  console.log(`${String(i + 1).padStart(2)} ${sudoku.solution} ${result}, ${sudoku.tries} tries`);
});
console.log(`${total} tries`);
