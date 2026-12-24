FLOORS = 24
CAPACITY = 6

Person = Struct.new(:time, :start, :target)
Lift = Struct.new(:floor, :direction, :riders, :moved)

class Building
  attr_reader :lifts, :waits, :trips

  def initialize(lifts)
    @waiting = Array.new(FLOORS) { [] }
    @lifts = Array.new(lifts) { |i| Lift.new(i * 5, 0, [], 0) }
    @waits = []
    @trips = []
  end

  # People get out, then others get in while there is room
  def stop(lift, time)
    out, lift.riders = lift.riders.partition { |person| person.target == lift.floor }
    out.each { |person| @trips << time - person.time }
    queue = @waiting[lift.floor]
    while queue.any? && lift.riders.size < CAPACITY
      person = queue.shift
      @waits << time - person.time
      lift.riders << person
    end
  end

  # The floors where this lift has something to do
  def goals(lift)
    goals = lift.riders.map(&:target)
    @waiting.each_with_index { |queue, floor| goals << floor if queue.any? } if lift.riders.size < CAPACITY
    goals
  end

  # It goes on in its direction while there is a goal, and otherwise to the nearest one
  def choose(lift)
    goals = goals(lift)
    return 0 if goals.empty?
    return lift.direction if goals.any? { |goal| (goal - lift.floor) * lift.direction > 0 }
    goals.min_by { |goal| [(goal - lift.floor).abs, goal] } <=> lift.floor
  end

  def run(people)
    time = arrived = 0
    while @trips.size < people.size
      while arrived < people.size && people[arrived].time <= time
        @waiting[people[arrived].start] << people[arrived]
        arrived += 1
      end
      @lifts.each do |lift|
        stop(lift, time)
        lift.direction = choose(lift)
        lift.floor += lift.direction
        lift.moved += lift.direction.abs
      end
      time += 1
    end
    time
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

def make_people(dice, count)
  time = 0
  Array.new(count) do
    time += dice.below(5)
    start = dice.below(3) == 0 ? 0 : dice.below(FLOORS)
    Person.new(time, start, (start + 1 + dice.below(FLOORS - 1)) % FLOORS)
  end
end

people = make_people(Dice.new(5), 4000)
puts "#{people.size} people, the last one comes at #{people.last.time}"
(2..5).each do |count|
  building = Building.new(count)
  finish = building.run(people)
  waits, trips = building.waits.sort, building.trips
  puts "#{count} lifts: done at #{finish}"
  puts "  wait: average #{waits.sum / waits.size}, half below #{waits[waits.size / 2]}, longest #{waits.last}"
  puts "  trip: average #{trips.sum / trips.size}, longest #{trips.max}"
  puts "  floors moved: #{building.lifts.map(&:moved).join(" ")}"
end
