function primes(limit) {
  const isPrime = new Array(limit + 1).fill(true);
  const found = [];
  for (let n = 2; n <= limit; n++) {
    if (!isPrime[n]) continue;
    found.push(n);
    for (let multiple = n * n; multiple <= limit; multiple += n) isPrime[multiple] = false;
  }
  return found;
}

console.log(primes(50).join(" "));
