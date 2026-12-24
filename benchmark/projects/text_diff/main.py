# Compares two texts line by line and shows the changes like diff -u
import sys

CONTEXT = 3


def common_lengths(old, new):
    """table[i][j] is the length of the longest common part of old[i:] and new[j:]"""
    table = [[0] * (len(new) + 1) for _ in range(len(old) + 1)]
    for i in range(len(old) - 1, -1, -1):
        row, below = table[i], table[i + 1]
        for j in range(len(new) - 1, -1, -1):
            if old[i] == new[j]:
                row[j] = below[j + 1] + 1
            else:
                row[j] = below[j] if below[j] >= row[j + 1] else row[j + 1]
    return table


def compare(old, new):
    """A list of (sign, line)"""
    numbers = {}
    a = [numbers.setdefault(line, len(numbers)) for line in old]
    b = [numbers.setdefault(line, len(numbers)) for line in new]
    table = common_lengths(a, b)
    changes, i, j = [], 0, 0
    while i < len(old) or j < len(new):
        if i < len(old) and j < len(new) and a[i] == b[j]:
            changes.append((" ", old[i]))
            i += 1
            j += 1
        elif j == len(new) or i < len(old) and table[i + 1][j] >= table[i][j + 1]:
            changes.append(("-", old[i]))
            i += 1
        else:
            changes.append(("+", new[j]))
            j += 1
    return changes


def show(changes):
    """Prints each group of changes with the lines around it"""
    changed = [k for k, (sign, _) in enumerate(changes) if sign != " "]
    groups = 0
    old_line, new_line, at, next = 1, 1, 0, 0
    while next < len(changed):
        start = max(changed[next] - CONTEXT, 0)
        while next + 1 < len(changed) and changed[next + 1] - changed[next] <= 2 * CONTEXT:
            next += 1
        end = min(changed[next] + CONTEXT + 1, len(changes))
        next += 1
        old_line += start - at
        new_line += start - at
        part = changes[start:end]
        old_count = sum(sign != "+" for sign, _ in part)
        new_count = sum(sign != "-" for sign, _ in part)
        print(f"@@ -{old_line},{old_count} +{new_line},{new_count} @@")
        for sign, line in part:
            print(sign + line)
        old_line += old_count
        new_line += new_count
        at = end
        groups += 1
    return groups


lines = open(sys.argv[1]).read().splitlines()
middle = lines.index("=====")
changes = compare(lines[:middle], lines[middle + 1 :])
groups = show(changes)
added = sum(sign == "+" for sign, _ in changes)
removed = sum(sign == "-" for sign, _ in changes)
print(f"{groups} groups, {added} lines added, {removed} removed, {len(changes) - added - removed} the same")
