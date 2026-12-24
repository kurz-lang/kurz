// A small neural network that learns whether a point lies inside a ring
const INPUTS: usize = 4;
const HIDDEN: usize = 16;
const RATE: f64 = 0.02;

struct Random(u64);

impl Random {
    /// A number from -1 to 1
    fn number(&mut self) -> f64 {
        self.0 = self.0 * 16807 % 2147483647;
        self.0 as f64 / 1073741823.5 - 1.0
    }
}

struct Layer {
    weights: Vec<Vec<f64>>,
    biases: Vec<f64>,
}

impl Layer {
    fn new(inputs: usize, outputs: usize, random: &mut Random) -> Layer {
        let weights = (0..outputs).map(|_| (0..inputs).map(|_| random.number() * 0.5).collect()).collect();
        Layer { weights, biases: vec![0.0; outputs] }
    }

    fn forward(&self, values: &[f64]) -> Vec<f64> {
        let total = |(weights, bias): (&Vec<f64>, &f64)| weights.iter().zip(values).fold(*bias, |total, (w, x)| total + w * x);
        self.weights.iter().zip(&self.biases).map(total).collect()
    }

    /// Changes the weights and gives the error of each input
    fn learn(&mut self, values: &[f64], errors: &[f64]) -> Vec<f64> {
        let mut back = vec![0.0; values.len()];
        for (o, &error) in errors.iter().enumerate() {
            if error == 0.0 {
                continue;
            }
            let change = RATE * error;
            for ((w, x), b) in self.weights[o].iter_mut().zip(values).zip(&mut back) {
                *b += *w * error;
                *w -= change * x;
            }
            self.biases[o] -= change;
        }
        back
    }
}

struct Network {
    layers: Vec<Layer>,
}

impl Network {
    /// The values that go into each layer, and the answer at the end
    fn forward(&self, values: &[f64]) -> Vec<Vec<f64>> {
        let mut steps = vec![values.to_vec()];
        for (i, layer) in self.layers.iter().enumerate() {
            let mut values = layer.forward(&steps[i]);
            if i < self.layers.len() - 1 {
                values.iter_mut().for_each(|x| *x = x.max(0.0));
            }
            steps.push(values);
        }
        steps
    }

    fn answer(&self, values: &[f64]) -> f64 {
        self.forward(values).last().unwrap()[0]
    }

    fn learn(&mut self, values: &[f64], wanted: f64) -> f64 {
        let steps = self.forward(values);
        let difference = steps.last().unwrap()[0] - wanted;
        let mut errors = vec![difference];
        for (layer, values) in self.layers.iter_mut().zip(&steps).rev() {
            errors = layer.learn(values, &errors);
            for (error, x) in errors.iter_mut().zip(values) {
                if *x <= 0.0 {
                    *error = 0.0;
                }
            }
        }
        difference * difference
    }

    fn right(&self, points: &[Point]) -> usize {
        points.iter().filter(|p| (self.answer(&p.values) > 0.0) == (p.wanted > 0.0)).count()
    }
}

struct Point {
    values: [f64; INPUTS],
    wanted: f64,
}

fn make_points(many: usize, random: &mut Random) -> Vec<Point> {
    (0..many)
        .map(|_| {
            let (x, y) = (random.number(), random.number());
            let far = x * x + y * y;
            Point { values: [x, y, x * x, y * y], wanted: if 0.2 < far && far < 0.8 { 1.0 } else { -1.0 } }
        })
        .collect()
}

fn main() {
    let mut random = Random(2026);
    let (training, tests) = (make_points(500, &mut random), make_points(200, &mut random));
    let sizes = [INPUTS, HIDDEN, HIDDEN, 1];
    let mut network = Network { layers: sizes.windows(2).map(|pair| Layer::new(pair[0], pair[1], &mut random)).collect() };
    println!("before: {} of {} right", network.right(&tests), tests.len());
    for epoch in 1..=12 {
        let mut loss = 0.0;
        for point in &training {
            loss += network.learn(&point.values, point.wanted);
        }
        println!("epoch {epoch:>2}: loss {:.4}, {} of {} right", loss / training.len() as f64, network.right(&tests), tests.len());
    }
    for row in -6..=6 {
        let line: String = (-12..=12)
            .map(|column| {
                let (x, y) = (f64::from(column) / 12.0, f64::from(row) / 6.0);
                if network.answer(&[x, y, x * x, y * y]) > 0.0 { '#' } else { '.' }
            })
            .collect();
        println!("{line}");
    }
}
