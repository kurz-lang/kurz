class Cache<K, V> {
  items = new Map<K, V>();
  size: number;

  constructor(size: number) {
    this.size = size;
  }

  get(key: K): V | undefined {
    const value = this.items.get(key);
    if (value === undefined) return undefined;
    this.put(key, value);
    return value;
  }

  put(key: K, value: V) {
    this.items.delete(key);
    this.items.set(key, value);
    if (this.items.size > this.size) this.items.delete(this.items.keys().next().value!);
  }
}

const cache = new Cache<string, number>(2);
cache.put("a", 1);
cache.put("b", 2);
console.log(cache.get("a") ?? "none");
cache.put("c", 3);
console.log(cache.get("b") ?? "none");
console.log(cache.get("c") ?? "none");
