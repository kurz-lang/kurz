package main

import (
	"cmp"
	"container/heap"
	"fmt"
	"slices"
	"strings"
)

const (
	flightCount = 60000
	runwayCount = 2
	gateCount   = 22
)

type Flight struct {
	airline, arrival, deadline, ready int
	heavy, landing                    bool
}

type Airline struct {
	name                              string
	landed, diverted, departed, delay int
}

func (a *Airline) averageDelay() int {
	return a.delay * 100 / max(1, a.landed)
}

type Kind int

const (
	Arrive Kind = iota
	RunwayFree
	Ready
	StormOver
)

type Event struct {
	time, order int
	kind        Kind
	flight      *Flight
}

type Events []Event

func (e Events) Len() int { return len(e) }
func (e Events) Less(i, j int) bool {
	if e[i].time != e[j].time {
		return e[i].time < e[j].time
	}
	return e[i].order < e[j].order
}
func (e Events) Swap(i, j int) { e[i], e[j] = e[j], e[i] }
func (e *Events) Push(x any)   { *e = append(*e, x.(Event)) }
func (e *Events) Pop() any {
	last := len(*e) - 1
	event := (*e)[last]
	*e = (*e)[:last]
	return event
}

type Airport struct {
	events              Events
	order               int
	landing, leaving    []*Flight
	runways, gates      int
	airlines            []*Airline
	longestQueue, time int
}

var seed = 42

func random(limit int) int {
	seed = (seed*3877 + 29573) % 139968
	return seed * limit / 139968
}

func (p *Airport) schedule(time int, kind Kind, flight *Flight) {
	heap.Push(&p.events, Event{time, p.order, kind, flight})
	p.order++
}

func (p *Airport) useRunway(flight *Flight, landing bool) {
	p.runways--
	flight.landing = landing
	busy := 2
	if flight.heavy {
		busy = 3
	}
	p.schedule(p.time+busy, RunwayFree, flight)
}

func (p *Airport) runwayFree(flight *Flight) {
	p.runways++
	if !flight.landing {
		p.airlines[flight.airline].departed++
		return
	}
	service := 40
	if flight.heavy {
		service = 65
	}
	p.schedule(p.time+service, Ready, flight)
}

func (p *Airport) divert() {
	p.landing = slices.DeleteFunc(p.landing, func(flight *Flight) bool {
		late := flight.deadline < p.time
		if late {
			p.airlines[flight.airline].diverted++
		}
		return late
	})
}

func (p *Airport) landNext() {
	best := 0
	for i, flight := range p.landing {
		if flight.deadline < p.landing[best].deadline {
			best = i
		}
	}
	flight := p.landing[best]
	p.landing = slices.Delete(p.landing, best, best+1)
	p.gates--
	airline := p.airlines[flight.airline]
	airline.landed++
	airline.delay += p.time - flight.arrival
	p.useRunway(flight, true)
}

func (p *Airport) leaveNext() {
	flight := p.leaving[0]
	p.leaving = p.leaving[1:]
	p.gates++
	p.airlines[flight.airline].delay += p.time - flight.ready
	p.useRunway(flight, false)
}

func (p *Airport) assign() {
	p.divert()
	p.longestQueue = max(p.longestQueue, len(p.landing))
	if p.time%1000 < 50 {
		return
	}
	for p.runways > 0 {
		if len(p.landing) > 0 && p.gates > 0 {
			p.landNext()
		} else if len(p.leaving) > 0 {
			p.leaveNext()
		} else {
			break
		}
	}
}

func (p *Airport) run() {
	for p.events.Len() > 0 {
		event := heap.Pop(&p.events).(Event)
		p.time = event.time
		switch event.kind {
		case Arrive:
			p.landing = append(p.landing, event.flight)
		case RunwayFree:
			p.runwayFree(event.flight)
		case Ready:
			event.flight.ready = p.time
			p.leaving = append(p.leaving, event.flight)
		}
		p.assign()
	}
}

func main() {
	port := &Airport{runways: runwayCount, gates: gateCount}
	for _, name := range []string{"Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"} {
		port.airlines = append(port.airlines, &Airline{name: name})
	}
	time := 0
	for range flightCount {
		time += random(6)
		airline := random(6)
		fuel := 20 + random(40)
		heavy := random(5) == 0
		port.schedule(time, Arrive, &Flight{airline: airline, arrival: time, deadline: time + fuel, heavy: heavy})
	}
	for storm := range time/1000 + 2 {
		port.schedule(storm*1000+50, StormOver, nil)
	}
	port.run()
	fmt.Printf("%-10s%8s%10s%10s%8s\n", "airline", "landed", "diverted", "departed", "delay")
	slices.SortFunc(port.airlines, func(a, b *Airline) int {
		return cmp.Or(a.averageDelay()-b.averageDelay(), strings.Compare(a.name, b.name))
	})
	for _, a := range port.airlines {
		fmt.Printf("%-10s%8d%10d%10d%8.2f\n", a.name, a.landed, a.diverted, a.departed, float64(a.averageDelay())/100)
	}
	fmt.Println("longest queue", port.longestQueue)
	fmt.Println("end", port.time)
}
