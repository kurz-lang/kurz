use std::ops::{Add, AddAssign, Mul, Sub};

const STEPS: usize = 24_000;
const STEPS_PER_REPORT: usize = 8_000;
const STEP_LENGTH: f64 = 0.005;

#[derive(Clone, Copy, Default)]
struct Vector {
    x: f64,
    y: f64,
}

impl Vector {
    fn new(x: f64, y: f64) -> Self {
        Self { x, y }
    }

    fn length_squared(self) -> f64 {
        self.x * self.x + self.y * self.y
    }

    fn length(self) -> f64 {
        self.length_squared().sqrt()
    }
}

impl Add for Vector {
    type Output = Self;

    fn add(self, other: Self) -> Self {
        Self::new(self.x + other.x, self.y + other.y)
    }
}

impl AddAssign for Vector {
    fn add_assign(&mut self, other: Self) {
        *self = *self + other;
    }
}

impl Sub for Vector {
    type Output = Self;

    fn sub(self, other: Self) -> Self {
        Self::new(self.x - other.x, self.y - other.y)
    }
}

impl Mul<f64> for Vector {
    type Output = Self;

    fn mul(self, factor: f64) -> Self {
        Self::new(self.x * factor, self.y * factor)
    }
}

struct Body {
    name: &'static str,
    mass: f64,
    position: Vector,
    velocity: Vector,
}

impl Body {
    fn new(name: &'static str, mass: f64, position: (f64, f64), velocity: (f64, f64)) -> Self {
        Self {
            name,
            mass,
            position: Vector::new(position.0, position.1),
            velocity: Vector::new(velocity.0, velocity.1),
        }
    }
}

struct Orbit {
    position: Vector,
    smallest: f64,
    greatest: f64,
    rounds: usize,
}

impl Orbit {
    fn new(position: Vector) -> Self {
        let distance = position.length();
        Self {
            position,
            smallest: distance,
            greatest: distance,
            rounds: 0,
        }
    }

    fn update(&mut self, position: Vector) {
        if self.position.y < 0.0 && position.y >= 0.0 {
            self.rounds += 1;
        }
        let distance = position.length();
        self.smallest = self.smallest.min(distance);
        self.greatest = self.greatest.max(distance);
        self.position = position;
    }
}

fn create_bodies() -> Vec<Body> {
    let mut bodies = vec![
        Body::new("Sun", 1000.0, (0.0, 0.0), (0.0, 0.0)),
        Body::new("Ada", 0.5, (10.0, 0.0), (0.0, 10.5)),
        Body::new("Bix", 1.0, (0.0, 20.0), (-7.0, 0.0)),
        Body::new("Cor", 0.2, (-35.0, 0.0), (0.0, -5.0)),
        Body::new("Dun", 2.0, (0.0, -60.0), (4.2, 0.0)),
    ];
    let momentum = bodies[1..]
        .iter()
        .fold(Vector::default(), |sum, body| sum + body.velocity * body.mass);
    bodies[0].velocity = momentum * (-1.0 / bodies[0].mass);
    bodies
}

fn accelerations(bodies: &[Body]) -> Vec<Vector> {
    let mut accelerations = vec![Vector::default(); bodies.len()];
    for (i, body) in bodies.iter().enumerate() {
        for (j, other) in bodies.iter().enumerate() {
            if i != j {
                let offset = other.position - body.position;
                let distance = offset.length();
                accelerations[i] += offset * (other.mass / (distance * distance * distance));
            }
        }
    }
    accelerations
}

fn accelerate(bodies: &mut [Body], accelerations: &[Vector], time: f64) {
    for (body, &acceleration) in bodies.iter_mut().zip(accelerations) {
        body.velocity += acceleration * time;
    }
}

fn energy(bodies: &[Body]) -> f64 {
    let mut energy = 0.0;
    for (i, body) in bodies.iter().enumerate() {
        energy += body.mass * body.velocity.length_squared() / 2.0;
        for other in &bodies[i + 1..] {
            energy -= body.mass * other.mass / (other.position - body.position).length();
        }
    }
    energy
}

fn main() {
    let mut bodies = create_bodies();
    let mut orbits: Vec<Orbit> = bodies[1..]
        .iter()
        .map(|body| Orbit::new(body.position - bodies[0].position))
        .collect();
    let mut current = accelerations(&bodies);
    println!("{:.6}", energy(&bodies));

    for step in 1..=STEPS {
        accelerate(&mut bodies, &current, STEP_LENGTH / 2.0);
        for body in &mut bodies {
            body.position += body.velocity * STEP_LENGTH;
        }
        current = accelerations(&bodies);
        accelerate(&mut bodies, &current, STEP_LENGTH / 2.0);

        for (orbit, body) in orbits.iter_mut().zip(&bodies[1..]) {
            orbit.update(body.position - bodies[0].position);
        }
        if step % STEPS_PER_REPORT == 0 {
            println!("{:.6}", energy(&bodies));
        }
    }

    for (orbit, body) in orbits.iter().zip(&bodies[1..]) {
        println!(
            "{}: {} rounds, {:.4} to {:.4}, at {:.4} {:.4}",
            body.name,
            orbit.rounds,
            orbit.smallest,
            orbit.greatest,
            body.position.x,
            body.position.y
        );
    }
}
