class Rational
  def show = denominator == 1 ? numerator.to_s : to_s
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

# Turns the left part of the rows into ones on the diagonal, and gives the determinant of it
def reduce(rows)
  determinant = 1r
  rows.each_index do |i|
    pivot = (i...rows.size).find { |r| rows[r][i] != 0 }
    return 0r unless pivot
    if pivot != i
      rows[i], rows[pivot] = rows[pivot], rows[i]
      determinant = -determinant
    end
    first = rows[i][i]
    determinant *= first
    rows[i] = rows[i].map { |x| x / first }
    rows.each_index do |r|
      times = rows[r][i]
      rows[r] = rows[r].zip(rows[i]).map { |x, y| x - times * y } if r != i && times != 0
    end
  end
  determinant
end

def solve(matrix, right)
  rows = matrix.zip(right).map { |row, value| row + [value] }
  determinant = reduce(rows)
  [determinant, rows.map(&:last)]
end

def inverse(matrix)
  size = matrix.size
  rows = matrix.each_with_index.map { |row, i| row + Array.new(size) { |j| i == j ? 1r : 0r } }
  determinant = reduce(rows)
  [determinant, rows.map { |row| row.last(size) }]
end

def multiply(a, b)
  a.map { |row| b.transpose.map { |column| row.zip(column).sum { |x, y| x * y } } }
end

def show(matrix)
  width = matrix.flatten.map { |x| x.show.size }.max
  matrix.each { |row| puts "  #{row.map { |x| x.show.rjust(width) }.join(" ")}" }
end

def numbers(text) = text.split("/").map { |row| row.split.map(&:to_r) }

determinant, answer = solve(numbers("2 1 -1/-3 -1 2/-2 1 2"), [8r, -11r, -3r])
puts "determinant #{determinant.show}, answer #{answer.map(&:show).join(" ")}"
matrix = numbers("0 2 1 3/4 1 0 1/2 5 3 1/1 1 2 2")
determinant, other = inverse(matrix)
puts "determinant #{determinant.show}, inverse:"
show(other)
puts "times the matrix:"
show(multiply(matrix, other))
puts "determinant #{solve(numbers("1 2/2 4"), [1r, 2r])[0].show}"

dice = Dice.new(21)
total, singular, largest = 0r, 0, 0
3000.times do
  matrix = Array.new(4) { Array.new(4) { (dice.below(9) - 4).to_r } }
  determinant, answer = solve(matrix, Array.new(4) { dice.below(9).to_r })
  if determinant == 0
    singular += 1
    next
  end
  largest = [largest, *answer.map(&:denominator)].max
  total += determinant.abs
end
puts "#{singular} without an answer, largest denominator #{largest}, determinants together #{total.show}"
