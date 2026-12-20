lines = []
for i in range(1, 300001): lines.append(f"{i},name{i % 100},{i * 7 % 1000}")
data = "\n".join(lines)
total = 0
long = 0
for line in data.splitlines():
    parts = line.split(",")
    total += int(parts[2])
    if parts[1].upper().replace("NAME", "") == "42": long += 1
print(len(data), total, long)
