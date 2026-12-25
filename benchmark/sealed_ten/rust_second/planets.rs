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
    fn length_squared(self) -> f64 {
        self.x * self.x + self.y * self.y
    }

    fn length(self) -> f64 {
        self.length_squared().sqrt()
    }
}

impl Add for Vector {
    type Output = Vector;

    fn add(self, other: Vector) -> Vector {
        Vector { x: self.x + other.x, y: self.y + other.y }
    }
}

impl AddAssign for Vector {
    fn add_assign(&mut self, other: Vector) {
        *self = *self + other;
    }
}

impl Sub for Vector {
    type Output = Vector;

    fn sub(self, other: Vector) -> Vector {
        Vector { x: self.x - other.x, y: self.y - other.y }
    }
}

impl Mul<f64> for Vector {
    type Output = Vector;

    fn mul(self, factor: f64) -> Vector {
        Vector { x: self.x * factor, y: self.y * factor }
    }
}

struct Body {
    name: &'static str,
    mass: f64,
    place: Vector,
    speed: Vector,
}

impl Body {
    fn new(name: &'static str, mass: f64, x: f64, y: f64, vx: f64, vy: f64) -> Self {
        Self { name, mass, place: Vector { x, y }, speed: Vector { x: vx, y: vy } }
    }
}

fn starting_bodies() -> Vec<Body> {
    let mut bodies = vec![
        Body::new("Sun", 1000.0, 0.0, 0.0, 0.0, 0.0),
        Body::new("Ada", 0.5, 10.0, 0.0, 0.0, 10.5),
        Body::new("Bix", 1.0, 0.0, 20.0, -7.0, 0.0),
        Body::new("Cor", 0.2, -35.0, 0.0, 0.0, -5.0),
        Body::new("Dun", 2.0, 0.0, -60.0, 4.2, 0.0),
    ];
    let momentum = bodies[1..]
        .iter()
        .fold(Vector::default(), |sum, body| sum + body.speed * body.mass);
    bodies[0].speed = momentum * (-1.0 / bodies[0].mass);
    bodies
}

fn accelerations(bodies: &[Body]) -> Vec<Vector> {
    let mut accelerations = vec![Vector::default(); bodies.len()];
    for (a, body) in bodies.iter().enumerate() {
        for (b, other) in bodies.iter().enumerate() {
            if a != b {
                let difference = other.place - body.place;
                let distance = difference.length();
                accelerations[a] += difference * (other.mass / (distance * distance * distance));
            }
        }
    }
    accelerations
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

fn accelerate(bodies: &mut [Body], accelerations: &[Vector], time: f64) {
    for (body, &acceleration) in bodies.iter_mut().zip(accelerations) {
        body.speed += acceleration * time;
    }
}

struct Orbit {
    nearest: f64,
    farthest: f64,
    rounds: usize,
    last_y: f64,
}

impl Orbit {
    fn new(from_sun: Vector) -> Self {
        let distance = from_sun.length();
        Self { nearest: distance, farthest: distance, rounds: 0, last_y: from_sun.y }
    }

    fn update(&mut self, from_sun: Vector) {
        let distance = from_sun.length();
        self.nearest = self.nearest.min(distance);
        self.farthest = self.farthest.max(distance);
        if self.last_y < 0.0 && from_sun.y >= 0.0 {
            self.rounds += 1;
        }
        self.last_y = from_sun.y;
    }
}

fn main() {
    let mut bodies = starting_bodies();
    let mut orbits: Vec<Orbit> =
        bodies[1..].iter().map(|body| Orbit::new(body.place - bodies[0].place)).collect();
    let mut current_accelerations = accelerations(&bodies);
    println!("{:.6}", energy(&bodies));

    for step in 1..=STEPS {
        accelerate(&mut bodies, &current_accelerations, STEP_LENGTH / 2.0);
        for body in &mut bodies {
            body.place += body.speed * STEP_LENGTH;
        }
        current_accelerations = accelerations(&bodies);
        accelerate(&mut bodies, &current_accelerations, STEP_LENGTH / 2.0);

        for (orbit, body) in orbits.iter_mut().zip(&bodies[1..]) {
            orbit.update(body.place - bodies[0].place);
        }
        if step % STEPS_PER_REPORT == 0 {
            println!("{:.6}", energy(&bodies));
        }
    }

    for (orbit, body) in orbits.iter().zip(&bodies[1..]) {
        println!(
            "{}: {} rounds, {:.4} to {:.4}, at {:.4} {:.4}",
            body.name, orbit.rounds, orbit.nearest, orbit.farthest, body.place.x, body.place.y
        );
    }
}
