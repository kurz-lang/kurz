use std::cmp::Reverse;
use std::collections::BinaryHeap;

const JOB_COUNT: usize = 15000;
const WORKER_COUNTS: [usize; 7] = [1, 3, 6, 9, 12, 15, 20];
const EXTRA_NEEDS: usize = 8;

struct Random {
    seed: usize,
}

impl Random {
    fn new() -> Self {
        Self { seed: 42 }
    }

    fn next(&mut self, limit: usize) -> usize {
        self.seed = (self.seed * 3877 + 29573) % 139968;
        self.seed * limit / 139968
    }
}

struct Project {
    times: Vec<usize>,
    needs: Vec<Vec<usize>>,
    needed_by: Vec<Vec<usize>>,
}

struct Schedule {
    end: usize,
    idle: usize,
    longest_queue: usize,
}

impl Project {
    fn new(random: &mut Random) -> Self {
        let mut project = Self {
            times: Vec::with_capacity(JOB_COUNT),
            needs: vec![Vec::new(); JOB_COUNT],
            needed_by: vec![Vec::new(); JOB_COUNT],
        };
        for job in 0..JOB_COUNT {
            project.times.push(1 + random.next(20));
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

    fn rests(&self) -> Vec<usize> {
        let mut rests = vec![0; JOB_COUNT];
        for job in (0..JOB_COUNT).rev() {
            let following = self.needed_by[job].iter().map(|&next| rests[next]).max();
            rests[job] = self.times[job] + following.unwrap_or(0);
        }
        rests
    }

    fn longest_chain(&self, rests: &[usize]) -> Vec<usize> {
        let by_rest = |job: &usize| (rests[*job], Reverse(*job));
        let mut chain = Vec::new();
        let mut next = (0..JOB_COUNT).max_by_key(by_rest);
        while let Some(job) = next {
            chain.push(job);
            next = self.needed_by[job].iter().copied().max_by_key(by_rest);
        }
        chain
    }

    fn open_needs(&self) -> Vec<usize> {
        self.needs.iter().map(Vec::len).collect()
    }

    fn finish(&self, job: usize, open_needs: &mut [usize], mut on_ready: impl FnMut(usize)) {
        for &next in &self.needed_by[job] {
            open_needs[next] -= 1;
            if open_needs[next] == 0 {
                on_ready(next);
            }
        }
    }

    fn jobs_without_needs(&self) -> impl Iterator<Item = usize> {
        (0..JOB_COUNT).filter(|&job| self.needs[job].is_empty())
    }

    fn simulate(&self, workers: usize, rests: &[usize]) -> Schedule {
        let mut open_needs = self.open_needs();
        let mut ready: BinaryHeap<(usize, Reverse<usize>)> = self
            .jobs_without_needs()
            .map(|job| (rests[job], Reverse(job)))
            .collect();
        let mut running: BinaryHeap<Reverse<(usize, usize)>> = BinaryHeap::new();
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
                self.finish(job, &mut open_needs, |next| {
                    ready.push((rests[next], Reverse(next)));
                });
            }
        }
        Schedule {
            end: now,
            idle: workers * now - self.times.iter().sum::<usize>(),
            longest_queue,
        }
    }

    fn count_finishable(&self) -> usize {
        let mut open_needs = self.open_needs();
        let mut ready: Vec<usize> = self.jobs_without_needs().collect();
        let mut finished = 0;
        while let Some(job) = ready.pop() {
            finished += 1;
            self.finish(job, &mut open_needs, |next| ready.push(next));
        }
        finished
    }
}

fn main() {
    let mut random = Random::new();
    let mut project = Project::new(&mut random);
    println!(
        "{} {} {}",
        project.needs.iter().map(Vec::len).sum::<usize>(),
        project.jobs_without_needs().count(),
        project.needed_by.iter().filter(|jobs| jobs.is_empty()).count()
    );

    let rests = project.rests();
    let chain = project.longest_chain(&rests);
    println!("{} {}", rests[chain[0]], chain.len());
    let chain_start: Vec<String> = chain.iter().take(8).map(usize::to_string).collect();
    println!("{}", chain_start.join(" "));

    for workers in WORKER_COUNTS {
        let schedule = project.simulate(workers, &rests);
        println!(
            "{workers} workers: {}, idle {}, queue {}",
            schedule.end, schedule.idle, schedule.longest_queue
        );
    }

    for _ in 0..EXTRA_NEEDS {
        let job = random.next(JOB_COUNT);
        let needed = random.next(JOB_COUNT);
        project.add_need(job, needed);
        println!("{job} needs {needed}: {}", project.count_finishable());
    }
}
