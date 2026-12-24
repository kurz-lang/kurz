require "set"

DAYS = %w[Mon Tue Wed Thu Fri]
HOURS = 5
CLASSES = %w[1A 1B 2A 2B 3A]
PLAN = "maths Khan 4
english Lee 4
science Diaz 2 lab
history Moss 2
sport Berg 2 hall
art Cole 2
music Vega 2 hall
coding Diaz 2 lab"
AWAY = { "Khan" => %w[Fri], "Vega" => %w[Mon Tue], "Berg" => %w[Wed] }

Lesson = Struct.new(:group, :subject, :teacher, :room, :slot)

class Timetable
  attr_reader :tries

  def initialize(lessons)
    @lessons = lessons
    @busy = Set.new
    @tries = 0
  end

  # What the lesson takes at that time
  def keys(lesson, day, hour)
    keys = [[lesson.group, day, hour], [lesson.teacher, day, hour], [lesson.group, lesson.subject, day]]
    keys << [lesson.room, day, hour] if lesson.room
    keys
  end

  def free?(lesson, day, hour)
    return false if AWAY[lesson.teacher]&.include?(DAYS[day])
    keys(lesson, day, hour).none? { |key| @busy.include?(key) }
  end

  def options(lesson)
    (0...HOURS).to_a.product(DAYS.each_index.to_a).map(&:reverse).select { |day, hour| free?(lesson, day, hour) }
  end

  # Places the lesson with the fewest options first, and goes back if one has none
  def solve
    lesson, options = @lessons.reject(&:slot).map { |x| [x, options(x)] }.min_by { |_, options| options.size }
    return true unless lesson
    options.each do |day, hour|
      @tries += 1
      keys = keys(lesson, day, hour)
      @busy.merge(keys)
      lesson.slot = [day, hour]
      return true if solve
      @busy.subtract(keys)
      lesson.slot = nil
    end
    false
  end

  def show(group)
    puts (group.ljust(4) + DAYS.map { |day| day.ljust(10) }.join).rstrip
    HOURS.times do |hour|
      cells = DAYS.each_index.map do |day|
        found = @lessons.find { |x| x.group == group && x.slot == [day, hour] }
        (found ? found.subject : "-").ljust(10)
      end
      puts ((hour + 1).to_s.ljust(4) + cells.join).rstrip
    end
  end
end

lessons = CLASSES.flat_map do |group|
  PLAN.lines.flat_map do |line|
    subject, teacher, count, room = line.split
    Array.new(count.to_i) { Lesson.new(group, subject, teacher, room) }
  end
end
table = Timetable.new(lessons)
solved = table.solve
puts "#{lessons.size} lessons, #{solved ? "solved" : "no solution"} after #{table.tries} tries"
CLASSES.each { |group| table.show(group) }
lessons.group_by(&:teacher).sort.each do |teacher, taught|
  days = taught.map { |lesson| lesson.slot[0] }.uniq.sort
  puts "#{teacher}: #{taught.size} hours on #{days.map { |day| DAYS[day] }.join(" ")}"
end
