const BRACKETS = [[100000, 0], [300000, 10], [700000, 20], [1500000, 32], [Infinity, 45]];
const PENSION = 5;
const HOURS = 160;

class Payslip {
  constructor(employee, base, overtime, pension, tax, benefit) {
    Object.assign(this, { employee, base, overtime, pension, tax, benefit });
  }

  get gross() {
    return this.base + this.overtime;
  }

  get net() {
    return this.gross - this.pension - this.tax + this.benefit;
  }
}

const percentOf = (amount, percent) => Math.floor((amount * percent) / 100);

function taxOn(amount) {
  let tax = 0, below = 0;
  for (const [limit, percent] of BRACKETS) {
    if (amount <= limit) return tax + percentOf(amount - below, percent);
    tax += percentOf(limit - below, percent);
    below = limit;
  }
}

function makePayslip(person) {
  const base = Math.min(person.hours, HOURS) * person.rate;
  const overtime = Math.floor((Math.max(0, person.hours - HOURS) * person.rate * 3) / 2);
  const pension = percentOf(base + overtime, PENSION);
  const tax = taxOn(base + overtime - pension);
  const benefit = Math.min(person.children, 3) * 5000;
  return new Payslip(person, base, overtime, pension, tax, benefit);
}

const money = (cents) => `${Math.floor(cents / 100).toLocaleString("en-US")}.${String(cents % 100).padStart(2, "0")}`;

function show(slip) {
  const person = slip.employee;
  console.log(`${person.name} (${person.department}), ${person.hours} hours at ${money(person.rate)}`);
  const lines = [["base pay", slip.base], ["overtime", slip.overtime], ["pension", -slip.pension], ["tax", -slip.tax], ["children", slip.benefit]];
  for (const [label, amount] of lines) {
    if (amount) console.log(`  ${label.padEnd(12)}${amount < 0 ? "-" : " "}${money(Math.abs(amount)).padStart(12)}`);
  }
  console.log(`  ${"to pay".padEnd(12)} ${money(slip.net).padStart(12)}`);
}

let state = 11;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

const FIRST = ["Ana", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal"];
const DEPARTMENTS = ["sales", "design", "support", "code", "cooking"];
const people = [];
for (let i = 1; i <= 60000; i++) {
  const name = `${FIRST[below(8)]} ${i}`;
  people.push({ name, department: DEPARTMENTS[below(5)], rate: 1200 + below(9000), hours: 100 + below(100), children: below(5) });
}
const slips = people.map(makePayslip);
slips.slice(0, 3).forEach(show);
console.log("department".padEnd(12) + "people".padStart(7) + "gross".padStart(18) + "tax".padStart(16) + "average net".padStart(14));
const departments = Object.groupBy(slips, (slip) => slip.employee.department);
for (const name of Object.keys(departments).sort()) {
  const group = departments[name];
  const sum = (field) => group.reduce((total, slip) => total + slip[field], 0);
  const net = Math.floor(sum("net") / group.length);
  console.log(name.padEnd(12) + String(group.length).padStart(7) + money(sum("gross")).padStart(18) + money(sum("tax")).padStart(16) + money(net).padStart(14));
}
const best = slips.sort((a, b) => b.net - a.net || (a.employee.name < b.employee.name ? -1 : 1)).slice(0, 3);
console.log(`best paid: ${best.map((slip) => `${slip.employee.name} ${money(slip.net)}`).join(", ")}`);
