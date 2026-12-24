-- Report about a web server log: status codes, paths, addresses, hours, sessions
local SESSION_GAP = 1800
local floor = math.floor

local function seconds(time)
  local day, hour, minute, second = time:match("%d+%-%d+%-(%d+)T(%d+):(%d+):(%d+)")
  return ((tonumber(day) * 24 + tonumber(hour)) * 60 + tonumber(minute)) * 60 + tonumber(second)
end

local function percentile(ordered, percent)
  return ordered[floor((#ordered - 1) * percent / 100) + 1]
end

-- The keys and values as a list of pairs: the largest first, or in order of the keys
local function pairs_of(counts, by_key)
  local list = {}
  for key, count in pairs(counts) do list[#list + 1] = { key = key, count = count } end
  table.sort(list, function(a, b)
    if by_key or a.count == b.count then return a.key < b.key end
    return a.count > b.count
  end)
  return list
end

local broken, sessions, longest = 0, 0, 0
local statuses, sent, hours, times, last_seen, session = {}, {}, {}, {}, {}, {}
for hour = 0, 23 do hours[hour] = 0 end
for line in io.lines(arg[1]) do
  local time, ip, method, path, status, size, took = line:match("^(%S+) (%S+) (%S+) (%S+) (%S+) (%S+) (%S+)$")
  if not time then
    broken = broken + 1
  else
    statuses[status] = (statuses[status] or 0) + 1
    sent[ip] = (sent[ip] or 0) + tonumber(size)
    local hour = tonumber(time:sub(12, 13))
    hours[hour] = hours[hour] + 1
    path = path:match("^[^?]*")
    times[path] = times[path] or {}
    table.insert(times[path], tonumber(took))
    local now = seconds(time)
    if not last_seen[ip] or now - last_seen[ip] > SESSION_GAP then
      sessions = sessions + 1
      session[ip] = 0
    end
    last_seen[ip] = now
    session[ip] = session[ip] + 1
    longest = math.max(longest, session[ip])
  end
end

local everything, used, slow = {}, {}, {}
for path, list in pairs(times) do
  used[path] = #list
  for _, took in ipairs(list) do everything[#everything + 1] = took end
  table.sort(list)
  if #list >= 100 then slow[path] = percentile(list, 95) end
end
table.sort(everything)
print(#everything .. " requests, " .. broken .. " broken lines")
for _, x in ipairs(pairs_of(statuses, true)) do print(("  %s %7d"):format(x.key, x.count)) end
local parts = {}
for i, percent in ipairs({ 50, 90, 99 }) do parts[i] = percent .. "% " .. percentile(everything, percent) .. " ms" end
print("time taken: " .. table.concat(parts, ", "))
print("most used paths")
for i, x in ipairs(pairs_of(used)) do
  if i > 10 then break end
  local sum = 0
  for _, took in ipairs(times[x.key]) do sum = sum + took end
  print(("  %-18s%7d%6d ms"):format(x.key, x.count, floor(sum / x.count)))
end
print("slowest paths")
for i, x in ipairs(pairs_of(slow)) do
  if i > 5 then break end
  print(("  %-18s%7d ms"):format(x.key, x.count))
end
print("most data")
for i, x in ipairs(pairs_of(sent)) do
  if i > 5 then break end
  print(("  %-16s%8d KB"):format(x.key, floor(x.count / 1024)))
end
print("hours")
local most = math.max(hours[0], (table.unpack or unpack)(hours))
for hour = 0, 23 do print(("  %02d %s %d"):format(hour, ("#"):rep(floor(hours[hour] * 40 / most)), hours[hour])) end
print(sessions .. " sessions, the longest has " .. longest .. " requests")
