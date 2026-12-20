function multiply(a: number[][], b: number[][]): number[][] {
  return a.map((row) => b[0].map((_, j) => row.reduce((sum, x, i) => sum + x * b[i][j], 0)));
}

for (const row of multiply([[1, 2, 3], [4, 5, 6]], [[7, 8], [9, 10], [11, 12]])) {
  console.log(row.join(" "));
}
