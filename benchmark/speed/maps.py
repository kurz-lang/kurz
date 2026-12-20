counts = {}
x = 42
for i in range(2000000):
    x = (x * 1103515245 + 12345) % 2147483648
    key = f"word{x // 1000 % 50000}"
    counts[key] = counts.get(key, 0) + 1
print(len(counts), max(counts.values()))
