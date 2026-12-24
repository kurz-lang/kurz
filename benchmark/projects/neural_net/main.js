// A small neural network that learns whether a point lies inside a ring
const [INPUTS, HIDDEN] = [4, 16];
const RATE = 0.02;

let state = 2026;
// A random number from -1 to 1
function random() {
  state = (state * 16807) % 2147483647;
  return state / 1073741823.5 - 1;
}

const list = (length, make) => Array.from({ length }, make);

class Layer {
  constructor(inputs, outputs) {
    this.weights = list(outputs, () => list(inputs, () => random() * 0.5));
    this.biases = Array(outputs).fill(0);
  }

  forward(values) {
    return this.weights.map((weights, o) => {
      let total = this.biases[o];
      for (let i = 0; i < values.length; i++) total += weights[i] * values[i];
      return total;
    });
  }

  // Changes the weights and gives the error of each input
  learn(values, errors) {
    const back = Array(values.length).fill(0);
    errors.forEach((error, o) => {
      if (error === 0) return;
      const weights = this.weights[o];
      const change = RATE * error;
      for (let i = 0; i < values.length; i++) {
        back[i] += weights[i] * error;
        weights[i] -= change * values[i];
      }
      this.biases[o] -= change;
    });
    return back;
  }
}

class Network {
  constructor(sizes) {
    this.layers = sizes.slice(1).map((outputs, i) => new Layer(sizes[i], outputs));
  }

  // The values that go into each layer, and the answer at the end
  forward(values) {
    const steps = [values];
    this.layers.forEach((layer, i) => {
      values = layer.forward(values);
      if (i < this.layers.length - 1) values = values.map((x) => (x > 0 ? x : 0));
      steps.push(values);
    });
    return steps;
  }

  answer(values) {
    return this.forward(values).at(-1)[0];
  }

  learn(values, wanted) {
    const steps = this.forward(values);
    const difference = steps.at(-1)[0] - wanted;
    let errors = [difference];
    for (let i = this.layers.length - 1; i >= 0; i--) {
      errors = this.layers[i].learn(steps[i], errors).map((e, k) => (steps[i][k] > 0 ? e : 0));
    }
    return difference ** 2;
  }
}

function makePoint() {
  const [x, y] = [random(), random()];
  const far = x * x + y * y;
  return { values: [x, y, x * x, y * y], wanted: far > 0.2 && far < 0.8 ? 1 : -1 };
}

const [training, tests] = [list(500, makePoint), list(200, makePoint)];
const network = new Network([INPUTS, HIDDEN, HIDDEN, 1]);
const right = () => tests.filter(({ values, wanted }) => network.answer(values) > 0 === wanted > 0).length;

console.log(`before: ${right()} of ${tests.length} right`);
for (let epoch = 1; epoch <= 12; epoch++) {
  let loss = 0;
  for (const { values, wanted } of training) loss += network.learn(values, wanted);
  const average = (loss / training.length).toFixed(4);
  console.log(`epoch ${String(epoch).padStart(2)}: loss ${average}, ${right()} of ${tests.length} right`);
}
for (let row = -6; row <= 6; row++) {
  let line = "";
  for (let column = -12; column <= 12; column++) {
    const [x, y] = [column / 12, row / 6];
    line += network.answer([x, y, x * x, y * y]) > 0 ? "#" : ".";
  }
  console.log(line);
}
