import java.util.*;
import java.util.regex.*;

class Main {
    static Deque<String> tokens = new ArrayDeque<>();

    static double calculate(String text) {
        var matcher = Pattern.compile("[0-9.]+|[-+*/()]").matcher(text);
        while (matcher.find()) tokens.add(matcher.group());
        return sum();
    }

    static double factor() {
        String token = tokens.poll();
        if (token.equals("-")) return -factor();
        if (!token.equals("(")) return Double.parseDouble(token);
        double value = sum();
        tokens.poll();
        return value;
    }

    static double product() {
        double value = factor();
        while ("*".equals(tokens.peek()) || "/".equals(tokens.peek())) {
            if (tokens.poll().equals("*")) value *= factor();
            else value /= factor();
        }
        return value;
    }

    static double sum() {
        double value = product();
        while ("+".equals(tokens.peek()) || "-".equals(tokens.peek())) {
            if (tokens.poll().equals("+")) value += product();
            else value -= product();
        }
        return value;
    }

    public static void main(String[] args) {
        for (var text : List.of("2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2")) {
            System.out.printf("%.2f%n", calculate(text));
        }
    }
}
