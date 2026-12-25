use std::ops::{Add, AddAssign, Mul, Sub};

const STEPS: usize = 24000;
const STEPS_PER_REPORT: usize = 8000;
const STEP_LENGTH: f64 = 0.005;

#[derive(Clone, Copy, Default)]
struct Vector {
    x: f64,
    y: f64,
}

impl Vector {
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
        Self { x: self.x + other.x, y: self.y + other.y }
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
        Self { x: self.x - other.x, y: self.y - other.y }
    }
}

impl Mul<f64> for Vector {
    type Output = Self;

    fn mul(self, factor: f64) -> Self {
        Self { x: self.x * factor, y: self.y * factor }
    }
}

struct Body {
    name: &'static str,
    mass: f64,
    place: Vector,
    speed: Vector,
    acceleration: Vector,
}

impl Body {
    fn new(name: &'static str, mass: f64, x: f64, y: f64, vx: f64, vy: f64) -> Self {
        Self {
            name,
            mass,
            place: Vector { x, y },
            speed: Vector { x: vx, y: vy },
            acceleration: Vector::default(),
        }
    }
}

struct Orbit {
    seen_from_sun: Vector,
    smallest: f64,
    greatest: f64,
    rounds: usize,
}

impl Orbit {
    fn new(seen_from_sun: Vector) -> Self {
        let distance = seen_from_sun.length();
        Self { seen_from_sun, smallest: distance, greatest: distance, rounds: 0 }
    }

    fn update(&mut self, seen_from_sun: Vector) {
        let distance = seen_from_sun.length();
        self.smallest = self.smallest.min(distance);
        self.greatest = self.greatest.max(distance);
        if self.seen_from_sun.y < 0.0 && seen_from_sun.y >= 0.0 {
            self.rounds += 1;
        }
        self.seen_from_sun = seen_from_sun;
    }
}

fn stop_common_motion(bodies: &mut [Body]) {
    let momentum = bodies[1..]
        .iter()
        .fold(Vector::default(), |sum, body| sum + body.speed * body.mass);
    bodies[0].speed = momentum * (-1.0 / bodies[0].mass);
}

fn update_accelerations(bodies: &mut [Body]) {
    for i in 0..bodies.len() {
        let mut acceleration = Vector::default();
        for (j, other) in bodies.iter().enumerate() {
            if i != j {
                let offset = other.place - bodies[i].place;
                acceleration += offset * (other.mass / offset.length().powi(3));
            }
        }
        bodies[i].acceleration = acceleration;
    }
}

fn step(bodies: &mut [Body]) {
    for body in bodies.iter_mut() {
        body.speed += body.acceleration * (STEP_LENGTH / 2.0);
        body.place += body.speed * STEP_LENGTH;
    }
    update_accelerations(bodies);
    for body in bodies.iter_mut() {
        body.speed += body.acceleration * (STEP_LENGTH / 2.0);
    }
}

fn energy(bodies: &[Body]) -> f64 {
    let mut energy = 0.0;
    for (i, body) in bodies.iter().enumerate() {
        energy += body.mass * body.speed.length_squared() / 2.0;
        for other in &bodies[i + 1..] {
            energy -= body.mass * other.mass / (other.place - body.place).length();
        }
    }
    energy
}

fn main() {
    let mut bodies = [
        Body::new("Sun", 1000.0, 0.0, 0.0, 0.0, 0.0),
        Body::new("Ada", 0.5, 10.0, 0.0, 0.0, 10.5),
        Body::new("Bix", 1.0, 0.0, 20.0, -7.0, 0.0),
        Body::new("Cor", 0.2, -35.0, 0.0, 0.0, -5.0),
        Body::new("Dun", 2.0, 0.0, -60.0, 4.2, 0.0),
    ];
    stop_common_motion(&mut bodies);
    update_accelerations(&mut bodies);
    let mut orbits: Vec<Orbit> = bodies[1..]
        .iter()
        .map(|body| Orbit::new(body.place - bodies[0].place))
        .collect();

    println!("{:.6}", energy(&bodies));
    for step_number in 1..=STEPS {
        step(&mut bodies);
        for (orbit, body) in orbits.iter_mut().zip(&bodies[1..]) {
            orbit.update(body.place - bodies[0].place);
        }
        if step_number % STEPS_PER_REPORT == 0 {
            println!("{:.6}", energy(&bodies));
        }
    }

    for (orbit, body) in orbits.iter().zip(&bodies[1..]) {
        println!(
            "{}: {} rounds, {:.4} to {:.4}, at {:.4} {:.4}",
            body.name, orbit.rounds, orbit.smallest, orbit.greatest, body.place.x, body.place.y
        );
    }
}
