local FLOORS = 24
local CAPACITY = 6

local Building = {}
Building.__index = Building

function Building.new(count)
  local waiting, lifts = {}, {}
  for floor = 0, FLOORS - 1 do waiting[floor] = {} end
  for i = 1, count do lifts[i] = { floor = (i - 1) * 5, direction = 0, riders = {}, moved = 0 } end
  return setmetatable({ waiting = waiting, lifts = lifts, waits = {}, trips = {} }, Building)
end

-- People get out, then others get in while there is room
function Building:stop(lift, time)
  local riders = {}
  for _, person in ipairs(lift.riders) do
    if person.target == lift.floor then
      table.insert(self.trips, time - person.time)
    else
      table.insert(riders, person)
    end
  end
  local queue = self.waiting[lift.floor]
  while #queue > 0 and #riders < CAPACITY do
    local person = table.remove(queue, 1)
    table.insert(self.waits, time - person.time)
    table.insert(riders, person)
  end
  lift.riders = riders
end

-- The floors where this lift has something to do
function Building:goals(lift)
  local goals = {}
  for i, person in ipairs(lift.riders) do goals[i] = person.target end
  if #lift.riders < CAPACITY then
    for floor = 0, FLOORS - 1 do
      if #self.waiting[floor] > 0 then table.insert(goals, floor) end
    end
  end
  return goals
end

-- It goes on in its direction while there is a goal, and otherwise to the nearest one
function Building:choose(lift)
  local nearest, distance
  for _, goal in ipairs(self:goals(lift)) do
    if (goal - lift.floor) * lift.direction > 0 then return lift.direction end
    local far = math.abs(goal - lift.floor)
    if not nearest or far < distance or far == distance and goal < nearest then nearest, distance = goal, far end
  end
  if not nearest or distance == 0 then return 0 end
  return nearest > lift.floor and 1 or -1
end

function Building:run(people)
  local time, arrived = 0, 1
  while #self.trips < #people do
    while arrived <= #people and people[arrived].time <= time do
      table.insert(self.waiting[people[arrived].start], people[arrived])
      arrived = arrived + 1
    end
    for _, lift in ipairs(self.lifts) do
      self:stop(lift, time)
      lift.direction = self:choose(lift)
      lift.floor = lift.floor + lift.direction
      lift.moved = lift.moved + math.abs(lift.direction)
    end
    time = time + 1
  end
  return time
end

local state = 5
local function below(limit)
  state = state * 48271 % 2147483647
  return state % limit
end

local function make_people(count)
  local people, time = {}, 0
  for i = 1, count do
    time = time + below(5)
    local start = below(3) == 0 and 0 or below(FLOORS)
    local target = (start + 1 + below(FLOORS - 1)) % FLOORS
    people[i] = { time = time, start = start, target = target }
  end
  return people
end

local function average(numbers)
  local sum = 0
  for _, x in ipairs(numbers) do sum = sum + x end
  return math.floor(sum / #numbers)
end

local people = make_people(4000)
print(string.format("%d people, the last one comes at %d", #people, people[#people].time))
for count = 2, 5 do
  local building = Building.new(count)
  local finish = building:run(people)
  local waits, trips, moved = building.waits, building.trips, {}
  table.sort(waits)
  table.sort(trips)
  for i, lift in ipairs(building.lifts) do moved[i] = lift.moved end
  print(string.format("%d lifts: done at %d", count, finish))
  print(string.format("  wait: average %d, half below %d, longest %d", average(waits), waits[#waits / 2 + 1], waits[#waits]))
  print(string.format("  trip: average %d, longest %d", average(trips), trips[#trips]))
  print("  floors moved: " .. table.concat(moved, " "))
end
