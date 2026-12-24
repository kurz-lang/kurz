BRACKETS = [[100_000, 0], [300_000, 10], [700_000, 20], [1_500_000, 32], [Float::INFINITY, 45]]
PENSION = 5
HOURS = 160

Employee = Struct.new(:name, :department, :rate, :hours, :children)
Payslip = Struct.new(:employee, :base, :overtime, :pension, :tax, :benefit) do
  def gross = base + overtime
  def net = gross - pension - tax + benefit
end

def tax_on(amount)
  tax = below = 0
  BRACKETS.each do |limit, percent|
    return tax + (amount - below) * percent / 100 if amount <= limit
    tax += (limit - below) * percent / 100
    below = limit
  end
end

def make_payslip(person)
  base = [person.hours, HOURS].min * person.rate
  overtime = [0, person.hours - HOURS].max * person.rate * 3 / 2
  pension = (base + overtime) * PENSION / 100
  tax = tax_on(base + overtime - pension)
  Payslip.new(person, base, overtime, pension, tax, [person.children, 3].min * 5000)
end

def money(cents)
  whole = (cents / 100).to_s.gsub(/(\d)(?=(\d{3})+$)/, '\1,')
  format("%s.%02d", whole, cents % 100)
end

def show(slip)
  person = slip.employee
  puts "#{person.name} (#{person.department}), #{person.hours} hours at #{money(person.rate)}"
  lines = { "base pay" => slip.base, "overtime" => slip.overtime, "pension" => -slip.pension, "tax" => -slip.tax, "children" => slip.benefit }
  lines.each do |label, amount|
    puts format("  %-12s%s%12s", label, amount < 0 ? "-" : " ", money(amount.abs)) if amount != 0
  end
  puts format("  %-12s %12s", "to pay", money(slip.net))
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

dice = Dice.new(11)
FIRST = %w[Ana Bo Cy Dee Eli Fay Gus Hal]
DEPARTMENTS = %w[sales design support code cooking]
people = (1..60_000).map do |i|
  name = "#{FIRST[dice.below(8)]} #{i}"
  Employee.new(name, DEPARTMENTS[dice.below(5)], 1200 + dice.below(9000), 100 + dice.below(100), dice.below(5))
end
slips = people.map { |person| make_payslip(person) }
slips.first(3).each { |slip| show(slip) }
ROW = "%-12s%7s%18s%16s%14s"
puts format(ROW, "department", "people", "gross", "tax", "average net")
slips.group_by { |slip| slip.employee.department }.sort.each do |name, group|
  gross, tax, net = group.sum(&:gross), group.sum(&:tax), group.sum(&:net)
  puts format(ROW, name, group.size, money(gross), money(tax), money(net / group.size))
end
best = slips.min_by(3) { |slip| [-slip.net, slip.employee.name] }
puts "best paid: #{best.map { |slip| "#{slip.employee.name} #{money(slip.net)}" }.join(", ")}"
