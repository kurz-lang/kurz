from collections import defaultdict

ROUNDS = "123456"
CALLS = {"P": "12", "B": "14", "S": "1234"}
METHODS = {
    "first": "x.16.x.16.x.16.x.16.x.16.x",
    "second": "x.16.x.36.x.36.x.36.x.16.x",
}
MAX_LEADS = 10


def parse_change(text):
    order = list(range(len(ROUNDS)))
    moving = [place for place in order if str(place + 1) not in text]
    for left, right in zip(moving[::2], moving[1::2]):
        order[left], order[right] = right, left
    return order


def make_leads(method):
    fixed = [parse_change(change) for change in method.split(".")]
    return {call: [*fixed, parse_change(places)] for call, places in CALLS.items()}


def ring_lead(row, changes):
    rows = []
    for order in changes:
        row = "".join(row[place] for place in order)
        rows.append(row)
    return rows


def find_touches(leads, calls="", rows=(ROUNDS,)):
    if len(calls) == MAX_LEADS:
        return
    rung = set(rows)
    for call, changes in leads.items():
        lead = ring_lead(rows[-1], changes)
        extended = [*rows, *lead]
        if lead[-1] == ROUNDS and len(rung.union(lead)) == len(extended) - 1:
            yield calls + call, extended[1:]
        elif len(rung.union(lead)) == len(extended):
            yield from find_touches(leads, calls + call, extended)


def count_music(rows):
    return sum(row.endswith("56") for row in rows)


def main():
    for name, method in METHODS.items():
        touches = list(find_touches(make_leads(method)))
        by_length = defaultdict(list)
        for calls, _ in touches:
            by_length[len(calls)].append(calls)
        print(f"{name} method")
        for length, found in sorted(by_length.items()):
            print(f"{length} leads: {len(found)} touches, first {found[0]}")
        calls, rows = max(touches, key=lambda touch: count_music(touch[1]))
        print(f"most music: {calls} with {count_music(rows)} of {len(rows)} rows")
    print(ROUNDS, *ring_lead(ROUNDS, make_leads(METHODS["second"])["B"]))


if __name__ == "__main__":
    main()
