local FLIGHTS = 60000
local RUNWAYS = 2
local GATES = 22
local AIRLINES = {"Aero", "Borealis", "Condor", "Delta", "Eagle", "Falcon"}

local seed = 42
local function random(limit)
    seed = (seed * 3877 + 29573) % 139968
    return seed * limit // 139968
end

local function before(a, b)
    return a.time < b.time or (a.time == b.time and a.order < b.order)
end

local function push(heap, item)
    local i = #heap + 1
    while i > 1 do
        local parent = i // 2
        if before(heap[parent], item) then
            break
        end
        heap[i] = heap[parent]
        i = parent
    end
    heap[i] = item
end

local function pop(heap)
    local top = heap[1]
    local last = table.remove(heap)
    local size = #heap
    if size == 0 then
        return top
    end
    local i = 1
    while 2 * i <= size do
        local child = 2 * i
        if child < size and before(heap[child + 1], heap[child]) then
            child = child + 1
        end
        if before(last, heap[child]) then
            break
        end
        heap[i] = heap[child]
        i = child
    end
    heap[i] = last
    return top
end

local function average_delay(airline)
    return airline.delay * 100 // math.max(1, airline.landed)
end

local Airport = {}
Airport.__index = Airport

function Airport.new()
    local airlines = {}
    for i, name in ipairs(AIRLINES) do
        airlines[i] = {name = name, landed = 0, diverted = 0, departed = 0, delay = 0}
    end
    return setmetatable({
        events = {}, order = 0, landing = {}, leaving = {}, runways = RUNWAYS, gates = GATES,
        airlines = airlines, longest_queue = 0, time = 0,
    }, Airport)
end

function Airport:schedule(time, kind, flight)
    push(self.events, {time = time, order = self.order, kind = kind, flight = flight})
    self.order = self.order + 1
end

function Airport:use_runway(flight, landing)
    self.runways = self.runways - 1
    flight.landing = landing
    self:schedule(self.time + (flight.heavy and 3 or 2), "runway free", flight)
end

function Airport:runway_free(flight)
    self.runways = self.runways + 1
    if flight.landing then
        self:schedule(self.time + (flight.heavy and 65 or 40), "ready", flight)
    else
        local airline = self.airlines[flight.airline]
        airline.departed = airline.departed + 1
    end
end

function Airport:divert()
    local waiting = {}
    for _, flight in ipairs(self.landing) do
        if flight.deadline < self.time then
            local airline = self.airlines[flight.airline]
            airline.diverted = airline.diverted + 1
        else
            waiting[#waiting + 1] = flight
        end
    end
    self.landing = waiting
end

function Airport:land_next()
    local best = 1
    for i = 2, #self.landing do
        if self.landing[i].deadline < self.landing[best].deadline then
            best = i
        end
    end
    local flight = table.remove(self.landing, best)
    self.gates = self.gates - 1
    local airline = self.airlines[flight.airline]
    airline.landed = airline.landed + 1
    airline.delay = airline.delay + self.time - flight.arrival
    self:use_runway(flight, true)
end

function Airport:leave_next()
    local flight = table.remove(self.leaving, 1)
    self.gates = self.gates + 1
    local airline = self.airlines[flight.airline]
    airline.delay = airline.delay + self.time - flight.ready
    self:use_runway(flight, false)
end

function Airport:assign()
    self:divert()
    self.longest_queue = math.max(self.longest_queue, #self.landing)
    if self.time % 1000 < 50 then
        return
    end
    while self.runways > 0 do
        if #self.landing > 0 and self.gates > 0 then
            self:land_next()
        elseif #self.leaving > 0 then
            self:leave_next()
        else
            break
        end
    end
end

function Airport:run()
    while #self.events > 0 do
        local event = pop(self.events)
        local flight = event.flight
        self.time = event.time
        if event.kind == "arrive" then
            self.landing[#self.landing + 1] = flight
        elseif event.kind == "runway free" then
            self:runway_free(flight)
        elseif event.kind == "ready" then
            flight.ready = self.time
            self.leaving[#self.leaving + 1] = flight
        end
        self:assign()
    end
end

local airport = Airport.new()
local time = 0
for _ = 1, FLIGHTS do
    time = time + random(6)
    local airline = random(6) + 1
    local fuel = 20 + random(40)
    local heavy = random(5) == 0
    airport:schedule(time, "arrive", {airline = airline, arrival = time, deadline = time + fuel, heavy = heavy, landing = true, ready = 0})
end
for storm = 0, time // 1000 + 1 do
    airport:schedule(storm * 1000 + 50, "storm over")
end
airport:run()
print(string.format("%-10s%8s%10s%10s%8s", "airline", "landed", "diverted", "departed", "delay"))
table.sort(airport.airlines, function(a, b)
    if average_delay(a) ~= average_delay(b) then
        return average_delay(a) < average_delay(b)
    end
    return a.name < b.name
end)
for _, a in ipairs(airport.airlines) do
    print(string.format("%-10s%8d%10d%10d%8.2f", a.name, a.landed, a.diverted, a.departed, average_delay(a) / 100))
end
print("longest queue " .. airport.longest_queue)
print("end " .. airport.time)
