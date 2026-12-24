const ROWS = 200;
const COLUMNS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

class Cell {
    state = "new";
    value = 0;

    constructor(formula) {
        this.formula = formula;
    }
}

class Sheet {
    cells = new Map();

    set(name, formula) {
        this.cells.set(name, new Cell(formula));
    }

    clear() {
        for (const cell of this.cells.values()) cell.state = "new";
    }

    get(name) {
        const cell = this.cells.get(name);
        if (cell.state === "new") {
            cell.state = "busy";
            const parser = new Parser(this, cell.formula);
            cell.value = parser.sum();
            cell.state = parser.bad ? "bad" : "done";
        } else if (cell.state === "busy") {
            cell.state = "bad";
        }
        return cell;
    }
}

class Parser {
    pos = 0;
    bad = false;

    constructor(sheet, text) {
        this.sheet = sheet;
        this.text = text;
    }

    peek() {
        return this.text[this.pos] ?? "";
    }

    sum() {
        let total = this.product();
        while (this.peek() === "+" || this.peek() === "-") {
            const sign = this.peek();
            this.pos++;
            const value = this.product();
            total = sign === "+" ? total + value : total - value;
        }
        return total;
    }

    product() {
        let total = this.atom();
        while (this.peek() === "*") {
            this.pos++;
            total *= this.atom();
        }
        return total;
    }

    atom() {
        if (this.peek() === "(") {
            this.pos++;
            const value = this.sum();
            this.pos++;
            return value;
        }
        const word = this.word();
        if (word[0] <= "9") return Number(word);
        if (this.peek() === "(") {
            this.pos++;
            return this.call(word);
        }
        return this.read(word);
    }

    word() {
        const start = this.pos;
        while (/[A-Z0-9]/.test(this.peek())) this.pos++;
        return this.text.slice(start, this.pos);
    }

    read(name) {
        const cell = this.sheet.get(name);
        if (cell.state === "bad") this.bad = true;
        return cell.value;
    }

    call(name) {
        const first = this.word();
        this.pos++;
        const last = this.word();
        this.pos++;
        const values = [];
        for (let column = COLUMNS.indexOf(first[0]); column <= COLUMNS.indexOf(last[0]); column++) {
            for (let row = Number(first.slice(1)); row <= Number(last.slice(1)); row++) {
                values.push(this.read(`${COLUMNS[column]}${row}`));
            }
        }
        if (name === "SUM") return values.reduce((a, b) => a + b, 0);
        if (name === "MAX") return Math.max(...values);
        return Math.min(...values);
    }
}

function makeFormula(column, row) {
    if (column === 0) return String(row * 37 % 101);
    const before = COLUMNS[column - 1];
    const kind = (column + row) % 4;
    if (kind === 0 && row > 1) return `${before}${row}+${before}${row - 1}`;
    if (kind === 1) return `MAX(A${row}:${before}${row})-MIN(A${row}:${before}${row})+${column}`;
    if (kind === 2) return `SUM(A1:A${row})-${before}${row}`;
    return `(${before}${row}+3)*2-A${row}`;
}

const sheet = new Sheet();
for (let column = 0; column < 26; column++) {
    for (let row = 1; row <= ROWS; row++) {
        sheet.set(`${COLUMNS[column]}${row}`, makeFormula(column, row));
    }
}
sheet.set("X9", "Y9+1");
sheet.set("Y9", "X9*2");
let checksum = 0, total = 0, errors = 0;
for (let round = 0; round < 30; round++) {
    sheet.set("A1", String(round * 10));
    sheet.clear();
    total = 0;
    errors = 0;
    for (const name of sheet.cells.keys()) {
        const cell = sheet.get(name);
        if (cell.state === "bad") errors++;
        else total += cell.value;
    }
    checksum = (checksum * 31 + Math.abs(total)) % 1000007;
}
console.log("last total", total);
console.log("errors", errors);
console.log("checksum", checksum);
for (const name of ["A1", "E7", "M100", "Z200", "X9", "Z9"]) {
    const cell = sheet.get(name);
    console.log(name, cell.state === "bad" ? "CYCLE" : cell.value);
}
