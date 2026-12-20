type Grid = boolean[][];

function step(grid: Grid): Grid {
  const size = grid.length;
  return grid.map((row, y) =>
    row.map((alive, x) => {
      let count = 0;
      for (const dy of [-1, 0, 1]) {
        for (const dx of [-1, 0, 1]) {
          if (grid[(y + dy + size) % size][(x + dx + size) % size]) count++;
        }
      }
      return count === 3 || (count === 4 && alive);
    }),
  );
}

let grid = [".#....", "..#...", "###...", "......", "......", "......"].map((row) =>
  [...row].map((cell) => cell === "#"),
);
for (let i = 0; i < 4; i++) grid = step(grid);
for (const row of grid) console.log(row.map((alive) => (alive ? "#" : ".")).join(""));
