from itertools import count

NAMES = "Adler Brook Cedar Dunes Ember Frost Grove Heath Islet Junco Knoll Larch".split()
CANDIDATES = range(len(NAMES))
SEATS = 5
BALLOT_COUNT = 30000
VOTE = 10000
QUOTA = BALLOT_COUNT // (SEATS + 1) + 1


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


def hold_election(ballots):
    values = [VOTE] * len(ballots)
    running = set(CANDIDATES)
    elected = []
    for round_number in count(1):
        free_seats = SEATS - len(elected)
        if free_seats == 0:
            break
        if len(running) == free_seats:
            for candidate in sorted(running):
                print(f"round {round_number}: {NAMES[candidate]} elected without a count")
                elected.append(candidate)
            break

        supporters = {candidate: [] for candidate in sorted(running)}
        lost = 0
        for index, ballot in enumerate(ballots):
            favourite = next((choice for choice in ballot if choice in running), None)
            if favourite is None:
                lost += values[index]
            else:
                supporters[favourite].append(index)
        totals = {
            candidate: sum(values[index] for index in indices)
            for candidate, indices in supporters.items()
        }

        candidate = max(totals, key=totals.get)
        total = totals[candidate]
        surplus = total - QUOTA * VOTE
        if surplus >= 0:
            elected.append(candidate)
            for index in supporters[candidate]:
                values[index] = values[index] * surplus // total
            result = "elected"
        else:
            candidate = min(totals, key=totals.get)
            total = totals[candidate]
            result = "out"
        running.remove(candidate)
        print(
            f"round {round_number}: {NAMES[candidate]} {result} "
            f"with {format_votes(total)}, lost {format_votes(lost)}"
        )
    return elected


def count_preferences(ballots):
    preferences = [[0] * len(NAMES) for _ in NAMES]
    for ballot in ballots:
        worse = set(CANDIDATES)
        for candidate in ballot:
            worse.remove(candidate)
            for other in worse:
                preferences[candidate][other] += 1
    return preferences


def main():
    random = Random()
    ballots = [make_ballot(random) for _ in range(BALLOT_COUNT)]
    print(f"quota {QUOTA}")
    elected = hold_election(ballots)
    print(f"elected: {' '.join(NAMES[candidate] for candidate in elected)}")

    preferences = count_preferences(ballots)
    differences = [
        [
            preferences[candidate][other] - preferences[other][candidate]
            for other in CANDIDATES
            if other != candidate
        ]
        for candidate in CANDIDATES
    ]
    wins = [sum(difference > 0 for difference in row) for row in differences]
    for candidate in sorted(CANDIDATES, key=lambda candidate: -wins[candidate]):
        first_places = sum(ballot[0] == candidate for ballot in ballots)
        smallest = min(differences[candidate])
        print(f"{NAMES[candidate]:<8}{wins[candidate]:4}{smallest:8}{first_places:8}")


if __name__ == "__main__":
    main()
