-- Chess moves on a 10 x 12 board: counts positions and searches for the best move
-- (without castling and en passant; a pawn always becomes a queen)
local EMPTY, PAWN, KNIGHT, BISHOP, ROOK, QUEEN, KING, OUTSIDE = 0, 1, 2, 3, 4, 5, 6, 7 -- black pieces are negative
local VALUES = { 100, 320, 330, 500, 900, 20000 }
local KNIGHT_STEPS = { -21, -19, -12, -8, 8, 12, 19, 21 }
local KING_STEPS = { -11, -10, -9, -1, 1, 9, 10, 11 }
local STEPS = { {}, KNIGHT_STEPS, { -11, -9, 9, 11 }, { -10, -1, 1, 10 }, KING_STEPS, KING_STEPS }
local STRAIGHT = { [-10] = true, [-1] = true, [1] = true, [10] = true }
local floor, min, max, abs = math.floor, math.min, math.max, math.abs
local SQUARES = {}
for row = 2, 9 do
  for column = 1, 8 do SQUARES[#SQUARES + 1] = row * 10 + column end
end

local function square_name(square)
  local column = square % 10
  return ("abcdefgh"):sub(column, column) .. 10 - floor(square / 10)
end

local Board = {}
Board.__index = Board

function Board.new(text)
  local squares = {}
  for i = 0, 119 do squares[i] = OUTSIDE end
  local square = 21
  for c in text:gmatch(".") do
    if c == "/" then
      square = square + 2
    elseif c:match("%d") then
      for _ = 1, tonumber(c) do
        squares[square] = EMPTY
        square = square + 1
      end
    else
      local piece = ("pnbrqk"):find(c:lower())
      squares[square] = c:match("%u") and piece or -piece
      square = square + 1
    end
  end
  return setmetatable({ squares = squares }, Board)
end

-- All moves of a side, also those that leave its king attacked: start, end, start, end ...
function Board:moves(side)
  local squares, found, n = self.squares, {}, 0
  local function add(from, to)
    found[n + 1], found[n + 2] = from, to
    n = n + 2
  end
  for _, start in ipairs(SQUARES) do
    local piece = squares[start] * side
    if piece == PAWN then
      local step = -10 * side
      if squares[start + step] == EMPTY then
        add(start, start + step)
        if floor(start / 10) == (side > 0 and 8 or 3) and squares[start + 2 * step] == EMPTY then
          add(start, start + 2 * step)
        end
      end
      for to = start + step - 1, start + step + 1, 2 do
        if squares[to] ~= OUTSIDE and squares[to] * side < 0 then add(start, to) end
      end
    elseif piece > 0 then
      for _, step in ipairs(STEPS[piece]) do
        local to = start + step
        while squares[to] ~= OUTSIDE and squares[to] * side <= 0 do
          add(start, to)
          if squares[to] ~= EMPTY or piece == KNIGHT or piece == KING then break end
          to = to + step
        end
      end
    end
  end
  return found
end

function Board:attacked(square, by)
  local squares = self.squares
  if squares[square + 10 * by - 1] == PAWN * by or squares[square + 10 * by + 1] == PAWN * by then return true end
  for _, step in ipairs(KNIGHT_STEPS) do
    if squares[square + step] == KNIGHT * by then return true end
  end
  for _, step in ipairs(KING_STEPS) do
    local to = square + step
    if squares[to] == KING * by then return true end
    while squares[to] == EMPTY do to = to + step end
    local piece = squares[to] * by
    if squares[to] ~= OUTSIDE and (piece == QUEEN or piece == (STRAIGHT[step] and ROOK or BISHOP)) then return true end
  end
  return false
end

-- Gives the pieces to put back
function Board:make(from, to)
  local squares = self.squares
  local piece, taken = squares[from], squares[to]
  local row = floor(to / 10)
  squares[from] = EMPTY
  squares[to] = abs(piece) == PAWN and (row == 2 or row == 9) and piece * QUEEN or piece
  return piece, taken
end

function Board:undo(from, to, piece, taken)
  self.squares[from], self.squares[to] = piece, taken
end

function Board:in_check(side)
  local square = 21
  while self.squares[square] ~= KING * side do square = square + 1 end
  return self:attacked(square, -side)
end

function Board:count(side, depth)
  if depth == 0 then return 1 end
  local total, moves = 0, self:moves(side)
  for i = 1, #moves, 2 do
    local from, to = moves[i], moves[i + 1]
    local piece, taken = self:make(from, to)
    if not self:in_check(side) then total = total + self:count(-side, depth - 1) end
    self:undo(from, to, piece, taken)
  end
  return total
end

-- Material, and a bonus for pieces near the middle
function Board:score(side)
  local total = 0
  for _, square in ipairs(SQUARES) do
    local piece = self.squares[square]
    if piece ~= EMPTY then
      local row, column = floor(square / 10) - 2, square % 10 - 1
      local value = VALUES[abs(piece)] + min(row, 7 - row) + min(column, 7 - column)
      total = total + (piece > 0 and value or -value)
    end
  end
  return total * side
end

-- The best score and its move, or no move if there is none
function Board:search(side, depth, low, high)
  if depth == 0 then return self:score(side) end
  local best_from, best_to
  local moves = self:moves(side)
  for i = 1, #moves, 2 do
    local from, to = moves[i], moves[i + 1]
    local piece, taken = self:make(from, to)
    if not self:in_check(side) then
      local score = -self:search(-side, depth - 1, -high, -low)
      if not best_from or score > low then best_from, best_to = from, to end
      low = max(low, score)
    end
    self:undo(from, to, piece, taken)
    if low >= high then break end
  end
  if not best_from then return self:in_check(side) and -30000 - depth or 0 end
  return low, best_from, best_to
end

for _, test in ipairs({
  { "start", "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR", 3 },
  { "middle", "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R", 2 },
  { "pawns", "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8", 4 },
  { "mate", "6k1/5ppp/8/8/8/8/5PPP/3R2K1", 3 },
}) do
  local board, counts = Board.new(test[2]), {}
  for depth = 1, test[3] do counts[depth] = board:count(1, depth) end
  local score, from, to = board:search(1, 3, -100000, 100000)
  print(("%s: %s, best %s%s with %d"):format(test[1], table.concat(counts, " "), square_name(from), square_name(to), score))
end
