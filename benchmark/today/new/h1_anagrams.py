from collections import defaultdict

groups = defaultdict(list)
for word in ["listen", "silent", "enlist", "google", "elbow", "below"]:
    groups["".join(sorted(word))].append(word)
for words in groups.values():
    if len(words) > 1:
        print(*words)
