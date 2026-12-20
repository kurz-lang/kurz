import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

public class Shop {
    static class Product {
        String name;
        long price;
        long stock = 500;
        long sold = 0;
        long revenue = 0;

        Product(String name, long price) {
            this.name = name;
            this.price = price;
        }
    }

    static class Customer {
        String name;
        String city;
        long spent = 0;

        Customer(String name, String city) {
            this.name = name;
            this.city = city;
        }
    }

    // The next number in a fixed series that looks random
    static long nextNumber(long seed) {
        return seed * 16807 % 2147483647;
    }

    // Orders of 100.00 or more get 10% off. Prices are in cents.
    static long orderTotal(long price, long amount) {
        long total = price * amount;
        if (total >= 10000) {
            total = total * 90 / 100;
        }
        return total;
    }

    static String money(long cents) {
        return String.format("%.2f", cents / 100.0);
    }

    static List<Customer> makeCustomers(int count) {
        String[] cities = {"Lahore", "Oslo", "Lima", "Cairo"};
        List<Customer> customers = new ArrayList<>();
        for (int i = 0; i < count; i++) {
            customers.add(new Customer("Customer " + i, cities[i % cities.length]));
        }
        return customers;
    }

    public static void main(String[] args) {
        List<Product> products = new ArrayList<>(List.of(
            new Product("Lamp", 2599),
            new Product("Chair", 4950),
            new Product("Desk", 12900),
            new Product("Mug", 799),
            new Product("Clock", 1825)
        ));
        List<Customer> customers = makeCustomers(1000);
        Map<String, Long> cityTotals = new TreeMap<>();
        long refused = 0;
        long seed = 42;

        for (int i = 0; i < 5000000; i++) {
            seed = nextNumber(seed);
            Customer customer = customers.get((int) (seed % customers.size()));
            seed = nextNumber(seed);
            Product product = products.get((int) (seed % products.size()));
            seed = nextNumber(seed);
            long amount = seed % 5 + 1;

            if (product.stock < amount) {
                refused += 1;
                product.stock += 500;
            } else {
                long total = orderTotal(product.price, amount);
                product.stock -= amount;
                product.sold += amount;
                product.revenue += total;
                customer.spent += total;
                cityTotals.merge(customer.city, total, Long::sum);
            }
        }

        System.out.println("Products");
        products.sort(Comparator.comparingLong(x -> -x.revenue));
        for (Product product : products) {
            System.out.println(product.name + ": " + product.sold + " sold, " + money(product.revenue));
        }

        System.out.println("Cities");
        for (Map.Entry<String, Long> entry : cityTotals.entrySet()) {
            System.out.println(entry.getKey() + ": " + money(entry.getValue()));
        }

        System.out.println("Best customers");
        customers.sort(Comparator.comparingLong(x -> -x.spent));
        for (Customer customer : customers.subList(0, 3)) {
            System.out.println(customer.name + " from " + customer.city + ": " + money(customer.spent));
        }

        System.out.println("Refused orders: " + refused);
    }
}
