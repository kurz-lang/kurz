const THICKNESS: f64 = 8.0;
const GREEN_INDEX: f64 = 1.5168;
const TARGET_DISTANCE: f64 = 100.0;
const MIDDLE_HEIGHT: f64 = 0.01;
const EDGE_HEIGHT: f64 = 12.0;
const RAYS: u32 = 600;

#[derive(Clone, Copy)]
struct Lens {
    c1: f64,
    c2: f64,
}

#[derive(Clone, Copy)]
struct Ray {
    x: f64,
    y: f64,
    u: f64,
    v: f64,
}

#[derive(Clone, Copy)]
struct Exit {
    height: f64,
    slope: f64,
}

struct Focus {
    distance: f64,
    blur: f64,
}

impl Ray {
    fn height_at(&self, x: f64) -> f64 {
        self.y + (x - self.x) * self.v / self.u
    }

    fn refract(&self, vertex: f64, c: f64, r: f64) -> Ray {
        let y = self.height_at(vertex);
        let Ray { u, v, .. } = *self;
        let b = u - c * y * v;
        let t = c * y * y / (b + (b * b - c * c * y * y).sqrt());
        let x_hit = t * u;
        let y_hit = y + t * v;
        let p = 1.0 - c * x_hit;
        let q = -c * y_hit;
        let g = u * p + v * q;
        let k = (1.0 - r * r * (1.0 - g * g)).sqrt() - r * g;
        Ray {
            x: vertex + x_hit,
            y: y_hit,
            u: r * u + k * p,
            v: r * v + k * q,
        }
    }
}

impl Exit {
    fn height_at(&self, distance: f64) -> f64 {
        self.height + self.slope * distance
    }

    fn axis_crossing(&self) -> f64 {
        -self.height / self.slope
    }
}

impl Lens {
    fn trace(&self, index: f64, height: f64) -> Exit {
        let incoming = Ray {
            x: 0.0,
            y: height,
            u: 1.0,
            v: 0.0,
        };
        let outgoing = incoming
            .refract(0.0, self.c1, 1.0 / index)
            .refract(THICKNESS, self.c2, index);
        Exit {
            height: outgoing.height_at(THICKNESS),
            slope: outgoing.v / outgoing.u,
        }
    }

    fn with_focus_at_target(c1: f64) -> Lens {
        let mut low = -0.03;
        let mut high = 0.03;
        for _ in 0..50 {
            let c2 = (low + high) / 2.0;
            let exit = Lens { c1, c2 }.trace(GREEN_INDEX, MIDDLE_HEIGHT);
            if exit.height_at(TARGET_DISTANCE) > 0.0 {
                high = c2;
            } else {
                low = c2;
            }
        }
        Lens {
            c1,
            c2: (low + high) / 2.0,
        }
    }

    fn focus(&self, index: f64) -> Focus {
        let exits: Vec<Exit> = (1..=RAYS)
            .map(|j| self.trace(index, EDGE_HEIGHT * f64::from(j) / f64::from(RAYS)))
            .collect();
        let height_slope: f64 = exits.iter().map(|e| e.height * e.slope).sum();
        let slope_square: f64 = exits.iter().map(|e| e.slope * e.slope).sum();
        let distance = -height_slope / slope_square;
        let squares: f64 = exits.iter().map(|e| e.height_at(distance).powi(2)).sum();
        Focus {
            distance,
            blur: (squares / f64::from(RAYS)).sqrt(),
        }
    }
}

fn main() {
    let results: Vec<(Lens, Focus)> = (0..=120)
        .map(|i| {
            let lens = Lens::with_focus_at_target(f64::from(i) * 0.00025);
            (lens, lens.focus(GREEN_INDEX))
        })
        .collect();

    println!("    c1        c2       focus    blur");
    for (lens, focus) in results.iter().step_by(10) {
        println!(
            "{:8.5}{:10.5}{:10.3}{:9.5}",
            lens.c1, lens.c2, focus.distance, focus.blur
        );
    }

    let (best, _) = results
        .iter()
        .min_by(|(_, a), (_, b)| a.blur.total_cmp(&b.blur))
        .expect("there are lenses to choose from");
    println!("best {:.5} {:.5}", best.c1, best.c2);
    for (colour, index) in [("red", 1.5143), ("green", GREEN_INDEX), ("blue", 1.5224)] {
        let focus = best.focus(index);
        println!("{colour} {:.3} {:.5}", focus.distance, focus.blur);
    }
    println!(
        "edge ray {:.3}, middle ray {:.3}",
        best.trace(GREEN_INDEX, EDGE_HEIGHT).axis_crossing(),
        best.trace(GREEN_INDEX, MIDDLE_HEIGHT).axis_crossing()
    );
}
