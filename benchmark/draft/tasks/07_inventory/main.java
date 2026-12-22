import java.util.*;

class Main {
    static Map<String, Integer> stock = new LinkedHashMap<>();

    static void add(String item, int amount) {
        stock.merge(item, amount, Integer::sum);
    }

    static void remove(String item, int amount) {
        Integer have = stock.get(item);
        if (have == null) throw new RuntimeException("unknown item: " + item);
        if (have < amount) throw new RuntimeException("not enough " + item + ": have " + have + ", need " + amount);
        stock.put(item, have - amount);
    }

    public static void main(String[] args) {
        add("apple", 5);
        add("pear", 2);
        String[] items = {"apple", "pear", "kiwi"};
        int[] amounts = {3, 5, 1};
        for (int i = 0; i < items.length; i++) {
            try {
                remove(items[i], amounts[i]);
            } catch (RuntimeException error) {
                System.out.println("error: " + error.getMessage());
            }
        }
        stock.forEach((item, amount) -> System.out.println(item + " " + amount));
    }
}
