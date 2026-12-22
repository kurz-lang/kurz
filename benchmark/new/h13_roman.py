NUMERALS = {1000: "M", 900: "CM", 500: "D", 400: "CD", 100: "C", 90: "XC", 50: "L", 40: "XL", 10: "X", 9: "IX", 5: "V", 4: "IV", 1: "I"}


def to_roman(number):
    result = ""
    for value, letters in NUMERALS.items():
        result += letters * (number // value)
        number %= value
    return result


def from_roman(text):
    total = 0
    for value, letters in NUMERALS.items():
        while text.startswith(letters):
            total += value
            text = text[len(letters):]
    return total


for number in [4, 9, 14, 1994, 2026]:
    roman = to_roman(number)
    print(number, roman, from_roman(roman))
