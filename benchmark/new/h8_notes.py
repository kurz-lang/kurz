from collections import Counter

with open("notes.txt") as file:
    lines = [line.strip() for line in file if line.strip()]
for number, line in enumerate(lines, 1):
    print(f"{number:.0f}: {line.title()}")
print("repeated:", *[line for line, count in Counter(lines).items() if count > 1])
print("longest:", max(lines, key=len))
