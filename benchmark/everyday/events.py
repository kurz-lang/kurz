# Customers at two counters
from heapq import heappop, heappush


class Random:
    def __init__(self, state):
        self.state = state

    def between(self, low, high):
        self.state = self.state * 48271 % 2147483647
        return low + self.state % (high - low + 1)


def simulate(counters, customers, random):
    events = []
    at = 0
    for i in range(1, customers + 1):
        at += random.between(1, 4)
        heappush(events, (at, i, "arrives"))
    free, line, waits, busy = counters, [], [], 0
    arrived = {}
    while events:
        time, customer, what = heappop(events)
        if what == "arrives":
            arrived[customer] = time
            line.append(customer)
        else:
            free += 1
        while free > 0 and line:
            next = line.pop(0)
            free -= 1
            took = random.between(2, 9)
            waits.append(time - arrived[next])
            busy += took
            heappush(events, (time + took, next, "leaves"))
        at = time
    return sum(waits) / len(waits), max(waits), 100 * busy / (at * counters)


for counters in range(1, 5):
    average, longest, used = simulate(counters, 200, Random(11))
    print(f"{counters} counters: wait {average:.1f}, longest {longest}, {used:.0f}% busy")
