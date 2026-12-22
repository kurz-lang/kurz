import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

class Main {
    public static void main(String[] args) throws Exception {
        var counts = new HashMap<String, Integer>();
        var matcher = Pattern.compile("[a-z]+").matcher(Files.readString(Path.of("text.txt")).toLowerCase());
        while (matcher.find()) counts.merge(matcher.group(), 1, Integer::sum);
        counts.entrySet().stream()
            .sorted(Map.Entry.<String, Integer>comparingByValue().reversed().thenComparing(Map.Entry.comparingByKey()))
            .limit(5)
            .forEach(e -> System.out.println(e.getKey() + " " + e.getValue()));
    }
}
