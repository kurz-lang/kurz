# Compares two texts line by line and shows the changes like diff -u
CONTEXT = 3
Change = Struct.new(:sign, :line)

# table[i][j] is the length of the longest common part of old[i..] and new[j..]
def common_lengths(old, new)
  table = Array.new(old.size + 1) { [0] * (new.size + 1) }
  (old.size - 1).downto(0) do |i|
    row, below, line = table[i], table[i + 1], old[i]
    (new.size - 1).downto(0) do |j|
      row[j] =
        if line == new[j] then below[j + 1] + 1
        else below[j] >= row[j + 1] ? below[j] : row[j + 1]
        end
    end
  end
  table
end

def compare(old, new)
  numbers = Hash.new { |hash, line| hash[line] = hash.size }
  a, b = old.map { |line| numbers[line] }, new.map { |line| numbers[line] }
  table = common_lengths(a, b)
  changes, i, j = [], 0, 0
  while i < a.size || j < b.size
    if i < a.size && j < b.size && a[i] == b[j]
      changes << Change.new(" ", old[i])
      i += 1
      j += 1
    elsif j == b.size || i < a.size && table[i + 1][j] >= table[i][j + 1]
      changes << Change.new("-", old[i])
      i += 1
    else
      changes << Change.new("+", new[j])
      j += 1
    end
  end
  changes
end

# Prints each group of changes with the lines around it
def show(changes)
  changed = changes.each_index.select { |i| changes[i].sign != " " }
  old_line, new_line, at = 1, 1, 0
  groups = changed.slice_when { |a, b| b - a > 2 * CONTEXT }.to_a
  groups.each do |group|
    start, stop = [group.first - CONTEXT, 0].max, [group.last + CONTEXT + 1, changes.size].min
    old_line += start - at
    new_line += start - at
    part = changes[start...stop]
    old_count, new_count = part.count { |c| c.sign != "+" }, part.count { |c| c.sign != "-" }
    puts "@@ -#{old_line},#{old_count} +#{new_line},#{new_count} @@"
    part.each { |c| puts c.sign + c.line }
    old_line += old_count
    new_line += new_count
    at = stop
  end
  groups.size
end

lines = File.readlines(ARGV[0], chomp: true)
middle = lines.index("=====")
changes = compare(lines[...middle], lines[middle + 1..])
groups = show(changes)
added, removed = changes.count { |c| c.sign == "+" }, changes.count { |c| c.sign == "-" }
puts "#{groups} groups, #{added} lines added, #{removed} removed, #{changes.size - added - removed} the same"
