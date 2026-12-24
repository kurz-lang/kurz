require "csv"

SETTINGS = "
; what the columns of the file must hold
[report]
title = Orders of the week
group = city
sum = total

[column id]
type = int
min = 1

[column city]
type = text
required = yes

[column item]
type = text

[column total]
type = decimal
min = 0
max = 500
"
DATA_ROWS = 'id,city,item,total
1,Oslo,"Lamp, small",19.90
2,Lima,Desk,120
x3,Oslo,Chair,45.5
4,,Pen,0.50
5,Lima,"The ""big"" one",700
6,Oslo,Cup,-3
7,Rome,Map
8,Oslo,Radio,60.25'

Column = Struct.new(:name, :type, :required, :low, :high)

def read_settings(text)
  settings = {}
  section = nil
  text.each_line(chomp: true) do |line|
    case line
    when /^\[(.+)\]$/ then section = settings[$1] = {}
    when /^;/ then next
    when /^(\w+) *= *(.*)$/ then section[$1] = $2
    end
  end
  settings
end

def read_columns(settings)
  columns = {}
  settings.each do |section, part|
    next unless section.start_with?("column ")
    name = section.delete_prefix("column ")
    columns[name] = Column.new(name, part["type"], part["required"] == "yes", part["min"]&.to_f, part["max"]&.to_f)
  end
  columns
end

# What is wrong with a value, or nil
def problem_with(column, value)
  if value.nil? || value.empty?
    return column.required ? "#{column.name} is empty" : nil
  end
  return if column.type == "text"
  whole = column.type == "int"
  number = whole ? Integer(value, 10, exception: false) : Float(value, exception: false)
  return "#{column.name} is not #{whole ? "a whole number" : "a number"}: #{value}" unless number
  return "#{column.name} is below #{format("%g", column.low)}: #{value}" if column.low && number < column.low
  "#{column.name} is above #{format("%g", column.high)}: #{value}" if column.high && number > column.high
end

def check(text, columns)
  good, problems = [], []
  names, *rows = CSV.parse(text)
  rows.each_with_index do |row, i|
    if row.size != names.size
      problems << "line #{i + 2}: #{row.size} values instead of #{names.size}"
      next
    end
    found = names.zip(row).filter_map { |name, value| problem_with(columns[name], value) }
    if found.any?
      problems << "line #{i + 2}: #{found.join("; ")}"
    else
      good << names.zip(row).to_h
    end
  end
  [good, problems]
end

def report(rows, settings)
  title, group, total = settings.values_at("title", "group", "sum")
  puts title, "-" * title.size
  rows.group_by { |row| row[group] }.sort.each do |name, part|
    puts format("%-8s%6d%14.2f", name, part.size, part.sum { |row| row[total].to_f })
  end
end

class Dice
  def initialize(state)
    @state = state
  end

  def below(limit)
    @state = @state * 48271 % 2147483647
    @state % limit
  end
end

settings = read_settings(SETTINGS)
columns = read_columns(settings)
rows, problems = check(DATA_ROWS, columns)
report(rows, settings["report"])
puts problems
puts "items: #{rows.map { |row| row["item"] }.join(" / ")}"

dice = Dice.new(9)
CITIES = ["Oslo", "Lima", "Rome", "Bonn", ""]
lines = ["id,city,item,total"]
(1..60_000).each do |i|
  city = CITIES[dice.below(5)]
  lines << %(#{i},#{city},"Thing ""#{dice.below(100)}"", new",#{dice.below(60000) / 100}.25)
end
rows, problems = check(lines.join("\n"), columns)
report(rows, settings["report"])
puts "#{rows.size} good rows, #{problems.size} problems, the last one: #{problems.last}"
