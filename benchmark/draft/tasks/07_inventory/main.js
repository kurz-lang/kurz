class Inventory {
  stock = new Map();

  add(item, amount) {
    this.stock.set(item, (this.stock.get(item) ?? 0) + amount);
  }

  remove(item, amount) {
    const have = this.stock.get(item);
    if (have === undefined) throw new Error(`unknown item: ${item}`);
    if (have < amount) throw new Error(`not enough ${item}: have ${have}, need ${amount}`);
    this.stock.set(item, have - amount);
  }
}

const shop = new Inventory();
shop.add("apple", 5);
shop.add("pear", 2);
for (const [item, amount] of [["apple", 3], ["pear", 5], ["kiwi", 1]]) {
  try {
    shop.remove(item, amount);
  } catch (error) {
    console.log(`error: ${error.message}`);
  }
}
for (const [item, amount] of shop.stock) console.log(item, amount);
