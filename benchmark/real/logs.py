import csv
from collections import Counter, defaultdict

with open("access.log") as file:
    hits = [line.split() for line in file if line.strip()]
print("Status codes")
for status, count in sorted(Counter(hit[4] for hit in hits).items()):
    print(status, count)

times = defaultdict(list)
for hit in hits:
    times[hit[3]].append(int(hit[5].removesuffix("ms")))
averages = Counter({path: sum(values) / len(values) for path, values in times.items()})
print("Slowest pages")
for path, ms in averages.most_common(3):
    print(f"{path:<16} {ms:>7.1f} ms")

errors = [hit for hit in hits if hit[4].startswith("5")]
print("Errors by hour")
for hour, count in sorted(Counter(hit[1][:2] for hit in errors).items()):
    print(f"{hour}:00 {count}")
with open("errors.csv", "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["time", "path", "status"])
    writer.writerows([f"{hit[0]} {hit[1]}", hit[3], hit[4]] for hit in errors)
