import re
from collections import Counter

levels, hours = Counter(), Counter()
with open("app.log") as file:
    for line in file:
        if match := re.match(r"\S+ (\d\d):\d\d:\d\d (\w+) ", line):
            hour, level = match.groups()
            levels[level] += 1
            if level == "ERROR":
                hours[hour] += 1

for level, count in sorted(levels.items()):
    print(level, count)
for hour, count in sorted(hours.items()):
    print(f"{hour}:00 {count}")
