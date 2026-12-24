# Report about a web server log: status codes, paths, addresses, hours, sessions
SESSION_GAP = 1800

def seconds(time)
  day, hour, minute, second = [8, 11, 14, 17].map { |i| time[i, 2].to_i }
  ((day * 24 + hour) * 60 + minute) * 60 + second
end

def percentile(ordered, percent) = ordered[(ordered.size - 1) * percent / 100]
def top(counts, many) = counts.sort_by { |key, count| [-count, key] }.first(many)

broken = sessions = longest = 0
statuses, sent, session = Hash.new(0), Hash.new(0), Hash.new(0)
hours = [0] * 24
times = Hash.new { |hash, path| hash[path] = [] }
last_seen = {}
File.foreach(ARGV[0]) do |line|
  parts = line.split
  if parts.size != 7
    broken += 1
    next
  end
  time, ip, _, path, status, size, took = parts
  statuses[status] += 1
  sent[ip] += size.to_i
  hours[time[11, 2].to_i] += 1
  times[path[/\A[^?]*/]] << took.to_i
  now = seconds(time)
  if !last_seen[ip] || now - last_seen[ip] > SESSION_GAP
    sessions += 1
    session[ip] = 0
  end
  last_seen[ip] = now
  session[ip] += 1
  longest = [longest, session[ip]].max
end

everything = times.values.flatten.sort
puts "#{everything.size} requests, #{broken} broken lines"
statuses.sort.each { |status, count| puts format("  %s %7d", status, count) }
puts "time taken: " + [50, 90, 99].map { |p| "#{p}% #{percentile(everything, p)} ms" }.join(", ")
puts "most used paths"
top(times.transform_values(&:size), 10).each do |path, count|
  puts format("  %-18s%7d%6d ms", path, count, times[path].sum / count)
end
puts "slowest paths"
slow = times.select { |_, list| list.size >= 100 }.transform_values { |list| percentile(list.sort, 95) }
top(slow, 5).each { |path, took| puts format("  %-18s%7d ms", path, took) }
puts "most data"
top(sent, 5).each { |ip, size| puts format("  %-16s%8d KB", ip, size / 1024) }
puts "hours"
hours.each_with_index { |count, hour| puts format("  %02d %s %d", hour, "#" * (count * 40 / hours.max), count) }
puts "#{sessions} sessions, the longest has #{longest} requests"
