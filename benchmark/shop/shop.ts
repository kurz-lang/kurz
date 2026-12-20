interface Product {
  name: string;
  price: number;
  stock: number;
  sold: number;
  revenue: number;
}

interface Customer {
  name: string;
  city: string;
  spent: number;
}

function newProduct(name: string, price: number): Product {
  return { name, price, stock: 500, sold: 0, revenue: 0 };
}

// The next number in a fixed series that looks random
function nextNumber(seed: number): number {
  return (seed * 16807) % 2147483647;
}

// Orders of 100.00 or more get 10% off. Prices are in cents.
function orderTotal(price: number, amount: number): number {
  let total = price * amount;
  if (total >= 10000) {
    total = Math.floor((total * 90) / 100);
  }
  return total;
}

function money(cents: number): string {
  return (cents / 100).toFixed(2);
}

function makeCustomers(count: number): Customer[] {
  const cities = ["Lahore", "Oslo", "Lima", "Cairo"];
  const customers: Customer[] = [];
  for (let i = 0; i < count; i++) {
    customers.push({ name: `Customer ${i}`, city: cities[i % cities.length], spent: 0 });
  }
  return customers;
}

const products = [
  newProduct("Lamp", 2599),
  newProduct("Chair", 4950),
  newProduct("Desk", 12900),
  newProduct("Mug", 799),
  newProduct("Clock", 1825),
];
const customers = makeCustomers(1000);
const cityTotals = new Map<string, number>();
let refused = 0;
let seed = 42;

for (let i = 0; i < 5000000; i++) {
  seed = nextNumber(seed);
  const customer = customers[seed % customers.length];
  seed = nextNumber(seed);
  const product = products[seed % products.length];
  seed = nextNumber(seed);
  const amount = (seed % 5) + 1;

  if (product.stock < amount) {
    refused += 1;
    product.stock += 500;
  } else {
    const total = orderTotal(product.price, amount);
    product.stock -= amount;
    product.sold += amount;
    product.revenue += total;
    customer.spent += total;
    cityTotals.set(customer.city, (cityTotals.get(customer.city) ?? 0) + total);
  }
}

console.log("Products");
for (const product of products.toSorted((a, b) => b.revenue - a.revenue)) {
  console.log(`${product.name}: ${product.sold} sold, ${money(product.revenue)}`);
}

console.log("Cities");
for (const [city, total] of [...cityTotals].sort()) {
  console.log(`${city}: ${money(total)}`);
}

console.log("Best customers");
for (const customer of customers.toSorted((a, b) => b.spent - a.spent).slice(0, 3)) {
  console.log(`${customer.name} from ${customer.city}: ${money(customer.spent)}`);
}

console.log(`Refused orders: ${refused}`);
