import re


def calculate(text):
    tokens = re.findall(r"[0-9.]+|[-+*/()]", text)

    def factor():
        token = tokens.pop(0)
        if token == "-":
            return -factor()
        if token != "(":
            return float(token)
        value = total()
        tokens.pop(0)
        return value

    def product():
        value = factor()
        while tokens and tokens[0] in "*/":
            if tokens.pop(0) == "*":
                value *= factor()
            else:
                value /= factor()
        return value

    def total():
        value = product()
        while tokens and tokens[0] in "+-":
            if tokens.pop(0) == "+":
                value += product()
            else:
                value -= product()
        return value

    return total()


for text in ["2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2"]:
    print(f"{calculate(text):.2f}")
