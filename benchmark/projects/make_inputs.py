"""Makes the input files that every language reads. Running it again gives the same files."""
import random
from pathlib import Path

P = Path(__file__).resolve().parent
R = random.Random(20261224)


def save(folder, text):
    (P / folder / "input.txt").write_bytes(text.encode("ascii"))


R.seed(12)
# 12 web server log, in order of time, with some broken lines
paths = [f"/{a}/{b}" for a in ["shop", "blog", "api", "help", "user"] for b in ["", "list", "new", "edit", "search", "top", "old", "index.html"]]
weights = [1 / (i + 1) for i in range(len(paths))]
R.shuffle(paths)
ips = [f"10.{R.randint(0, 9)}.{R.randint(0, 255)}.{R.randint(1, 254)}" for _ in range(700)]
clock, out = 0, []
for _ in range(50000):
    clock += R.choice([0, 1, 2, 5, 20])
    d, h, m, s = clock // 86400 + 1, clock // 3600 % 24, clock // 60 % 60, clock % 60
    path = R.choices(paths, weights)[0] + R.choice(["", "", "?page=" + str(R.randint(1, 9))])
    line = f"2026-12-{d:02}T{h:02}:{m:02}:{s:02} {R.choice(ips)} {R.choice(['GET', 'GET', 'POST'])} {path} {R.choice([200] * 12 + [301, 304, 404, 404, 500])} {R.randint(100, 90000)} {int(R.expovariate(1 / 80)) + 1}"
    out.append(line if R.random() > 0.004 else line[: R.randint(5, 45)])
save("log_analyzer", "\n".join(out) + "\n")

R.seed(13)
# 13 the template
save("template_engine", """<h1>{{ title|upper }}</h1>
{% for s in sections %}
<h2>{{ index }}. {{ s.name|escape }}</h2>
{% if s.products %}
<ul>
{% for p in s.products %}
<li>{{ p.name|escape|upper }} {{ p.price|money }}{% if p.stock %} ({{ p.stock }} left){% else %} SOLD OUT{% end %}{% for t in p.tags %} #{{ t }}{% end %}</li>
{% end %}
</ul>
{% else %}
<p>Nothing in {{ s.name|escape }}</p>
{% end %}
{% end %}
<p>{{ missing }}by {{ owner }}</p>
""")


R.seed(14)
# 15 sudokus with one solution each
def solve(cells, limit):
    best = None
    for i in range(81):
        if not cells[i]:
            r, c = divmod(i, 9)
            used = {cells[r * 9 + k] for k in range(9)} | {cells[k * 9 + c] for k in range(9)} | {cells[r // 3 * 27 + c // 3 * 3 + k // 3 * 9 + k % 3] for k in range(9)}
            free = [d for d in range(1, 10) if d not in used]
            if best is None or len(free) < len(best[1]):
                best = i, free
                if len(free) < 2:
                    break
    if best is None:
        return 1
    found = 0
    for d in best[1]:
        cells[best[0]] = d
        found += solve(cells, limit - found)
        cells[best[0]] = 0
        if found >= limit:
            break
    return found


puzzles = []
for _ in range(40):
    mix = lambda: [g * 3 + k for g in R.sample(range(3), 3) for k in R.sample(range(3), 3)]
    rows, cols, digits = mix(), mix(), R.sample(range(1, 10), 9)
    cells = [digits[(r * 3 + r // 3 + c) % 9] for r in rows for c in cols]
    for i in R.sample(range(81), 81):
        old, cells[i] = cells[i], 0
        if solve(cells[:], 2) != 1:
            cells[i] = old
    puzzles.append("".join(map(str, cells)))
save("sudoku", "\n".join(puzzles) + "\n")

R.seed(15)
# 16 two versions of a text
SYL = "ka lo mi ren tas vor el in qua zed bar shi no pre tor an ul fex gri den".split()
vocab = sorted({"".join(R.choice(SYL) for _ in range(R.randint(1, 4))) for _ in range(6000)})
sentence = lambda: " ".join(R.choice(vocab) for _ in range(R.randint(2, 7)))
old = [sentence() if R.random() < 0.8 else R.choice(["", "end", "begin"]) for _ in range(1300)]
new = []
for line in old:
    x = R.random()
    if x < 0.04: continue
    if x < 0.08: new.append(sentence())
    new.append(line if x > 0.12 else line + " " + R.choice(vocab))
save("text_diff", "\n".join(old) + "\n=====\n" + "\n".join(new) + "\n")

R.seed(16)
# 17 words with how often they are used, then a text with typing mistakes
words = R.sample(vocab, 2800)
out = [f"{w} {R.randint(1, 5000)}" for w in words] + ["====="]
for _ in range(500):
    line = []
    for _ in range(10):
        w = R.choice(words)
        if R.random() < 0.12:
            for _ in range(R.randint(1, 2)):
                i, c = R.randrange(len(w)), R.choice("aeinrst")
                w = R.choice([w[:i] + w[i + 1:], w[:i] + c + w[i:], w[:i] + c + w[i + 1:]]) or "a"
        line.append(w)
    out.append(" ".join(line))
save("spell_checker", "\n".join(out) + "\n")

R.seed(17)
# 18 Lisp programs, one value printed for each expression that is not a definition
save("lisp", """(define fib (lambda (n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2))))))
(fib 21)
(define range (lambda (a b) (if (= a b) (quote ()) (cons a (range (+ a 1) b)))))
(define map (lambda (f xs) (if (empty? xs) xs (cons (f (first xs)) (map f (rest xs))))))
(define keep (lambda (f xs) (if (empty? xs) xs (if (f (first xs)) (cons (first xs) (keep f (rest xs))) (keep f (rest xs))))))
(define fold (lambda (f value xs) (if (empty? xs) value (fold f (f value (first xs)) (rest xs)))))
(define join (lambda (xs ys) (if (empty? xs) ys (cons (first xs) (join (rest xs) ys)))))
(map (lambda (x) (* x x)) (range 0 10))
(fold + 0 (map (lambda (x) (mod (* x x) 7)) (range 0 150)))
(define adder (lambda (n) (lambda (x) (+ x n))))
((adder 5) 10)
(define prime? (lambda (n d) (if (< n (* d d)) true (if (= 0 (mod n d)) false (prime? n (+ d 1))))))
(keep (lambda (n) (prime? n 2)) (range 2 200))
(define sort (lambda (xs) (if (empty? xs) xs ((lambda (p others) (join (sort (keep (lambda (x) (< x p)) others)) (cons p (sort (keep (lambda (x) (not (< x p))) others))))) (first xs) (rest xs)))))
(sort (map (lambda (x) (mod (* x 7919) 1009)) (range 1 120)))
(define safe? (lambda (q d qs) (if (empty? qs) true (if (= q (first qs)) false (if (= (- q (first qs)) d) false (if (= (- (first qs) q) d) false (safe? q (+ d 1) (rest qs))))))))
(define queens (lambda (n k qs) (if (= k 0) 1 (try-all n k qs 0 0))))
(define try-all (lambda (n k qs q found) (if (= q n) found (try-all n k qs (+ q 1) (if (safe? q 1 qs) (+ found (queens n (- k 1) (cons q qs))) found)))))
(queens 6 6 (quote ()))
(define count (lambda (n total) (if (= n 0) total (count (- n 1) (+ total n)))))
(count 30000 0)
(quote (a (b 3) () true))
(list 1 (list 2 3) (quote x) (/ 17 5) (= 1 2))
""")
