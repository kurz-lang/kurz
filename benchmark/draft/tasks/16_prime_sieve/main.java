import java.util.*;

class Main {
    static List<Integer> primes(int limit) {
        var composite = new boolean[limit + 1];
        var found = new ArrayList<Integer>();
        for (int n = 2; n <= limit; n++) {
            if (composite[n]) continue;
            found.add(n);
            for (int multiple = n * n; multiple <= limit; multiple += n) composite[multiple] = true;
        }
        return found;
    }

    public static void main(String[] args) {
        var text = new StringJoiner(" ");
        for (int prime : primes(50)) text.add(String.valueOf(prime));
        System.out.println(text);
    }
}
