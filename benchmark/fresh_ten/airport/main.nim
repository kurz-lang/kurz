import std/[algorithm, deques, heapqueue, sequtils, strformat]

const
    Flights = 60000
    Runways = 2
    Gates = 22
    AirlineNames = ["Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"]

type
    Flight = ref object
        airline, arrival, deadline, ready: int
        heavy, landing: bool
    Airline = object
        name: string
        landed, diverted, departed, delay: int
    Kind = enum Arrive, RunwayFree, Ready, StormOver
    Event = object
        time, order: int
        kind: Kind
        flight: Flight
    Airport = object
        events: HeapQueue[Event]
        order: int
        landing: seq[Flight]
        leaving: Deque[Flight]
        runways = Runways
        gates = Gates
        airlines: seq[Airline]
        longestQueue, time: int

var seed = 42
proc random(limit: int): int =
    seed = (seed * 3877 + 29573) mod 139968
    return seed * limit div 139968

proc `<`(a, b: Event): bool =
    (a.time, a.order) < (b.time, b.order)

proc averageDelay(a: Airline): int =
    a.delay * 100 div max(1, a.landed)

proc schedule(port: var Airport, time: int, kind: Kind, flight: Flight = nil) =
    port.events.push Event(time: time, order: port.order, kind: kind, flight: flight)
    inc port.order

proc useRunway(port: var Airport, flight: Flight, landing: bool) =
    dec port.runways
    flight.landing = landing
    port.schedule(port.time + (if flight.heavy: 3 else: 2), RunwayFree, flight)

proc runwayFree(port: var Airport, flight: Flight) =
    inc port.runways
    if flight.landing:
        port.schedule(port.time + (if flight.heavy: 65 else: 40), Ready, flight)
    else:
        inc port.airlines[flight.airline].departed

proc divert(port: var Airport) =
    var waiting: seq[Flight]
    for flight in port.landing:
        if flight.deadline < port.time:
            inc port.airlines[flight.airline].diverted
        else:
            waiting.add flight
    port.landing = waiting

proc landNext(port: var Airport) =
    let best = port.landing.mapIt(it.deadline).minIndex
    let flight = port.landing[best]
    port.landing.delete best
    dec port.gates
    inc port.airlines[flight.airline].landed
    port.airlines[flight.airline].delay += port.time - flight.arrival
    port.useRunway(flight, true)

proc leaveNext(port: var Airport) =
    let flight = port.leaving.popFirst()
    inc port.gates
    port.airlines[flight.airline].delay += port.time - flight.ready
    port.useRunway(flight, false)

proc assign(port: var Airport) =
    port.divert()
    port.longestQueue = max(port.longestQueue, port.landing.len)
    if port.time mod 1000 < 50:
        return
    while port.runways > 0:
        if port.landing.len > 0 and port.gates > 0:
            port.landNext()
        elif port.leaving.len > 0:
            port.leaveNext()
        else:
            break

proc run(port: var Airport) =
    while port.events.len > 0:
        let event = port.events.pop()
        port.time = event.time
        case event.kind
        of Arrive: port.landing.add event.flight
        of RunwayFree: port.runwayFree(event.flight)
        of Ready:
            event.flight.ready = port.time
            port.leaving.addLast event.flight
        of StormOver: discard
        port.assign()

var airport = Airport(airlines: AirlineNames.mapIt(Airline(name: it)))
var time = 0
for _ in 1 .. Flights:
    time += random(6)
    let airline = random(6)
    let fuel = 20 + random(40)
    let heavy = random(5) == 0
    airport.schedule(time, Arrive, Flight(airline: airline, arrival: time, deadline: time + fuel, heavy: heavy))
for storm in 0 ..< time div 1000 + 2:
    airport.schedule(storm * 1000 + 50, StormOver)
airport.run()
echo &"""{"airline":<10}{"landed":>8}{"diverted":>10}{"departed":>10}{"delay":>8}"""
for a in airport.airlines.sortedByIt((it.averageDelay, it.name)):
    echo &"{a.name:<10}{a.landed:>8}{a.diverted:>10}{a.departed:>10}{a.averageDelay / 100:>8.2f}"
echo "longest queue ", airport.longestQueue
echo "end ", airport.time
