function calculate(text: string): number {
  const tokens = text.match(/[0-9.]+|[-+*/()]/g) ?? [];

  function factor(): number {
    const token = tokens.shift();
    if (token === "-") return -factor();
    if (token !== "(") return Number(token);
    const value = sum();
    tokens.shift();
    return value;
  }

  function product(): number {
    let value = factor();
    while (tokens[0] === "*" || tokens[0] === "/") {
      if (tokens.shift() === "*") value *= factor();
      else value /= factor();
    }
    return value;
  }

  function sum(): number {
    let value = product();
    while (tokens[0] === "+" || tokens[0] === "-") {
      if (tokens.shift() === "+") value += product();
      else value -= product();
    }
    return value;
  }

  return sum();
}

for (const text of ["2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2"]) {
  console.log(calculate(text).toFixed(2));
}
