from collections import defaultdict, deque

WORDS = """cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx""".split()


# The words that differ in one letter, for each word
def neighbours(words):
    groups = defaultdict(list)
    for word in words:
        for i in range(len(word)):
            groups[word[:i] + "_" + word[i + 1 :]].append(word)
    near = {word: [] for word in words}
    for group in groups.values():
        for a in group:
            near[a] += [b for b in group if b != a]
    return {word: sorted(others) for word, others in near.items()}


# Every word that can be reached, with the word before it
def explore(near, start):
    before = {start: ""}
    queue = deque([start])
    while queue:
        word = queue.popleft()
        for other in near[word]:
            if other not in before:
                before[other] = word
                queue.append(other)
    return before


def ladder(before, word):
    path = [word]
    while before[word]:
        word = before[word]
        path.append(word)
    return path[::-1]


def show(near, start, end):
    before = explore(near, start)
    if end in before:
        path = ladder(before, end)
        print(f"{start} to {end} in {len(path) - 1}: {' '.join(path)}")
    else:
        print(f"{start} to {end}: no way")


class Random:
    def __init__(self, state):
        self.state = state

    def below(self, limit):
        self.state = self.state * 48271 % 2147483647
        return self.state % limit


near = neighbours(WORDS)
for start, end in (("cold", "warm"), ("lead", "gold"), ("wise", "fool"), ("zebu", "onyx")):
    show(near, start, end)
seen = set()
sizes = []
for word in WORDS:
    if word not in seen:
        group = explore(near, word)
        seen |= group.keys()
        sizes.append(len(group))
print("groups:", *sorted(sizes, reverse=True))

random = Random(3)
made = list(dict.fromkeys("".join("aeiolnrst"[random.below(9)] for _ in range(5)) for _ in range(6000)))
near = neighbours(made)
print(f"{len(made)} made words, {sum(len(others) for others in near.values()) // 2} pairs")
longest = []
for start in made[:40]:
    before = explore(near, start)
    path = ladder(before, list(before)[-1])
    if len(path) > len(longest):
        longest = path
print(f"longest: {' '.join(longest)}")
