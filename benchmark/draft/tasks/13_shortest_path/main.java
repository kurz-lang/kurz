import java.util.*;

class Main {
    record Step(int distance, String node) {}

    static Map<String, Integer> shortest(Map<String, Map<String, Integer>> graph, String start) {
        var distances = new TreeMap<String, Integer>();
        var queue = new PriorityQueue<Step>(Comparator.comparingInt(Step::distance));
        queue.add(new Step(0, start));
        while (!queue.isEmpty()) {
            var step = queue.poll();
            if (distances.containsKey(step.node())) continue;
            distances.put(step.node(), step.distance());
            graph.get(step.node()).forEach((next, cost) -> queue.add(new Step(step.distance() + cost, next)));
        }
        return distances;
    }

    public static void main(String[] args) {
        var graph = Map.of("A", Map.of("B", 4, "C", 1), "B", Map.of("D", 5), "C", Map.of("B", 2, "D", 8), "D", Map.<String, Integer>of());
        shortest(graph, "A").forEach((node, distance) -> System.out.println(node + " " + distance));
    }
}
