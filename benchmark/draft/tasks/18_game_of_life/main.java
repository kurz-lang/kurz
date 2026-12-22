class Main {
    static boolean[][] step(boolean[][] grid) {
        int size = grid.length;
        var next = new boolean[size][size];
        for (int y = 0; y < size; y++) {
            for (int x = 0; x < size; x++) {
                int count = 0;
                for (int dy = -1; dy <= 1; dy++)
                    for (int dx = -1; dx <= 1; dx++)
                        if (grid[(y + dy + size) % size][(x + dx + size) % size]) count++;
                next[y][x] = count == 3 || (count == 4 && grid[y][x]);
            }
        }
        return next;
    }

    public static void main(String[] args) {
        String[] rows = {".#....", "..#...", "###...", "......", "......", "......"};
        var grid = new boolean[rows.length][];
        for (int y = 0; y < rows.length; y++) {
            grid[y] = new boolean[rows[y].length()];
            for (int x = 0; x < rows[y].length(); x++) grid[y][x] = rows[y].charAt(x) == '#';
        }
        for (int i = 0; i < 4; i++) grid = step(grid);
        for (var row : grid) {
            var line = new StringBuilder();
            for (boolean alive : row) line.append(alive ? '#' : '.');
            System.out.println(line);
        }
    }
}
