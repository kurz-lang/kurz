class Main {
    static int search(int[] items, int target) {
        int low = 0, high = items.length - 1;
        while (low <= high) {
            int middle = (low + high) / 2;
            if (items[middle] == target) return middle;
            if (items[middle] < target) low = middle + 1;
            else high = middle - 1;
        }
        return -1;
    }

    public static void main(String[] args) {
        int[] items = {1, 3, 5, 7, 9, 11};
        System.out.println(search(items, 7));
        System.out.println(search(items, 4));
    }
}
