-- A small neural network that learns whether a point lies inside a ring
local INPUTS, HIDDEN = 4, 16
local RATE = 0.02

local state = 2026
-- A random number from -1 to 1
local function random()
  state = state * 16807 % 2147483647
  return state / 1073741823.5 - 1
end

local Layer = {}
Layer.__index = Layer

function Layer.new(inputs, outputs)
  local weights, biases = {}, {}
  for o = 1, outputs do
    weights[o], biases[o] = {}, 0
    for i = 1, inputs do weights[o][i] = random() * 0.5 end
  end
  return setmetatable({ weights = weights, biases = biases }, Layer)
end

function Layer:forward(values)
  local result = {}
  for o, weights in ipairs(self.weights) do
    local total = self.biases[o]
    for i = 1, #values do total = total + weights[i] * values[i] end
    result[o] = total
  end
  return result
end

-- Changes the weights and gives the error of each input
function Layer:learn(values, errors)
  local back = {}
  for i = 1, #values do back[i] = 0 end
  for o, err in ipairs(errors) do
    if err ~= 0 then
      local weights, change = self.weights[o], RATE * err
      for i = 1, #values do
        back[i] = back[i] + weights[i] * err
        weights[i] = weights[i] - change * values[i]
      end
      self.biases[o] = self.biases[o] - change
    end
  end
  return back
end

local Network = {}
Network.__index = Network

function Network.new(sizes)
  local layers = {}
  for i = 1, #sizes - 1 do layers[i] = Layer.new(sizes[i], sizes[i + 1]) end
  return setmetatable({ layers = layers }, Network)
end

-- The values that go into each layer, and the answer at the end
function Network:forward(values)
  local steps = { values }
  for i, layer in ipairs(self.layers) do
    values = layer:forward(values)
    if i < #self.layers then
      for k, x in ipairs(values) do values[k] = x > 0 and x or 0 end
    end
    steps[i + 1] = values
  end
  return steps
end

function Network:answer(values)
  local steps = self:forward(values)
  return steps[#steps][1]
end

function Network:learn(values, wanted)
  local steps = self:forward(values)
  local difference = steps[#steps][1] - wanted
  local errors = { difference }
  for i = #self.layers, 1, -1 do
    errors = self.layers[i]:learn(steps[i], errors)
    for k, x in ipairs(steps[i]) do
      if x <= 0 then errors[k] = 0 end
    end
  end
  return difference ^ 2
end

local function make_points(many)
  local points = {}
  for i = 1, many do
    local x, y = random(), random()
    local far = x * x + y * y
    points[i] = { values = { x, y, x * x, y * y }, wanted = 0.2 < far and far < 0.8 and 1 or -1 }
  end
  return points
end

local function right(network, points)
  local count = 0
  for _, point in ipairs(points) do
    if (network:answer(point.values) > 0) == (point.wanted > 0) then count = count + 1 end
  end
  return count
end

local training, tests = make_points(500), make_points(200)
local network = Network.new({ INPUTS, HIDDEN, HIDDEN, 1 })
print(("before: %d of %d right"):format(right(network, tests), #tests))
for epoch = 1, 12 do
  local loss = 0
  for _, point in ipairs(training) do loss = loss + network:learn(point.values, point.wanted) end
  print(("epoch %2d: loss %.4f, %d of %d right"):format(epoch, loss / #training, right(network, tests), #tests))
end
for row = -6, 6 do
  local line = {}
  for column = -12, 12 do
    local x, y = column / 12, row / 6
    line[#line + 1] = network:answer({ x, y, x * x, y * y }) > 0 and "#" or "."
  end
  print(table.concat(line))
end
