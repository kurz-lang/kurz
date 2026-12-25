from heapq import heappop, heappush

JOB_COUNT = 15000
WORKER_COUNTS = [1, 3, 6, 9, 12, 15, 20]
EXTRA_NEEDS = 8


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_jobs(random):
    times = []
    needs = []
    for job in range(JOB_COUNT):
        times.append(1 + random.next(20))
        needed = set()
        if job > 0:
            reach = min(job, 50)
            for _ in range(random.next(4)):
                needed.add(job - 1 - random.next(reach))
        needs.append(needed)
    return times, needs


def find_dependents(needs):
    dependents = [[] for _ in needs]
    for job, needed in enumerate(needs):
        for other in needed:
            dependents[other].append(job)
    return dependents


def compute_rests(times, dependents):
    rests = [0] * len(times)
    for job in reversed(range(len(times))):
        rests[job] = times[job] + max((rests[other] for other in dependents[job]), default=0)
    return rests


def longest_chain(rests, dependents):
    chain = []
    candidates = range(len(rests))
    while candidates:
        job = min(candidates, key=lambda job: (-rests[job], job))
        chain.append(job)
        candidates = dependents[job]
    return chain


def simulate(workers, times, needs, dependents, rests):
    open_needs = [len(needed) for needed in needs]
    ready = []
    for job, count in enumerate(open_needs):
        if count == 0:
            heappush(ready, (-rests[job], job))
    running = []
    now = 0
    longest_queue = 0

    while ready or running:
        while ready and len(running) < workers:
            _, job = heappop(ready)
            heappush(running, (now + times[job], job))
        longest_queue = max(longest_queue, len(ready))

        now = running[0][0]
        while running and running[0][0] == now:
            _, finished = heappop(running)
            for job in dependents[finished]:
                open_needs[job] -= 1
                if open_needs[job] == 0:
                    heappush(ready, (-rests[job], job))
    return now, longest_queue


def count_finishable(needs):
    dependents = find_dependents(needs)
    open_needs = [len(needed) for needed in needs]
    ready = [job for job, count in enumerate(open_needs) if count == 0]
    finished = 0
    while ready:
        finished += 1
        for job in dependents[ready.pop()]:
            open_needs[job] -= 1
            if open_needs[job] == 0:
                ready.append(job)
    return finished


def main():
    random = Random()
    times, needs = make_jobs(random)
    dependents = find_dependents(needs)
    print(
        sum(len(needed) for needed in needs),
        sum(not needed for needed in needs),
        sum(not others for others in dependents),
    )

    rests = compute_rests(times, dependents)
    chain = longest_chain(rests, dependents)
    print(rests[chain[0]], len(chain))
    print(*chain[:8])

    total_time = sum(times)
    for workers in WORKER_COUNTS:
        end, queue = simulate(workers, times, needs, dependents, rests)
        print(f"{workers} workers: {end}, idle {workers * end - total_time}, queue {queue}")

    for _ in range(EXTRA_NEEDS):
        job = random.next(JOB_COUNT)
        needed = random.next(JOB_COUNT)
        needs[job].add(needed)
        print(f"{job} needs {needed}: {count_finishable(needs)}")


if __name__ == "__main__":
    main()
