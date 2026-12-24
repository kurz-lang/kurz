# Chess moves on a 10 x 12 board: counts positions and searches for the best move
# (without castling and en passant; a pawn always becomes a queen)
EMPTY, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING, OUTSIDE = *0..7 # black pieces are negative
VALUES = [0, 100, 320, 330, 500, 900, 20000]
KNIGHT_STEPS = [-21, -19, -12, -8, 8, 12, 19, 21]
KING_STEPS = [-11, -10, -9, -1, 1, 9, 10, 11]
BISHOP_STEPS = [-11, -9, 9, 11]
ROOK_STEPS = [-10, -1, 1, 10]
STEPS = [[], [], KNIGHT_STEPS, BISHOP_STEPS, ROOK_STEPS, KING_STEPS, KING_STEPS]
SQUARES = (2..9).flat_map { |row| (1..8).map { |column| row * 10 + column } }

def square_name(square) = "#{"abcdefgh"[square % 10 - 1]}#{10 - square / 10}"

class Board
  def initialize(text)
    @squares = [OUTSIDE] * 120
    square = 21
    text.each_char do |c|
      case c
      when "/" then square += 2
      when /\d/
        c.to_i.times do
          @squares[square] = EMPTY
          square += 1
        end
      else
        piece = "pnbrqk".index(c.downcase) + 1
        @squares[square] = c == c.upcase ? piece : -piece
        square += 1
      end
    end
  end

  # All moves of a side, also those that leave its king attacked
  def moves(side)
    squares, found = @squares, []
    SQUARES.each do |start|
      piece = squares[start] * side
      next if piece <= 0
      if piece == PAWN
        step = -10 * side
        if squares[start + step] == EMPTY
          found << [start, start + step]
          first_row = side > 0 ? 8 : 3
          found << [start, start + 2 * step] if start / 10 == first_row && squares[start + 2 * step] == EMPTY
        end
        [start + step - 1, start + step + 1].each do |to|
          found << [start, to] if squares[to] != OUTSIDE && squares[to] * side < 0
        end
      else
        STEPS[piece].each do |step|
          to = start + step
          while squares[to] != OUTSIDE && squares[to] * side <= 0
            found << [start, to]
            break if squares[to] != EMPTY || piece == KNIGHT || piece == KING
            to += step
          end
        end
      end
    end
    found
  end

  def attacked?(square, by)
    squares = @squares
    return true if squares[square + 10 * by - 1] == PAWN * by || squares[square + 10 * by + 1] == PAWN * by
    return true if KNIGHT_STEPS.any? { |step| squares[square + step] == KNIGHT * by }
    KING_STEPS.each do |step|
      to = square + step
      return true if squares[to] == KING * by
      to += step while squares[to] == EMPTY
      piece = squares[to] * by
      slider = ROOK_STEPS.include?(step) ? ROOK : BISHOP
      return true if squares[to] != OUTSIDE && (piece == QUEEN || piece == slider)
    end
    false
  end

  # Makes a move while the block runs
  def with_move(from, to)
    piece, taken = @squares[from], @squares[to]
    @squares[from] = EMPTY
    @squares[to] = piece.abs == PAWN && (to / 10 == 2 || to / 10 == 9) ? piece * QUEEN : piece
    yield
    @squares[from], @squares[to] = piece, taken
  end

  def in_check?(side) = attacked?(@squares.index(KING * side), -side)

  def count(side, depth)
    return 1 if depth == 0
    total = 0
    moves(side).each do |from, to|
      with_move(from, to) { total += count(-side, depth - 1) unless in_check?(side) }
    end
    total
  end

  # Material, and a bonus for pieces near the middle
  def score(side)
    total = 0
    SQUARES.each do |square|
      piece = @squares[square]
      next if piece == EMPTY
      row, column = square / 10 - 2, square % 10 - 1
      bonus = [row, 7 - row].min + [column, 7 - column].min
      total += piece > 0 ? VALUES[piece] + bonus : -VALUES[-piece] - bonus
    end
    total * side
  end

  # The best score and its move, or nil if there is no move
  def search(side, depth, low, high)
    return score(side), nil if depth == 0
    best = nil
    moves(side).each do |from, to|
      with_move(from, to) do
        unless in_check?(side)
          score = -search(-side, depth - 1, -high, -low)[0]
          best = [from, to] if !best || score > low
          low = score if score > low
        end
      end
      break if low >= high
    end
    return in_check?(side) ? -30000 - depth : 0, nil unless best
    [low, best]
  end
end

[
  ["start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3],
  ["middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2],
  ["pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4],
  ["mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3]
].each do |name, text, depth|
  board = Board.new(text)
  counts = (1..depth).map { |d| board.count(1, d) }.join(" ")
  score, move = board.search(1, 3, -100000, 100000)
  puts "#{name}: #{counts}, best #{move.map { |square| square_name(square) }.join} with #{score}"
end
