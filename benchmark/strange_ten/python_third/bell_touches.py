START = "123456"
CALLS = {"P": "12", "B": "14", "S": "1234"}
METHODS = {
    "first": "x.16.x.16.x.16.x.16.x.16.x",
    "second": "x.16.x.36.x.36.x.36.x.16.x",
}
MAX_LEADS = 10


def apply_change(row, change):
    bells = list(row)
    moving = [place for place in range(len(row)) if str(place + 1) not in change]
    for left, right in zip(moving[::2], moving[1::2]):
        bells[left], bells[right] = bells[right], bells[left]
    return "".join(bells)


def ring_lead(row, method, call):
    rows = []
    for change in [*method.split("."), CALLS[call]]:
        row = apply_change(row, change)
        rows.append(row)
    return rows


def find_touches(method):
    leads = {}

    def search(row, calls, rows):
        for call in CALLS:
            if (row, call) not in leads:
                leads[row, call] = ring_lead(row, method, call)
            lead = leads[row, call]
            all_rows = rows + lead
            if START in lead[:-1] or len(set(all_rows)) < len(all_rows):
                continue
            touch = calls + call
            if lead[-1] == START:
                yield touch, all_rows
            elif len(touch) < MAX_LEADS:
                yield from search(lead[-1], touch, all_rows)

    return search(START, "", [])


def count_music(rows):
    return sum(row.endswith("56") for row in rows)


def main():
    for name, method in METHODS.items():
        print(f"{name} method")
        touches = list(find_touches(method))
        by_length = {}
        for touch, _ in touches:
            by_length.setdefault(len(touch), []).append(touch)
        for length, group in sorted(by_length.items()):
            print(f"{length} leads: {len(group)} touches, first {group[0]}")
        touch, rows = max(touches, key=lambda item: count_music(item[1]))
        print(f"most music: {touch} with {count_music(rows)} of {len(rows)} rows")
    print(START, *ring_lead(START, METHODS["second"], "B"))


if __name__ == "__main__":
    main()
