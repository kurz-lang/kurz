def next_term(term):
    parts = []
    i = 0
    while i < len(term):
        j = i
        while j < len(term) and term[j] == term[i]:
            j += 1
        parts.append(f"{j - i}{term[i]}")
        i = j
    return "".join(parts)

term = "1"
for _ in range(49):
    term = next_term(term)
print("length", len(term))
for digit in "123":
    print(digit, term.count(digit))
