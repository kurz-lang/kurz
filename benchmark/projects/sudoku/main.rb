# Solves sudokus: always tries the empty cell with the fewest possible digits
class Sudoku
  attr_reader :solution, :tries

  def initialize(text)
    @cells = [0] * 81
    @rows, @columns, @boxes = Array.new(3) { Array.new(9) { [false] * 10 } }
    @tries = 0
    text.each_char.with_index { |c, cell| put(cell, c.to_i, true) if c != "0" }
  end

  def put(cell, digit, is_there)
    row, column = cell.divmod(9)
    @cells[cell] = is_there ? digit : 0
    @rows[row][digit] = @columns[column][digit] = @boxes[row / 3 * 3 + column / 3][digit] = is_there
  end

  def possible(cell)
    row, column = cell.divmod(9)
    in_row, in_column, in_box = @rows[row], @columns[column], @boxes[row / 3 * 3 + column / 3]
    (1..9).reject { |d| in_row[d] || in_column[d] || in_box[d] }
  end

  # How many solutions there are, but at most 2
  def solve
    best_cell = best = nil
    81.times do |cell|
      next if @cells[cell] != 0
      digits = possible(cell)
      if !best || digits.size < best.size
        best_cell, best = cell, digits
        break if digits.size < 2
      end
    end
    unless best
      @solution = @cells.join
      return 1
    end
    found = 0
    best.each do |digit|
      @tries += 1
      put(best_cell, digit, true)
      found += solve
      put(best_cell, digit, false)
      break if found > 1
    end
    found
  end
end

total = 0
File.foreach(ARGV[0], chomp: true).with_index(1) do |line, number|
  sudoku = Sudoku.new(line)
  found = sudoku.solve
  total += sudoku.tries
  if number == 1
    sudoku.solution.chars.each_slice(9).with_index do |digits, row|
      puts "------+-------+------" if row == 3 || row == 6
      puts digits.each_slice(3).map { |three| three.join(" ") }.join(" | ")
    end
  end
  puts format("%2d %s %s, %d tries", number, sudoku.solution, found == 1 ? "one solution" : "more solutions", sudoku.tries)
end
puts "#{total} tries"
