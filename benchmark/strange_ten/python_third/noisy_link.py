from collections import defaultdict
from dataclasses import dataclass
from itertools import count

PACKETS = 1500
WINDOWS = (1, 4, 12, 30)
LOSSES = (0, 5, 15, 30, 50)
RESEND_AFTER = 20


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


class Line:
    def __init__(self, random, loss):
        self.random = random
        self.loss = loss
        self.arrivals = defaultdict(list)

    def put(self, number, tick):
        if self.random.next(100) >= self.loss:
            self.arrivals[tick + 4 + self.random.next(4)].append(number)

    def take(self, tick):
        return self.arrivals.pop(tick, [])


class Receiver:
    def __init__(self):
        self.received = set()
        self.passed_on = 0
        self.doubles = 0
        self.most_waiting = 0

    def handle(self, number):
        if number in self.received:
            self.doubles += 1
            return
        self.received.add(number)
        while self.passed_on in self.received:
            self.passed_on += 1
        waiting = len(self.received) - self.passed_on
        self.most_waiting = max(self.most_waiting, waiting)


class Sender:
    def __init__(self, window):
        self.window = window
        self.confirmed = set()
        self.lowest_unconfirmed = 0
        self.last_sent = []
        self.resent = 0

    @property
    def finished(self):
        return self.lowest_unconfirmed == PACKETS

    def confirm(self, number):
        self.confirmed.add(number)
        while self.lowest_unconfirmed in self.confirmed:
            self.lowest_unconfirmed += 1

    def choose_packet(self, tick):
        never_sent = len(self.last_sent)
        for number in range(self.lowest_unconfirmed, never_sent):
            if number not in self.confirmed and tick - self.last_sent[number] >= RESEND_AFTER:
                self.last_sent[number] = tick
                self.resent += 1
                return number
        if never_sent < min(PACKETS, self.lowest_unconfirmed + self.window):
            self.last_sent.append(tick)
            return never_sent
        return None


@dataclass
class Result:
    ticks: int
    sent: int
    again: int
    doubles: int
    most_waiting: int


def simulate(random, window, loss):
    packets = Line(random, loss)
    confirmations = Line(random, loss)
    receiver = Receiver()
    sender = Sender(window)
    for tick in count():
        for number in packets.take(tick):
            receiver.handle(number)
            confirmations.put(number, tick)
        for number in confirmations.take(tick):
            sender.confirm(number)
        if sender.finished:
            sent = PACKETS + sender.resent
            return Result(tick, sent, sender.resent, receiver.doubles, receiver.most_waiting)
        number = sender.choose_packet(tick)
        if number is not None:
            packets.put(number, tick)


def main():
    random = Random()
    total_ticks = 0
    print("window  loss   ticks    sent   again  double    most   speed")
    for window in WINDOWS:
        for loss in LOSSES:
            result = simulate(random, window, loss)
            total_ticks += result.ticks
            print(
                f"{window:6}{loss:6}{result.ticks:8}{result.sent:8}{result.again:8}"
                f"{result.doubles:8}{result.most_waiting:8}{PACKETS / result.ticks:8.3f}"
            )
    print(f"ticks altogether: {total_ticks}")


if __name__ == "__main__":
    main()
