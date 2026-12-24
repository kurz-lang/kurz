DAILY_LIMIT = 90_000

class Refused < StandardError; end

Account = Struct.new(:name, :overdraft, :balance, :sent_today, :last_day, :moves)

class Bank
  attr_reader :accounts

  def initialize
    @accounts = {}
  end

  def open(name, overdraft, balance)
    @accounts[name] = Account.new(name, overdraft, balance, 0, 0, [])
  end

  def find(name)
    @accounts[name] or raise Refused, "unknown account"
  end

  def transfer(day, source, target, amount)
    a, b = find(source), find(target)
    raise Refused, "same account" if a.equal?(b)
    raise Refused, "not enough money" if a.balance - amount < -a.overdraft
    a.last_day, a.sent_today = day, 0 if a.last_day != day
    raise Refused, "daily limit" if a.sent_today + amount > DAILY_LIMIT
    a.sent_today += amount
    a.balance -= amount
    b.balance += amount
    a.moves << [day, "to #{target}", -amount, a.balance]
    b.moves << [day, "from #{source}", amount, b.balance]
  end
end

def money(cents) = format("%s%d.%02d", cents < 0 ? "-" : "", *cents.abs.divmod(100))

def statement(account, count)
  puts "Statement for #{account.name}"
  account.moves.last(count).each do |day, text, amount, balance|
    puts format("  day %-4d%-12s%10s%12s", day, text, money(amount), money(balance))
  end
  amounts = account.moves.map { |move| move[2] }
  received, sent = amounts.select(&:positive?).sum, -amounts.select(&:negative?).sum
  puts "  #{amounts.size} moves, received #{money(received)}, sent #{money(sent)}"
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

dice = Dice.new(7)
bank = Bank.new
40.times { |i| bank.open("acc#{i}", dice.below(5) * 10000, 50000 + dice.below(100000)) }
start = bank.accounts.values.sum(&:balance)
refused = Hash.new(0)
done = 0
200_000.times do |i|
  source, target = "acc#{dice.below(41)}", "acc#{dice.below(40)}"
  bank.transfer(i / 400 + 1, source, target, dice.below(30000) + 1)
  done += 1
rescue Refused => problem
  refused[problem.message] += 1
end
puts "#{done} transfers done"
refused.sort.each { |reason, count| puts format("%6d refused: %s", count, reason) }
statement(bank.find("acc7"), 5)
statement(bank.find("acc12"), 3)
richest = bank.accounts.values.min_by(3) { |a| [-a.balance, a.name] }
puts "richest: #{richest.map { |a| "#{a.name} #{money(a.balance)}" }.join(", ")}"
puts "money is #{bank.accounts.values.sum(&:balance) == start ? "all there" : "lost"}"
