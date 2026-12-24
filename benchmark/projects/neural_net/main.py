# A small neural network that learns whether a point lies inside a ring
INPUTS, HIDDEN = 4, 16
RATE = 0.02


class Random:
    def __init__(self, seed):
        self.state = seed

    # A number from -1 to 1
    def number(self):
        self.state = self.state * 16807 % 2147483647
        return self.state / 1073741823.5 - 1


class Layer:
    def __init__(self, inputs, outputs, random):
        self.weights = [[random.number() * 0.5 for _ in range(inputs)] for _ in range(outputs)]
        self.biases = [0.0] * outputs

    def forward(self, values):
        result = []
        for weights, total in zip(self.weights, self.biases):
            for w, x in zip(weights, values):
                total += w * x
            result.append(total)
        return result

    # Changes the weights and gives the error of each input
    def learn(self, values, errors):
        back = [0.0] * len(values)
        for o, error in enumerate(errors):
            if error == 0:
                continue
            weights = self.weights[o]
            change = RATE * error
            for i, x in enumerate(values):
                back[i] += weights[i] * error
                weights[i] -= change * x
            self.biases[o] -= change
        return back


class Network:
    def __init__(self, sizes, random):
        self.layers = [Layer(a, b, random) for a, b in zip(sizes, sizes[1:])]

    # The values that go into each layer, and the answer at the end
    def forward(self, values):
        steps = [values]
        for i, layer in enumerate(self.layers):
            values = layer.forward(values)
            if i < len(self.layers) - 1:
                values = [x if x > 0 else 0.0 for x in values]
            steps.append(values)
        return steps

    def learn(self, values, wanted):
        steps = self.forward(values)
        answer = steps[-1][0]
        errors = [answer - wanted]
        for i in range(len(self.layers) - 1, -1, -1):
            errors = self.layers[i].learn(steps[i], errors)
            errors = [e if x > 0 else 0.0 for e, x in zip(errors, steps[i])]
        return (answer - wanted) ** 2


def make_points(many, random):
    points = []
    for _ in range(many):
        x, y = random.number(), random.number()
        far = x * x + y * y
        points.append(([x, y, x * x, y * y], 1.0 if 0.2 < far < 0.8 else -1.0))
    return points


def right(network, points):
    return sum((network.forward(values)[-1][0] > 0) == (wanted > 0) for values, wanted in points)


random = Random(2026)
training, tests = make_points(500, random), make_points(200, random)
network = Network([INPUTS, HIDDEN, HIDDEN, 1], random)
print(f"before: {right(network, tests)} of {len(tests)} right")
for epoch in range(1, 13):
    loss = 0.0
    for values, wanted in training:
        loss += network.learn(values, wanted)
    print(f"epoch {epoch:>2}: loss {loss / len(training):.4f}, {right(network, tests)} of {len(tests)} right")
for row in range(-6, 7):
    line = ""
    for column in range(-12, 13):
        x, y = column / 12, row / 6
        line += "#" if network.forward([x, y, x * x, y * y])[-1][0] > 0 else "."
    print(line)
