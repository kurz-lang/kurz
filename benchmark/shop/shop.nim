import std/[algorithm, strformat, tables]

type
  Product = ref object
    name: string
    price: int
    stock = 500
    sold: int
    revenue: int

  Customer = ref object
    name: string
    city: string
    spent: int

# The next number in a fixed series that looks random
proc nextNumber(seed: int): int =
  seed * 16807 mod 2147483647

# Orders of 100.00 or more get 10% off. Prices are in cents.
proc orderTotal(price, amount: int): int =
  result = price * amount
  if result >= 10000:
    result = result * 90 div 100

proc money(cents: int): string =
  &"{cents / 100:.2f}"

proc makeCustomers(count: int): seq[Customer] =
  let cities = ["Lahore", "Oslo", "Lima", "Cairo"]
  for i in 0 ..< count:
    result.add(Customer(name: &"Customer {i}", city: cities[i mod cities.len]))

proc main() =
  let products = @[
    Product(name: "Lamp", price: 2599),
    Product(name: "Chair", price: 4950),
    Product(name: "Desk", price: 12900),
    Product(name: "Mug", price: 799),
    Product(name: "Clock", price: 1825)
  ]
  let customers = makeCustomers(1000)
  var cityTotals: Table[string, int]
  var refused = 0
  var seed = 42

  for _ in 1 .. 5000000:
    seed = nextNumber(seed)
    let customer = customers[seed mod customers.len]
    seed = nextNumber(seed)
    let product = products[seed mod products.len]
    seed = nextNumber(seed)
    let amount = seed mod 5 + 1

    if product.stock < amount:
      refused += 1
      product.stock += 500
    else:
      let total = orderTotal(product.price, amount)
      product.stock -= amount
      product.sold += amount
      product.revenue += total
      customer.spent += total
      cityTotals.mgetOrPut(customer.city, 0) += total

  echo "Products"
  for product in products.sortedByIt(-it.revenue):
    echo &"{product.name}: {product.sold} sold, {money(product.revenue)}"

  echo "Cities"
  var cities: seq[string]
  for city in cityTotals.keys:
    cities.add(city)
  for city in cities.sorted:
    echo &"{city}: {money(cityTotals[city])}"

  echo "Best customers"
  for customer in customers.sortedByIt(-it.spent)[0 .. 2]:
    echo &"{customer.name} from {customer.city}: {money(customer.spent)}"

  echo &"Refused orders: {refused}"

main()
