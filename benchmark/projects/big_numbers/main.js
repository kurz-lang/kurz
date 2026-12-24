// Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
const BASE = 10000;

function trim(parts) {
  while (parts.length > 1 && parts.at(-1) === 0) parts.pop();
  return parts;
}

function add(a, b) {
  if (a.length < b.length) [a, b] = [b, a];
  const result = [];
  let carry = 0;
  for (let i = 0; i < a.length; i++) {
    carry += a[i] + (i < b.length ? b[i] : 0);
    result.push(carry % BASE);
    carry = Math.floor(carry / BASE);
  }
  if (carry) result.push(carry);
  return result;
}

// a - b, where a is not smaller than b
function subtract(a, b) {
  const result = [];
  let borrow = 0;
  for (let i = 0; i < a.length; i++) {
    const part = a[i] - borrow - (i < b.length ? b[i] : 0);
    borrow = part < 0 ? 1 : 0;
    result.push(part + BASE * borrow);
  }
  return trim(result);
}

function multiply(a, b) {
  const result = Array(a.length + b.length).fill(0);
  for (let i = 0; i < a.length; i++) {
    let carry = 0;
    for (let j = 0; j < b.length; j++) {
      carry += result[i + j] + a[i] * b[j];
      result[i + j] = carry % BASE;
      carry = Math.floor(carry / BASE);
    }
    result[i + b.length] = carry;
  }
  return trim(result);
}

function divide(a, small) {
  const result = Array(a.length).fill(0);
  let rest = 0;
  for (let i = a.length - 1; i >= 0; i--) {
    rest = rest * BASE + a[i];
    result[i] = Math.floor(rest / small);
    rest %= small;
  }
  return trim(result);
}

const isZero = (a) => a.length === 1 && a[0] === 0;

function power(a, times) {
  let result = [1];
  while (times > 0) {
    if (times % 2 === 1) result = multiply(result, a);
    a = multiply(a, a);
    times = Math.floor(times / 2);
  }
  return result;
}

const text = (a) => a.map((part, i) => (i < a.length - 1 ? String(part).padStart(4, "0") : part)).reverse().join("");

function factorial(n) {
  let result = [1];
  for (let i = 2; i <= n; i++) result = multiply(result, [i]);
  return result;
}

function fibonacci(n) {
  let [a, b] = [[0], [1]];
  for (let i = 0; i < n; i++) [a, b] = [b, add(a, b)];
  return a;
}

// The arctangent of 1/x, times one
function arctangent(x, one) {
  let term = divide(one, x);
  let [total, n, isMinus] = [term, 1, false];
  while (!isZero(term)) {
    term = divide(term, x * x);
    n += 2;
    isMinus = !isMinus;
    const part = divide(term, n);
    total = isMinus ? subtract(total, part) : add(total, part);
  }
  return total;
}

function pi(digits) {
  const one = power([10], digits + 8);
  const [a, b] = [multiply(arctangent(5, one), [16]), multiply(arctangent(239, one), [4])];
  return text(subtract(a, b)).slice(0, digits + 1);
}

function show(name, number) {
  const sum = [...number].reduce((sum, digit) => sum + Number(digit), 0);
  console.log(`${name}: ${number.length} digits, sum ${sum}, ${number.slice(0, 20)}...${number.slice(-20)}`);
}

show("900!", text(factorial(900)));
show("fibonacci 6000", text(fibonacci(6000)));
show("7^3000", text(power([7], 3000)));
show("pi", pi(1000));
for (const line of pi(300).slice(1).match(/.{50}/g)) console.log(line.match(/.{10}/g).join(" "));
const left = multiply(factorial(60), power([3], 100));
const right = add(subtract(left, fibonacci(300)), fibonacci(300));
console.log(text(left) === text(right) ? "same" : "different", text(divide(left, 9999)));
