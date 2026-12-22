from collections import Counter

levels = Counter()
errors = Counter()
with open("server.log") as file:
    for line in file:
        date, time, level, message = line.split(maxsplit=3)
        levels[level] += 1
        if level == "ERROR":
            errors[message.strip()] += 1
print(", ".join(f"{level} {count}" for level, count in levels.most_common()))
for message, count in errors.most_common(2):
    print(f"{count}x {message}")
