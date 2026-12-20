PAIRS = {")": "(", "]": "[", "}": "{"}


def balanced(text):
    stack = []
    for letter in text:
        if letter in "([{":
            stack.append(letter)
        elif letter in PAIRS:
            if not stack or stack.pop() != PAIRS[letter]:
                return False
    return not stack


for text in ["(a[1]{b})", "(]", "((", "ok"]:
    print(text, "yes" if balanced(text) else "no")
