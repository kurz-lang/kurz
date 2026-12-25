from collections import defaultdict
from typing import NamedTuple

PACKETS = 1500
TIMEOUT = 20
WINDOWS = (1, 4, 12, 30)
LOSSES = (0, 5, 15, 30, 50)


class Random:
    def __init__(self):
        self.seed = 42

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
        self.next_to_pass = 0
        self.waiting = set()
        self.doubles = 0
        self.most_waiting = 0

    def receive(self, number):
        if number < self.next_to_pass or number in self.waiting:
            self.doubles += 1
            return
        self.waiting.add(number)
        while self.next_to_pass in self.waiting:
            self.waiting.remove(self.next_to_pass)
            self.next_to_pass += 1
        self.most_waiting = max(self.most_waiting, len(self.waiting))


class Sender:
    def __init__(self, window):
        self.window = window
        self.confirmed = [False] * PACKETS
        self.lowest_open = 0
        self.last_sent = []
        self.sent = 0
        self.again = 0

    @property
    def finished(self):
        return self.lowest_open == PACKETS

    def confirm(self, number):
        self.confirmed[number] = True
        while not self.finished and self.confirmed[self.lowest_open]:
            self.lowest_open += 1

    def choose_packet(self, tick):
        never_sent = len(self.last_sent)
        for number in range(self.lowest_open, never_sent):
            if not self.confirmed[number] and tick - self.last_sent[number] >= TIMEOUT:
                self.last_sent[number] = tick
                self.sent += 1
                self.again += 1
                return number
        if never_sent < min(PACKETS, self.lowest_open + self.window):
            self.last_sent.append(tick)
            self.sent += 1
            return never_sent
        return None


class Result(NamedTuple):
    ticks: int
    sent: int
    again: int
    doubles: int
    most_waiting: int


def simulate(random, window, loss):
    forward = Line(random, loss)
    backward = Line(random, loss)
    receiver = Receiver()
    sender = Sender(window)
    tick = 0
    while True:
        for number in forward.take(tick):
            receiver.receive(number)
            backward.put(number, tick)
        for number in backward.take(tick):
            sender.confirm(number)
        if sender.finished:
            return Result(
                tick, sender.sent, sender.again, receiver.doubles, receiver.most_waiting
            )
        number = sender.choose_packet(tick)
        if number is not None:
            forward.put(number, tick)
        tick += 1


def main():
    random = Random()
    total_ticks = 0
    print("window  loss   ticks    sent   again  double    most   speed")
    for window in WINDOWS:
        for loss in LOSSES:
            result = simulate(random, window, loss)
            total_ticks += result.ticks
            columns = "".join(f"{value:8}" for value in result)
            print(f"{window:6}{loss:6}{columns}{PACKETS / result.ticks:8.3f}")
    print(f"ticks altogether: {total_ticks}")


if __name__ == "__main__":
    main()
