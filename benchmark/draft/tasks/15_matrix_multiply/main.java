import java.util.*;
import java.util.stream.*;

class Main {
    static int[][] multiply(int[][] a, int[][] b) {
        var result = new int[a.length][b[0].length];
        for (int i = 0; i < a.length; i++)
            for (int j = 0; j < b[0].length; j++)
                for (int k = 0; k < b.length; k++) result[i][j] += a[i][k] * b[k][j];
        return result;
    }

    public static void main(String[] args) {
        for (var row : multiply(new int[][] {{1, 2, 3}, {4, 5, 6}}, new int[][] {{7, 8}, {9, 10}, {11, 12}})) {
            System.out.println(Arrays.stream(row).mapToObj(String::valueOf).collect(Collectors.joining(" ")));
        }
    }
}
