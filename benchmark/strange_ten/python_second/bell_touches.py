from functools import cache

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


@cache
def ring_lead(method, call, row):
    rows = []
    for change in [*method.split("."), CALLS[call]]:
        row = apply_change(row, change)
        rows.append(row)
    return rows


def find_touches(method, calls="", rows=(START,)):
    if len(calls) == MAX_LEADS:
        return
    for call in CALLS:
        lead = ring_lead(method, call, rows[-1])
        longer_rows = (*rows, *lead)
        different = len(set(longer_rows))
        if lead[-1] == START and different == len(longer_rows) - 1:
            yield calls + call, longer_rows[1:]
        elif different == len(longer_rows):
            yield from find_touches(method, calls + call, longer_rows)


def count_music(rows):
    return sum(row.endswith("56") for row in rows)


def main():
    for name, method in METHODS.items():
        touches = list(find_touches(method))
        print(f"{name} method")
        for leads in range(1, MAX_LEADS + 1):
            matching = [calls for calls, _ in touches if len(calls) == leads]
            if matching:
                print(f"{leads} leads: {len(matching)} touches, first {matching[0]}")
        calls, rows = max(touches, key=lambda touch: count_music(touch[1]))
        print(f"most music: {calls} with {count_music(rows)} of {len(rows)} rows")
    print(START, *ring_lead(METHODS["second"], "B", START))


if __name__ == "__main__":
    main()
