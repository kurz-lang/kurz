function largestDivider(a, b) {
  while (b) [a, b] = [b, a % b];
  return Math.abs(a);
}

class Fraction {
  constructor(top, bottom = 1) {
    const by = largestDivider(top, bottom) * Math.sign(bottom);
    this.top = top / by || 0;
    this.bottom = bottom / by;
  }

  plus(other) {
    return new Fraction(this.top * other.bottom + other.top * this.bottom, this.bottom * other.bottom);
  }

  minus(other) {
    return new Fraction(this.top * other.bottom - other.top * this.bottom, this.bottom * other.bottom);
  }

  times(other) {
    return new Fraction(this.top * other.top, this.bottom * other.bottom);
  }

  dividedBy(other) {
    return new Fraction(this.top * other.bottom, this.bottom * other.top);
  }

  toString() {
    return this.bottom === 1 ? `${this.top}` : `${this.top}/${this.bottom}`;
  }
}

let state = 21;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

// Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
function reduce(rows) {
  let determinant = new Fraction(1);
  for (let i = 0; i < rows.length; i++) {
    const pivot = rows.findIndex((row, r) => r >= i && row[i].top);
    if (pivot < 0) return new Fraction(0);
    if (pivot !== i) {
      [rows[i], rows[pivot]] = [rows[pivot], rows[i]];
      determinant = determinant.times(new Fraction(-1));
    }
    const first = rows[i][i];
    determinant = determinant.times(first);
    rows[i] = rows[i].map((x) => x.dividedBy(first));
    for (let r = 0; r < rows.length; r++) {
      const times = rows[r][i];
      if (r !== i && times.top) rows[r] = rows[r].map((x, j) => x.minus(times.times(rows[i][j])));
    }
  }
  return determinant;
}

function solve(matrix, right) {
  const rows = matrix.map((row, i) => [...row, right[i]]);
  const determinant = reduce(rows);
  return [determinant, rows.map((row) => row.at(-1))];
}

function inverse(matrix) {
  const rows = matrix.map((row, i) => [...row, ...matrix.map((_, j) => new Fraction(i === j ? 1 : 0))]);
  const determinant = reduce(rows);
  return [determinant, rows.map((row) => row.slice(matrix.length))];
}

function multiply(a, b) {
  return a.map((row) => b[0].map((_, j) => row.reduce((sum, x, i) => sum.plus(x.times(b[i][j])), new Fraction(0))));
}

function show(matrix) {
  const width = Math.max(...matrix.flat().map((x) => `${x}`.length));
  for (const row of matrix) console.log(`  ${row.map((x) => `${x}`.padStart(width)).join(" ")}`);
}

const fractions = (numbers) => numbers.map((x) => new Fraction(x));
const numbers = (text) => text.split("/").map((row) => fractions(row.split(" ").map(Number)));

let [determinant, answer] = solve(numbers("2 1 -1/-3 -1 2/-2 1 2"), fractions([8, -11, -3]));
console.log(`determinant ${determinant}, answer ${answer.join(" ")}`);
const matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2");
const [scale, other] = inverse(matrix);
console.log(`determinant ${scale}, inverse:`);
show(other);
console.log("times the matrix:");
show(multiply(matrix, other));
console.log(`determinant ${solve(numbers("1 2/2 4"), fractions([1, 2]))[0]}`);

let total = new Fraction(0), singular = 0, largest = 0;
const four = [0, 1, 2, 3];
for (let n = 0; n < 3000; n++) {
  const made = four.map(() => four.map(() => new Fraction(below(9) - 4)));
  [determinant, answer] = solve(made, four.map(() => new Fraction(below(9))));
  if (!determinant.top) {
    singular++;
    continue;
  }
  largest = Math.max(largest, ...answer.map((x) => x.bottom));
  total = total.plus(new Fraction(Math.abs(determinant.top), determinant.bottom));
}
console.log(`${singular} without an answer, largest denominator ${largest}, determinants together ${total}`);
