def shift(text, amount):
    result = []
    for letter in text:
        if "a" <= letter <= "z":
            letter = chr((ord(letter) - ord("a") + amount) % 26 + ord("a"))
        result.append(letter)
    return "".join(result)


secret = shift("meet me at noon", 3)
print(secret)
print(shift(secret, -3))
