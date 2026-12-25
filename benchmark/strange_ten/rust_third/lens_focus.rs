const THICKNESS: f64 = 8.0;
const FOCUS: f64 = 100.0;
const EDGE_HEIGHT: f64 = 12.0;
const MIDDLE_HEIGHT: f64 = 0.01;
const RAYS: u32 = 600;
const LENSES: u32 = 121;
const GREEN: f64 = 1.5168;
const COLOURS: [(&str, f64); 3] = [("red", 1.5143), ("green", GREEN), ("blue", 1.5224)];

#[derive(Clone, Copy)]
struct Lens {
    c1: f64,
    c2: f64,
}

struct Ray {
    x: f64,
    y: f64,
    u: f64,
    v: f64,
}

impl Ray {
    fn height_at(&self, x: f64) -> f64 {
        self.y + (x - self.x) * self.v / self.u
    }

    fn refract(&self, surface: f64, c: f64, r: f64) -> Ray {
        let y = self.height_at(surface);
        let (u, v) = (self.u, self.v);
        let b = u - c * y * v;
        let t = c * y * y / (b + (b * b - c * c * y * y).sqrt());
        let x_hit = t * u;
        let y_hit = y + t * v;
        let p = 1.0 - c * x_hit;
        let q = -c * y_hit;
        let g = u * p + v * q;
        let k = (1.0 - r * r * (1.0 - g * g)).sqrt() - r * g;
        Ray {
            x: surface + x_hit,
            y: y_hit,
            u: r * u + k * p,
            v: r * v + k * q,
        }
    }
}

struct Exit {
    height: f64,
    slope: f64,
}

impl Exit {
    fn height_after(&self, distance: f64) -> f64 {
        self.height + self.slope * distance
    }

    fn crossing(&self) -> f64 {
        -self.height / self.slope
    }
}

struct Image {
    focus: f64,
    blur: f64,
}

impl Lens {
    fn trace(&self, height: f64, index: f64) -> Exit {
        let ray = Ray {
            x: 0.0,
            y: height,
            u: 1.0,
            v: 0.0,
        }
        .refract(0.0, self.c1, 1.0 / index)
        .refract(THICKNESS, self.c2, index);
        Exit {
            height: ray.height_at(THICKNESS),
            slope: ray.v / ray.u,
        }
    }

    fn with_front(c1: f64) -> Lens {
        let mut low = -0.03;
        let mut high = 0.03;
        for _ in 0..50 {
            let c2 = (low + high) / 2.0;
            let exit = Lens { c1, c2 }.trace(MIDDLE_HEIGHT, GREEN);
            if exit.height_after(FOCUS) > 0.0 {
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

    fn image(&self, index: f64) -> Image {
        let exits: Vec<Exit> = (1..=RAYS)
            .map(|j| EDGE_HEIGHT * f64::from(j) / f64::from(RAYS))
            .map(|height| self.trace(height, index))
            .collect();
        let mixed: f64 = exits.iter().map(|exit| exit.height * exit.slope).sum();
        let squared: f64 = exits.iter().map(|exit| exit.slope.powi(2)).sum();
        let focus = -mixed / squared;
        let heights: f64 = exits
            .iter()
            .map(|exit| exit.height_after(focus).powi(2))
            .sum();
        Image {
            focus,
            blur: (heights / f64::from(RAYS)).sqrt(),
        }
    }
}

fn main() {
    let lenses: Vec<(Lens, Image)> = (0..LENSES)
        .map(|i| Lens::with_front(f64::from(i) * 0.00025))
        .map(|lens| (lens, lens.image(GREEN)))
        .collect();

    println!("    c1        c2       focus    blur");
    for (lens, image) in lenses.iter().step_by(10) {
        println!(
            "{:8.5}{:10.5}{:10.3}{:9.5}",
            lens.c1, lens.c2, image.focus, image.blur
        );
    }

    let (best, _) = lenses
        .iter()
        .min_by(|(_, a), (_, b)| a.blur.total_cmp(&b.blur))
        .expect("there are lenses");
    println!("best {:.5} {:.5}", best.c1, best.c2);
    for (colour, index) in COLOURS {
        let image = best.image(index);
        println!("{colour} {:.3} {:.5}", image.focus, image.blur);
    }
    println!(
        "edge ray {:.3}, middle ray {:.3}",
        best.trace(EDGE_HEIGHT, GREEN).crossing(),
        best.trace(MIDDLE_HEIGHT, GREEN).crossing()
    );
}
