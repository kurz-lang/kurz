import re
from collections import Counter

with open("text.txt") as file:
    counts = Counter(re.findall(r"[a-z]+", file.read().lower()))
for word, count in sorted(counts.items(), key=lambda item: (-item[1], item[0]))[:5]:
    print(word, count)
