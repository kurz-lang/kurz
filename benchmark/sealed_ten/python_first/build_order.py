from heapq import heappop, heappush
from typing import NamedTuple

JOB_COUNT = 15000
WORKER_COUNTS = [1, 3, 6, 9, 12, 15, 20]
ADDED_NEEDS = 8


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Schedule(NamedTuple):
    end: int
    idle: int
    longest_queue: int


class Project:
    def __init__(self, random: Random) -> None:
        self.times: list[int] = []
        self.needs: list[set[int]] = []
        self.needed_by: list[list[int]] = [[] for _ in range(JOB_COUNT)]
        for job in range(JOB_COUNT):
            self.times.append(1 + random.next(20))
            self.needs.append(set())
            if job > 0:
                for _ in range(random.next(4)):
                    self.add_need(job, job - 1 - random.next(min(job, 50)))

    def add_need(self, job: int, needed: int) -> None:
        if needed not in self.needs[job]:
            self.needs[job].add(needed)
            self.needed_by[needed].append(job)

    def compute_rests(self) -> list[int]:
        rests = [0] * JOB_COUNT
        for job in reversed(range(JOB_COUNT)):
            following = max((rests[other] for other in self.needed_by[job]), default=0)
            rests[job] = self.times[job] + following
        return rests

    def longest_chain(self, rests: list[int]) -> list[int]:
        chain = []
        candidates = list(range(JOB_COUNT))
        while candidates:
            job = min(candidates, key=lambda candidate: (-rests[candidate], candidate))
            chain.append(job)
            candidates = self.needed_by[job]
        return chain

    def simulate(self, workers: int, rests: list[int]) -> Schedule:
        open_needs = [len(needs) for needs in self.needs]
        ready: list[tuple[int, int]] = []
        for job, count in enumerate(open_needs):
            if count == 0:
                heappush(ready, (-rests[job], job))
        running: list[tuple[int, int]] = []
        now = 0
        longest_queue = 0

        while ready or running:
            while ready and len(running) < workers:
                _, job = heappop(ready)
                heappush(running, (now + self.times[job], job))
            longest_queue = max(longest_queue, len(ready))

            now = running[0][0]
            while running and running[0][0] == now:
                _, finished = heappop(running)
                for job in self.needed_by[finished]:
                    open_needs[job] -= 1
                    if open_needs[job] == 0:
                        heappush(ready, (-rests[job], job))

        return Schedule(now, workers * now - sum(self.times), longest_queue)

    def count_finishable(self) -> int:
        open_needs = [len(needs) for needs in self.needs]
        ready = [job for job, count in enumerate(open_needs) if count == 0]
        finished = 0
        while ready:
            finished += 1
            for job in self.needed_by[ready.pop()]:
                open_needs[job] -= 1
                if open_needs[job] == 0:
                    ready.append(job)
        return finished


def main() -> None:
    random = Random()
    project = Project(random)
    print(
        sum(len(needs) for needs in project.needs),
        sum(not needs for needs in project.needs),
        sum(not jobs for jobs in project.needed_by),
    )

    rests = project.compute_rests()
    chain = project.longest_chain(rests)
    print(rests[chain[0]], len(chain))
    print(*chain[:8])

    for workers in WORKER_COUNTS:
        end, idle, longest_queue = project.simulate(workers, rests)
        print(f"{workers} workers: {end}, idle {idle}, queue {longest_queue}")

    for _ in range(ADDED_NEEDS):
        job = random.next(JOB_COUNT)
        needed = random.next(JOB_COUNT)
        project.add_need(job, needed)
        print(f"{job} needs {needed}: {project.count_finishable()}")


if __name__ == "__main__":
    main()
