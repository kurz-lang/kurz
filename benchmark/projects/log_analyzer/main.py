# Report about a web server log: status codes, paths, addresses, hours, sessions
import sys
from collections import Counter, defaultdict

SESSION_GAP = 1800


def seconds(time):
    day, hour, minute, second = int(time[8:10]), int(time[11:13]), int(time[14:16]), int(time[17:19])
    return ((day * 24 + hour) * 60 + minute) * 60 + second


def percentile(ordered, percent):
    return ordered[(len(ordered) - 1) * percent // 100]


def top(counts, many):
    return sorted(counts.items(), key=lambda x: (-x[1], x[0]))[:many]


broken = 0
statuses, sent, hours = Counter(), Counter(), [0] * 24
times = defaultdict(list)
last_seen, session, sessions, longest = {}, Counter(), 0, 0
with open(sys.argv[1]) as file:
    for line in file:
        parts = line.split()
        if len(parts) != 7:
            broken += 1
            continue
        time, ip, method, path, status, size, took = parts
        statuses[status] += 1
        sent[ip] += int(size)
        hours[int(time[11:13])] += 1
        times[path.split("?")[0]].append(int(took))
        now = seconds(time)
        if ip not in last_seen or now - last_seen[ip] > SESSION_GAP:
            sessions += 1
            session[ip] = 0
        last_seen[ip] = now
        session[ip] += 1
        longest = max(longest, session[ip])

everything = sorted(t for list in times.values() for t in list)
print(f"{len(everything)} requests, {broken} broken lines")
for status, count in sorted(statuses.items()):
    print(f"  {status} {count:>7}")
print("time taken:", ", ".join(f"{p}% {percentile(everything, p)} ms" for p in (50, 90, 99)))
print("most used paths")
for path, count in top({path: len(list) for path, list in times.items()}, 10):
    print(f"  {path:<18}{count:>7}{sum(times[path]) // count:>6} ms")
print("slowest paths")
slow = {path: percentile(sorted(list), 95) for path, list in times.items() if len(list) >= 100}
for path, took in top(slow, 5):
    print(f"  {path:<18}{took:>7} ms")
print("most data")
for ip, size in top(sent, 5):
    print(f"  {ip:<16}{size // 1024:>8} KB")
print("hours")
for hour, count in enumerate(hours):
    print(f"  {hour:02} {'#' * (count * 40 // max(hours))} {count}")
print(f"{sessions} sessions, the longest has {longest} requests")
