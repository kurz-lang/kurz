const FLOORS = 24;
const CAPACITY = 6;

class Building {
  waits = [];
  trips = [];

  constructor(lifts) {
    this.waiting = Array.from({ length: FLOORS }, () => []);
    this.lifts = Array.from({ length: lifts }, (_, i) => ({ floor: i * 5, direction: 0, riders: [], moved: 0 }));
  }

  // People get out, then others get in while there is room
  stop(lift, time) {
    for (const person of lift.riders) {
      if (person.target === lift.floor) this.trips.push(time - person.time);
    }
    lift.riders = lift.riders.filter((person) => person.target !== lift.floor);
    const queue = this.waiting[lift.floor];
    while (queue.length && lift.riders.length < CAPACITY) {
      const person = queue.shift();
      this.waits.push(time - person.time);
      lift.riders.push(person);
    }
  }

  // The floors where this lift has something to do
  goals(lift) {
    const goals = lift.riders.map((person) => person.target);
    if (lift.riders.length < CAPACITY) {
      this.waiting.forEach((queue, floor) => {
        if (queue.length) goals.push(floor);
      });
    }
    return goals;
  }

  // It goes on in its direction while there is a goal, and otherwise to the nearest one
  choose(lift) {
    const goals = this.goals(lift);
    if (!goals.length) return 0;
    if (goals.some((goal) => (goal - lift.floor) * lift.direction > 0)) return lift.direction;
    const far = (goal) => Math.abs(goal - lift.floor);
    const nearest = goals.reduce((a, b) => (far(b) < far(a) || (far(b) === far(a) && b < a) ? b : a));
    return Math.sign(nearest - lift.floor);
  }

  run(people) {
    let time = 0, arrived = 0;
    while (this.trips.length < people.length) {
      while (arrived < people.length && people[arrived].time <= time) {
        this.waiting[people[arrived].start].push(people[arrived]);
        arrived++;
      }
      for (const lift of this.lifts) {
        this.stop(lift, time);
        lift.direction = this.choose(lift);
        lift.floor += lift.direction;
        lift.moved += Math.abs(lift.direction);
      }
      time++;
    }
    return time;
  }
}

let state = 5;
function below(limit) {
  state = (state * 48271) % 2147483647;
  return state % limit;
}

function makePeople(count) {
  const people = [];
  let time = 0;
  for (let i = 0; i < count; i++) {
    time += below(5);
    const start = below(3) === 0 ? 0 : below(FLOORS);
    const target = (start + 1 + below(FLOORS - 1)) % FLOORS;
    people.push({ time, start, target });
  }
  return people;
}

const average = (numbers) => Math.floor(numbers.reduce((a, b) => a + b, 0) / numbers.length);
const people = makePeople(4000);
console.log(`${people.length} people, the last one comes at ${people.at(-1).time}`);
for (let count = 2; count <= 5; count++) {
  const building = new Building(count);
  const end = building.run(people);
  const { trips, lifts } = building;
  const waits = building.waits.sort((a, b) => a - b);
  console.log(`${count} lifts: done at ${end}`);
  console.log(`  wait: average ${average(waits)}, half below ${waits[waits.length >> 1]}, longest ${waits.at(-1)}`);
  console.log(`  trip: average ${average(trips)}, longest ${Math.max(...trips)}`);
  console.log(`  floors moved: ${lifts.map((lift) => lift.moved).join(" ")}`);
}
