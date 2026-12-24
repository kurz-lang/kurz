local DAYS = { "Mon", "Tue", "Wed", "Thu", "Fri" }
local HOURS = 5
local CLASSES = { "1A", "1B", "2A", "2B", "3A" }
local PLAN = [[maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab]]
local AWAY = { Khan = { Fri = true }, Vega = { Mon = true, Tue = true }, Berg = { Wed = true } }

local Timetable = {}
Timetable.__index = Timetable

function Timetable.new(lessons)
  return setmetatable({ lessons = lessons, busy = {}, tries = 0 }, Timetable)
end

-- What the lesson takes at that time
local function keys(lesson, day, hour)
  local time = " " .. day .. " " .. hour
  local found = { lesson.group .. time, lesson.teacher .. time, lesson.group .. " " .. lesson.subject .. " " .. day }
  if lesson.room then table.insert(found, lesson.room .. time) end
  return found
end

function Timetable:is_free(lesson, day, hour)
  if AWAY[lesson.teacher] and AWAY[lesson.teacher][DAYS[day]] then return false end
  for _, key in ipairs(keys(lesson, day, hour)) do
    if self.busy[key] then return false end
  end
  return true
end

function Timetable:options(lesson)
  local options = {}
  for hour = 1, HOURS do
    for day = 1, #DAYS do
      if self:is_free(lesson, day, hour) then table.insert(options, { day = day, hour = hour }) end
    end
  end
  return options
end

-- Places the lesson with the fewest options first, and goes back if one has none
function Timetable:solve()
  local best, best_options
  for _, lesson in ipairs(self.lessons) do
    if not lesson.slot then
      local options = self:options(lesson)
      if not best or #options < #best_options then best, best_options = lesson, options end
    end
  end
  if not best then return true end
  for _, slot in ipairs(best_options) do
    self.tries = self.tries + 1
    local taken = keys(best, slot.day, slot.hour)
    for _, key in ipairs(taken) do self.busy[key] = true end
    best.slot = slot
    if self:solve() then return true end
    for _, key in ipairs(taken) do self.busy[key] = nil end
    best.slot = nil
  end
  return false
end

local function show_row(first, cells)
  local row = string.format("%-4s", first)
  for _, cell in ipairs(cells) do row = row .. string.format("%-10s", cell) end
  print((row:gsub(" +$", "")))
end

function Timetable:show(group)
  show_row(group, DAYS)
  for hour = 1, HOURS do
    local cells = {}
    for day = 1, #DAYS do cells[day] = "-" end
    for _, lesson in ipairs(self.lessons) do
      if lesson.group == group and lesson.slot.hour == hour then cells[lesson.slot.day] = lesson.subject end
    end
    show_row(hour, cells)
  end
end

local lessons = {}
for _, group in ipairs(CLASSES) do
  for subject, teacher, count, room in PLAN:gmatch("(%a+) (%a+) (%d+) ?(%a*)") do
    for _ = 1, tonumber(count) do
      table.insert(lessons, { group = group, subject = subject, teacher = teacher, room = room ~= "" and room or nil })
    end
  end
end
local timetable = Timetable.new(lessons)
local solved = timetable:solve()
print(string.format("%d lessons, %s after %d tries", #lessons, solved and "solved" or "no solution", timetable.tries))
for _, group in ipairs(CLASSES) do timetable:show(group) end
local teachers, taught = {}, {}
for _, lesson in ipairs(lessons) do
  local name = lesson.teacher
  if not taught[name] then
    taught[name] = { count = 0, days = {} }
    table.insert(teachers, name)
  end
  taught[name].count = taught[name].count + 1
  taught[name].days[lesson.slot.day] = true
end
table.sort(teachers)
for _, teacher in ipairs(teachers) do
  local days = {}
  for day, name in ipairs(DAYS) do
    if taught[teacher].days[day] then table.insert(days, name) end
  end
  print(string.format("%s: %d hours on %s", teacher, taught[teacher].count, table.concat(days, " ")))
end
