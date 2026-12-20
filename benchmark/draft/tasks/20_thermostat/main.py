from collections import deque

recent = deque(maxlen=3)
heating = False
for reading in [18, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17]:
    recent.append(reading)
    average = sum(recent) / len(recent)
    if average < 19:
        heating = True
    if average > 21:
        heating = False
    print(f"{average:.2f} {'on' if heating else 'off'}")
