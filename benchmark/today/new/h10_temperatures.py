readings = {"Mon": [12, 15, 11], "Tue": [18, 21, 17], "Wed": [9, 14, 10]}
for day, values in readings.items():
    low, high = min(values), max(values)
    bar = "#" * (high - low)
    print(f"{day} {low:>3} to {high:>3} {bar} average {sum(values) / len(values):.1f}")
warmest = max(readings, key=lambda day: max(readings[day]))
print("warmest:", warmest)
