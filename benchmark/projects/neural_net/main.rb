# A small neural network that learns whether a point lies inside a ring
INPUTS, HIDDEN = 4, 16
RATE = 0.02

class SmallRandom
  def initialize(seed) = @state = seed

  # A number from -1 to 1
  def number
    @state = @state * 16807 % 2147483647
    @state / 1073741823.5 - 1
  end
end

class Layer
  def initialize(inputs, outputs, random)
    @weights = Array.new(outputs) { Array.new(inputs) { random.number * 0.5 } }
    @biases = [0.0] * outputs
  end

  def forward(values)
    @weights.each_with_index.map do |weights, o|
      total = @biases[o]
      values.each_with_index { |x, i| total += weights[i] * x }
      total
    end
  end

  # Changes the weights and gives the error of each input
  def learn(values, errors)
    back = [0.0] * values.size
    errors.each_with_index do |error, o|
      next if error == 0
      weights, change = @weights[o], RATE * error
      values.each_with_index do |x, i|
        back[i] += weights[i] * error
        weights[i] -= change * x
      end
      @biases[o] -= change
    end
    back
  end
end

class Network
  def initialize(sizes, random)
    @layers = sizes.each_cons(2).map { |inputs, outputs| Layer.new(inputs, outputs, random) }
  end

  # The values that go into each layer, and the answer at the end
  def forward(values)
    steps = [values]
    @layers.each do |layer|
      values = layer.forward(values)
      values = values.map { |x| x > 0 ? x : 0.0 } unless layer.equal?(@layers.last)
      steps << values
    end
    steps
  end

  def answer(values) = forward(values)[-1][0]

  def learn(values, wanted)
    steps = forward(values)
    difference = steps[-1][0] - wanted
    errors = [difference]
    (@layers.size - 1).downto(0) do |i|
      errors = @layers[i].learn(steps[i], errors)
      errors = errors.zip(steps[i]).map { |error, x| x > 0 ? error : 0.0 }
    end
    difference**2
  end
end

Point = Struct.new(:values, :wanted)

def make_points(many, random)
  Array.new(many) do
    x, y = random.number, random.number
    far = x * x + y * y
    Point.new([x, y, x * x, y * y], far > 0.2 && far < 0.8 ? 1.0 : -1.0)
  end
end

def right(network, points) = points.count { |p| (network.answer(p.values) > 0) == (p.wanted > 0) }

random = SmallRandom.new(2026)
training, tests = make_points(500, random), make_points(200, random)
network = Network.new([INPUTS, HIDDEN, HIDDEN, 1], random)
puts "before: #{right(network, tests)} of #{tests.size} right"
(1..12).each do |epoch|
  loss = 0.0
  training.each { |p| loss += network.learn(p.values, p.wanted) }
  puts format("epoch %2d: loss %.4f, %d of %d right", epoch, loss / training.size, right(network, tests), tests.size)
end
(-6..6).each do |row|
  puts (-12..12).map { |column|
    x, y = column / 12.0, row / 6.0
    network.answer([x, y, x * x, y * y]) > 0 ? "#" : "."
  }.join
end
