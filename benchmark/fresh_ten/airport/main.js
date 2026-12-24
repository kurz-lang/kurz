const FLIGHTS = 60000;
const RUNWAYS = 2;
const GATES = 22;
const AIRLINES = ["Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"];

let seed = 42;
function random(limit) {
    seed = (seed * 3877 + 29573) % 139968;
    return Math.floor(seed * limit / 139968);
}

function before(a, b) {
    return a.time < b.time || (a.time === b.time && a.order < b.order);
}

class EventHeap {
    items = [];

    push(item) {
        const items = this.items;
        let i = items.length;
        items.push(item);
        while (i > 0) {
            const parent = (i - 1) >> 1;
            if (before(items[parent], item)) break;
            items[i] = items[parent];
            i = parent;
        }
        items[i] = item;
    }

    pop() {
        const items = this.items;
        const top = items[0];
        const last = items.pop();
        if (items.length === 0) return top;
        let i = 0;
        while (2 * i + 1 < items.length) {
            let child = 2 * i + 1;
            if (child + 1 < items.length && before(items[child + 1], items[child])) child++;
            if (before(last, items[child])) break;
            items[i] = items[child];
            i = child;
        }
        items[i] = last;
        return top;
    }
}

class Airline {
    landed = 0;
    diverted = 0;
    departed = 0;
    delay = 0;

    constructor(name) {
        this.name = name;
    }

    averageDelay() {
        return Math.floor(this.delay * 100 / Math.max(1, this.landed));
    }
}

class Airport {
    events = new EventHeap();
    order = 0;
    landing = [];
    leaving = [];
    runways = RUNWAYS;
    gates = GATES;
    airlines = AIRLINES.map(name => new Airline(name));
    longestQueue = 0;
    time = 0;

    schedule(time, kind, flight = null) {
        this.events.push({ time, order: this.order++, kind, flight });
    }

    useRunway(flight, landing) {
        this.runways--;
        flight.landing = landing;
        this.schedule(this.time + (flight.heavy ? 3 : 2), "runway free", flight);
    }

    runwayFree(flight) {
        this.runways++;
        if (flight.landing) {
            this.schedule(this.time + (flight.heavy ? 65 : 40), "ready", flight);
        } else {
            this.airlines[flight.airline].departed++;
        }
    }

    divert() {
        this.landing = this.landing.filter(flight => {
            if (flight.deadline >= this.time) return true;
            this.airlines[flight.airline].diverted++;
            return false;
        });
    }

    landNext() {
        let best = 0;
        for (let i = 1; i < this.landing.length; i++) {
            if (this.landing[i].deadline < this.landing[best].deadline) best = i;
        }
        const flight = this.landing.splice(best, 1)[0];
        this.gates--;
        const airline = this.airlines[flight.airline];
        airline.landed++;
        airline.delay += this.time - flight.arrival;
        this.useRunway(flight, true);
    }

    leaveNext() {
        const flight = this.leaving.shift();
        this.gates++;
        this.airlines[flight.airline].delay += this.time - flight.ready;
        this.useRunway(flight, false);
    }

    assign() {
        this.divert();
        this.longestQueue = Math.max(this.longestQueue, this.landing.length);
        if (this.time % 1000 < 50) return;
        while (this.runways > 0) {
            if (this.landing.length > 0 && this.gates > 0) this.landNext();
            else if (this.leaving.length > 0) this.leaveNext();
            else break;
        }
    }

    run() {
        while (this.events.items.length > 0) {
            const { time, kind, flight } = this.events.pop();
            this.time = time;
            if (kind === "arrive") {
                this.landing.push(flight);
            } else if (kind === "runway free") {
                this.runwayFree(flight);
            } else if (kind === "ready") {
                flight.ready = time;
                this.leaving.push(flight);
            }
            this.assign();
        }
    }
}

const airport = new Airport();
let time = 0;
for (let i = 0; i < FLIGHTS; i++) {
    time += random(6);
    const airline = random(6);
    const fuel = 20 + random(40);
    const heavy = random(5) === 0;
    airport.schedule(time, "arrive", { airline, arrival: time, deadline: time + fuel, heavy, landing: true, ready: 0 });
}
for (let storm = 0; storm < Math.floor(time / 1000) + 2; storm++) {
    airport.schedule(storm * 1000 + 50, "storm over");
}
airport.run();
function row(name, ...values) {
    const widths = [8, 10, 10, 8];
    console.log(name.padEnd(10) + values.map((value, i) => String(value).padStart(widths[i])).join(""));
}
row("airline", "landed", "diverted", "departed", "delay");
airport.airlines.sort((a, b) => a.averageDelay() - b.averageDelay() || (a.name < b.name ? -1 : 1));
for (const a of airport.airlines) {
    row(a.name, a.landed, a.diverted, a.departed, (a.averageDelay() / 100).toFixed(2));
}
console.log("longest queue", airport.longestQueue);
console.log("end", airport.time);
