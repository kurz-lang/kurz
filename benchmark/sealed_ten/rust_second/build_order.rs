use std::cmp::Reverse;
use std::collections::BinaryHeap;

const JOB_COUNT: usize = 15_000;
const WORKER_COUNTS: [usize; 7] = [1, 3, 6, 9, 12, 15, 20];
const EXTRA_NEEDS: usize = 8;

struct Random {
    seed: u64,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        (self.seed * limit as u64 / 139968) as usize
    }
}

struct Project {
    times: Vec<u64>,
    needs: Vec<Vec<usize>>,
    needed_by: Vec<Vec<usize>>,
}

impl Project {
    fn generate(random: &mut Random) -> Self {
        let mut project = Self {
            times: Vec::with_capacity(JOB_COUNT),
            needs: vec![Vec::new(); JOB_COUNT],
            needed_by: vec![Vec::new(); JOB_COUNT],
        };
        for job in 0..JOB_COUNT {
            project.times.push(1 + random.next(20) as u64);
            if job > 0 {
                for _ in 0..random.next(4) {
                    let needed = job - 1 - random.next(job.min(50));
                    project.add_need(job, needed);
                }
            }
        }
        project
    }

    fn add_need(&mut self, job: usize, needed: usize) {
        if !self.needs[job].contains(&needed) {
            self.needs[job].push(needed);
            self.needed_by[needed].push(job);
        }
    }

    fn need_counts(&self) -> Vec<usize> {
        self.needs.iter().map(Vec::len).collect()
    }

    fn rests(&self) -> Vec<u64> {
        let mut rests = vec![0; JOB_COUNT];
        for job in (0..JOB_COUNT).rev() {
            let longest = self.needed_by[job].iter().map(|&next| rests[next]).max();
            rests[job] = self.times[job] + longest.unwrap_or(0);
        }
        rests
    }

    fn longest_chain(&self, rests: &[u64]) -> Vec<usize> {
        let priority = |job: &usize| (rests[*job], Reverse(*job));
        let mut chain = Vec::new();
        let mut current = (0..JOB_COUNT).max_by_key(priority);
        while let Some(job) = current {
            chain.push(job);
            current = self.needed_by[job].iter().copied().max_by_key(priority);
        }
        chain
    }

    fn simulate(&self, workers: usize, rests: &[u64]) -> Schedule {
        let mut open_needs = self.need_counts();
        let mut ready: BinaryHeap<(u64, Reverse<usize>)> = (0..JOB_COUNT)
            .filter(|&job| open_needs[job] == 0)
            .map(|job| (rests[job], Reverse(job)))
            .collect();
        let mut running: BinaryHeap<Reverse<(u64, usize)>> = BinaryHeap::new();
        let mut now = 0;
        let mut longest_queue = 0;
        loop {
            while running.len() < workers
                && let Some((_, Reverse(job))) = ready.pop()
            {
                running.push(Reverse((now + self.times[job], job)));
            }
            longest_queue = longest_queue.max(ready.len());

            let Some(&Reverse((next_end, _))) = running.peek() else {
                break;
            };
            now = next_end;
            while let Some(&Reverse((end, job))) = running.peek()
                && end == now
            {
                running.pop();
                for &next in &self.needed_by[job] {
                    open_needs[next] -= 1;
                    if open_needs[next] == 0 {
                        ready.push((rests[next], Reverse(next)));
                    }
                }
            }
        }
        let idle = workers as u64 * now - self.times.iter().sum::<u64>();
        Schedule { end: now, idle, longest_queue }
    }

    fn count_finishable(&self) -> usize {
        let mut open_needs = self.need_counts();
        let mut ready: Vec<usize> = (0..JOB_COUNT).filter(|&job| open_needs[job] == 0).collect();
        let mut finished = 0;
        while let Some(job) = ready.pop() {
            finished += 1;
            for &next in &self.needed_by[job] {
                open_needs[next] -= 1;
                if open_needs[next] == 0 {
                    ready.push(next);
                }
            }
        }
        finished
    }
}

struct Schedule {
    end: u64,
    idle: u64,
    longest_queue: usize,
}

fn count_empty(lists: &[Vec<usize>]) -> usize {
    lists.iter().filter(|list| list.is_empty()).count()
}

fn main() {
    let mut random = Random::new();
    let mut project = Project::generate(&mut random);
    println!(
        "{} {} {}",
        project.need_counts().iter().sum::<usize>(),
        count_empty(&project.needs),
        count_empty(&project.needed_by)
    );

    let rests = project.rests();
    let chain = project.longest_chain(&rests);
    println!("{} {}", rests[chain[0]], chain.len());
    let first_jobs: Vec<String> = chain.iter().take(8).map(usize::to_string).collect();
    println!("{}", first_jobs.join(" "));

    for workers in WORKER_COUNTS {
        let Schedule { end, idle, longest_queue } = project.simulate(workers, &rests);
        println!("{workers} workers: {end}, idle {idle}, queue {longest_queue}");
    }

    for _ in 0..EXTRA_NEEDS {
        let job = random.next(JOB_COUNT);
        let needed = random.next(JOB_COUNT);
        project.add_need(job, needed);
        println!("{job} needs {needed}: {}", project.count_finishable());
    }
}
