from collections import defaultdict
from dataclasses import dataclass

PACKETS = 1500
TIMEOUT = 20
WINDOWS = (1, 4, 12, 30)
LOSSES = (0, 5, 15, 30, 50)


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

    def put(self, tick, number):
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
        self.most_waiting = max(self.most_waiting, len(self.received) - self.passed_on)


class Sender:
    def __init__(self, window):
        self.window = window
        self.last_sent = []
        self.confirmed = [False] * PACKETS
        self.lowest_open = 0
        self.sent = 0

    @property
    def finished(self):
        return self.lowest_open == PACKETS

    @property
    def sent_again(self):
        return self.sent - len(self.last_sent)

    def confirm(self, number):
        self.confirmed[number] = True
        while not self.finished and self.confirmed[self.lowest_open]:
            self.lowest_open += 1

    def choose_packet(self, tick):
        fresh = len(self.last_sent)
        for number in range(self.lowest_open, fresh):
            if not self.confirmed[number] and tick - self.last_sent[number] >= TIMEOUT:
                self.last_sent[number] = tick
                self.sent += 1
                return number
        if fresh < min(PACKETS, self.lowest_open + self.window):
            self.last_sent.append(tick)
            self.sent += 1
            return fresh
        return None


@dataclass
class Result:
    ticks: int
    sent: int
    again: int
    doubles: int
    most_waiting: int


def simulate(random, window, loss):
    to_receiver = Line(random, loss)
    to_sender = Line(random, loss)
    receiver = Receiver()
    sender = Sender(window)
    tick = 0
    while True:
        for number in to_receiver.take(tick):
            receiver.handle(number)
            to_sender.put(tick, number)
        for number in to_sender.take(tick):
            sender.confirm(number)
        if sender.finished:
            return Result(
                tick, sender.sent, sender.sent_again, receiver.doubles, receiver.most_waiting
            )
        packet = sender.choose_packet(tick)
        if packet is not None:
            to_receiver.put(tick, packet)
        tick += 1


def main():
    random = Random()
    total = 0
    print("window  loss   ticks    sent   again  double    most   speed")
    for window in WINDOWS:
        for loss in LOSSES:
            run = simulate(random, window, loss)
            total += run.ticks
            print(
                f"{window:6}{loss:6}{run.ticks:8}{run.sent:8}{run.again:8}"
                f"{run.doubles:8}{run.most_waiting:8}{PACKETS / run.ticks:8.3f}"
            )
    print(f"ticks altogether: {total}")


if __name__ == "__main__":
    main()
