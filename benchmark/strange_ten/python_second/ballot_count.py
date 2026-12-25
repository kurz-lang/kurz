NAMES = "Adler Brook Cedar Dunes Ember Frost Grove Heath Islet Junco Knoll Larch".split()
CANDIDATES = range(len(NAMES))
SEATS = 5
BALLOT_COUNT = 30000
VOTE = 10000


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_ballot(random):
    ballot = []
    for _ in range(1 + random.next(6)):
        choice = min(random.next(12), random.next(12))
        if ballot and random.next(2) == 0:
            choice = (ballot[-1] + 4) % 12
        if choice not in ballot:
            ballot.append(choice)
    return ballot


def format_votes(value):
    return f"{value // VOTE}.{value % VOTE:04}"


def run_election(ballots, quota):
    values = [VOTE] * len(ballots)
    running = set(CANDIDATES)
    elected = []
    round_number = 0

    while len(elected) < SEATS:
        round_number += 1
        if len(running) == SEATS - len(elected):
            for candidate in sorted(running):
                print(f"round {round_number}: {NAMES[candidate]} elected without a count")
                elected.append(candidate)
            break

        totals = dict.fromkeys(sorted(running), 0)
        supporters = {candidate: [] for candidate in running}
        lost = 0
        for number, ballot in enumerate(ballots):
            favourite = next((choice for choice in ballot if choice in running), None)
            if favourite is None:
                lost += values[number]
            else:
                totals[favourite] += values[number]
                supporters[favourite].append(number)

        candidate = max(totals, key=totals.get)
        total = totals[candidate]
        if total >= quota:
            surplus = total - quota
            for number in supporters[candidate]:
                values[number] = values[number] * surplus // total
            elected.append(candidate)
            outcome = "elected"
        else:
            candidate = min(totals, key=totals.get)
            total = totals[candidate]
            outcome = "out"
        running.remove(candidate)
        print(
            f"round {round_number}: {NAMES[candidate]} {outcome} "
            f"with {format_votes(total)}, lost {format_votes(lost)}"
        )
    return elected


def count_preferences(ballots):
    preferred = [[0] * len(NAMES) for _ in NAMES]
    for ballot in ballots:
        others = set(CANDIDATES)
        for choice in ballot:
            others.remove(choice)
            for other in others:
                preferred[choice][other] += 1
    return preferred


def print_comparisons(ballots):
    preferred = count_preferences(ballots)
    differences = [
        [preferred[a][b] - preferred[b][a] for b in CANDIDATES if b != a] for a in CANDIDATES
    ]
    wins = [sum(difference > 0 for difference in row) for row in differences]
    firsts = [0] * len(NAMES)
    for ballot in ballots:
        firsts[ballot[0]] += 1
    for candidate in sorted(CANDIDATES, key=lambda candidate: -wins[candidate]):
        print(
            f"{NAMES[candidate]:<8}{wins[candidate]:4}"
            f"{min(differences[candidate]):8}{firsts[candidate]:8}"
        )


def main():
    random = Random()
    ballots = [make_ballot(random) for _ in range(BALLOT_COUNT)]
    quota = BALLOT_COUNT // (SEATS + 1) + 1
    print(f"quota {quota}")
    elected = run_election(ballots, quota * VOTE)
    print("elected:", *(NAMES[candidate] for candidate in elected))
    print_comparisons(ballots)


if __name__ == "__main__":
    main()
