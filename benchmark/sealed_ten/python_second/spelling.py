from collections import Counter
from string import ascii_lowercase

CONSONANTS = "bdfgklmnprst"
VOWELS = "aeiou"
WORD_COUNT = 500
MISSPELLED_COUNT = 100
SHOWN_WORDS = 12
SHOWN_SUGGESTIONS = 4


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_word(random):
    syllables = 2 + random.next(3)
    letters = []
    for _ in range(syllables):
        letters.append(CONSONANTS[random.next(len(CONSONANTS))])
        letters.append(VOWELS[random.next(len(VOWELS))])
    return "".join(letters)


def make_words(random, count):
    words = {}
    while len(words) < count:
        words[make_word(random)] = True
    return list(words)


def misspell_once(random, word):
    kind = random.next(4)
    length = len(word)
    if kind == 0:
        place = random.next(length)
        return word[:place] + word[place + 1 :]
    if kind == 1:
        place = random.next(length + 1)
        letter = ascii_lowercase[random.next(26)]
        return word[:place] + letter + word[place:]
    if kind == 2:
        place = random.next(length)
        letter = ascii_lowercase[random.next(26)]
        return word[:place] + letter + word[place + 1 :]
    place = random.next(length - 1)
    return word[:place] + word[place + 1] + word[place] + word[place + 2 :]


def misspell(random, word):
    for _ in range(1 + random.next(3)):
        word = misspell_once(random, word)
    return word


def edit_distance(first, second):
    previous = list(range(len(second) + 1))
    for i, first_letter in enumerate(first, 1):
        current = [i]
        for j, second_letter in enumerate(second, 1):
            replaced = previous[j - 1] + (first_letter != second_letter)
            current.append(min(previous[j] + 1, current[j - 1] + 1, replaced))
        previous = current
    return previous[-1]


def find_suggestions(misspelled, words):
    distances = {word: edit_distance(misspelled, word) for word in words}
    smallest = min(distances.values())
    suggestions = sorted(word for word in words if distances[word] == smallest)
    return smallest, suggestions


def main():
    random = Random()
    words = make_words(random, WORD_COUNT)
    distance_counts = Counter()
    first_is_original = 0
    several_suggestions = 0

    for number in range(MISSPELLED_COUNT):
        original = words[random.next(WORD_COUNT)]
        misspelled = misspell(random, original)
        distance, suggestions = find_suggestions(misspelled, words)
        distance_counts[distance] += 1
        first_is_original += suggestions[0] == original
        several_suggestions += len(suggestions) > 1
        if number < SHOWN_WORDS:
            shown = " ".join(suggestions[:SHOWN_SUGGESTIONS])
            print(f"{misspelled} ({original}): {distance} {shown}")

    for distance, count in sorted(distance_counts.items()):
        print(f"distance {distance}: {count}")
    print(first_is_original, several_suggestions)


if __name__ == "__main__":
    main()
