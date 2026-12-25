NAMES = "Adler Brook Cedar Dunes Ember Frost Grove Heath Islet Junco Knoll Larch".split()
CANDIDATES = range(len(NAMES))
SEATS = 5
BALLOT_COUNT = 30000
VOTE = 10000


class Random:
    def __init__(self):
        self.seed = 42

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


def votes(value):
    return f"{value / VOTE:.4f}"


def hold_election(ballots, quota):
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

        supporters = {candidate: [] for candidate in sorted(running)}
        lost = 0
        for index, ballot in enumerate(ballots):
            favourite = next((c for c in ballot if c in running), None)
            if favourite is None:
                lost += values[index]
            else:
                supporters[favourite].append(index)
        totals = {
            candidate: sum(values[index] for index in indices)
            for candidate, indices in supporters.items()
        }

        chosen = max(totals, key=totals.get)
        if totals[chosen] >= quota:
            result = "elected"
            elected.append(chosen)
            surplus = totals[chosen] - quota
            for index in supporters[chosen]:
                values[index] = values[index] * surplus // totals[chosen]
        else:
            chosen = min(totals, key=totals.get)
            result = "out"
        running.remove(chosen)
        print(
            f"round {round_number}: {NAMES[chosen]} {result} "
            f"with {votes(totals[chosen])}, lost {votes(lost)}"
        )
    return elected


def count_preferences(ballots):
    preferences = [[0] * len(NAMES) for _ in NAMES]
    for ballot in ballots:
        behind = set(CANDIDATES)
        for candidate in ballot:
            behind.remove(candidate)
            for other in behind:
                preferences[candidate][other] += 1
    return preferences


def print_comparisons(ballots):
    preferences = count_preferences(ballots)
    rows = []
    for candidate in CANDIDATES:
        differences = [
            preferences[candidate][other] - preferences[other][candidate]
            for other in CANDIDATES
            if other != candidate
        ]
        wins = sum(difference > 0 for difference in differences)
        firsts = sum(ballot[0] == candidate for ballot in ballots)
        rows.append((NAMES[candidate], wins, min(differences), firsts))
    for name, wins, smallest, firsts in sorted(rows, key=lambda row: -row[1]):
        print(f"{name:<8}{wins:4}{smallest:8}{firsts:8}")


def main():
    random = Random()
    ballots = [make_ballot(random) for _ in range(BALLOT_COUNT)]
    quota = BALLOT_COUNT // (SEATS + 1) + 1
    print(f"quota {quota}")
    elected = hold_election(ballots, quota * VOTE)
    print("elected:", *(NAMES[candidate] for candidate in elected))
    print_comparisons(ballots)


if __name__ == "__main__":
    main()
