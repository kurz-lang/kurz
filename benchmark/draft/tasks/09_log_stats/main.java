import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

class Main {
    public static void main(String[] args) throws Exception {
        var levels = new TreeMap<String, Integer>();
        var hours = new TreeMap<String, Integer>();
        var pattern = Pattern.compile("^\\S+ (\\d\\d):\\d\\d:\\d\\d (\\w+) ");
        for (var line : Files.readAllLines(Path.of("app.log"))) {
            var match = pattern.matcher(line);
            if (!match.find()) continue;
            levels.merge(match.group(2), 1, Integer::sum);
            if (match.group(2).equals("ERROR")) hours.merge(match.group(1), 1, Integer::sum);
        }
        levels.forEach((level, count) -> System.out.println(level + " " + count));
        hours.forEach((hour, count) -> System.out.println(hour + ":00 " + count));
    }
}
