const THICKNESS: f64 = 8.0;
const APERTURE: f64 = 12.0;
const RAYS: u32 = 600;
const FOCAL_DISTANCE: f64 = 100.0;
const MIDDLE_HEIGHT: f64 = 0.01;
const LENSES: u32 = 121;
const CURVATURE_STEP: f64 = 0.00025;

const RED: f64 = 1.5143;
const GREEN: f64 = 1.5168;
const BLUE: f64 = 1.5224;

#[derive(Clone, Copy)]
struct Ray {
    height: f64,
    u: f64,
    v: f64,
}

#[derive(Clone, Copy)]
struct Lens {
    c1: f64,
    c2: f64,
}

struct OutgoingRay {
    height: f64,
    slope: f64,
}

struct Focus {
    distance: f64,
    blur: f64,
}

impl Ray {
    fn refract(self, curvature: f64, ratio: f64, next_line: f64) -> Ray {
        let Ray { height: y, u, v } = self;
        let c = curvature;
        let b = u - c * y * v;
        let t = c * y * y / (b + (b * b - c * c * y * y).sqrt());
        let hit_x = t * u;
        let hit_y = y + t * v;
        let p = 1.0 - c * hit_x;
        let q = -c * hit_y;
        let g = u * p + v * q;
        let k = (1.0 - ratio * ratio * (1.0 - g * g)).sqrt() - ratio * g;
        let new_u = ratio * u + k * p;
        let new_v = ratio * v + k * q;
        Ray {
            height: hit_y + (next_line - hit_x) * new_v / new_u,
            u: new_u,
            v: new_v,
        }
    }
}

impl OutgoingRay {
    fn height_at(&self, distance: f64) -> f64 {
        self.height + self.slope * distance
    }

    fn axis_crossing(&self) -> f64 {
        -self.height / self.slope
    }
}

impl Lens {
    fn focused(c1: f64) -> Lens {
        let mut low = -0.03;
        let mut high = 0.03;
        for _ in 0..50 {
            let c2 = (low + high) / 2.0;
            let ray = Lens { c1, c2 }.trace(MIDDLE_HEIGHT, GREEN);
            if ray.height_at(FOCAL_DISTANCE) > 0.0 {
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

    fn trace(&self, height: f64, index: f64) -> OutgoingRay {
        let ray = Ray {
            height,
            u: 1.0,
            v: 0.0,
        }
        .refract(self.c1, 1.0 / index, THICKNESS)
        .refract(self.c2, index, 0.0);
        OutgoingRay {
            height: ray.height,
            slope: ray.v / ray.u,
        }
    }

    fn focus(&self, index: f64) -> Focus {
        let rays: Vec<OutgoingRay> = (1..=RAYS)
            .map(|j| self.trace(APERTURE * f64::from(j) / f64::from(RAYS), index))
            .collect();
        let products: f64 = rays.iter().map(|ray| ray.height * ray.slope).sum();
        let squares: f64 = rays.iter().map(|ray| ray.slope * ray.slope).sum();
        let distance = -products / squares;
        let height_squares: f64 = rays.iter().map(|ray| ray.height_at(distance).powi(2)).sum();
        Focus {
            distance,
            blur: (height_squares / f64::from(RAYS)).sqrt(),
        }
    }
}

fn main() {
    let results: Vec<(Lens, Focus)> = (0..LENSES)
        .map(|i| {
            let lens = Lens::focused(f64::from(i) * CURVATURE_STEP);
            (lens, lens.focus(GREEN))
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
        .expect("there are lenses");
    println!("best {:.5} {:.5}", best.c1, best.c2);
    for (colour, index) in [("red", RED), ("green", GREEN), ("blue", BLUE)] {
        let focus = best.focus(index);
        println!("{colour} {:.3} {:.5}", focus.distance, focus.blur);
    }
    println!(
        "edge ray {:.3}, middle ray {:.3}",
        best.trace(APERTURE, GREEN).axis_crossing(),
        best.trace(MIDDLE_HEIGHT, GREEN).axis_crossing()
    );
}
