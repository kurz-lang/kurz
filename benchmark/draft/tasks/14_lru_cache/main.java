import java.util.*;

class Main {
    static class Cache<K, V> extends LinkedHashMap<K, V> {
        final int size;

        Cache(int size) {
            super(16, 0.75f, true);
            this.size = size;
        }

        protected boolean removeEldestEntry(Map.Entry<K, V> eldest) {
            return size() > size;
        }
    }

    public static void main(String[] args) {
        var cache = new Cache<String, Integer>(2);
        cache.put("a", 1);
        cache.put("b", 2);
        System.out.println(Objects.toString(cache.get("a"), "none"));
        cache.put("c", 3);
        System.out.println(Objects.toString(cache.get("b"), "none"));
        System.out.println(Objects.toString(cache.get("c"), "none"));
    }
}
