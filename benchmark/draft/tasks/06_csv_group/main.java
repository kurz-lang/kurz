import java.nio.file.*;
import java.util.*;

class Main {
    public static void main(String[] args) throws Exception {
        var totals = new HashMap<String, Double>();
        var lines = Files.readAllLines(Path.of("sales.csv"));
        for (var line : lines.subList(1, lines.size())) {
            var parts = line.split(",");
            totals.merge(parts[0], Double.parseDouble(parts[2]) * Double.parseDouble(parts[3]), Double::sum);
        }
        totals.entrySet().stream()
            .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
            .forEach(e -> System.out.printf("%s %.2f%n", e.getKey(), e.getValue()));
    }
}
