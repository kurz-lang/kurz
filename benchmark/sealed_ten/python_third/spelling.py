from collections import Counter
from string import ascii_lowercase

CONSONANTS = "bdfgklmnprst"
VOWELS = "aeiou"
WORD_COUNT = 500
MISSPELLED_COUNT = 100


class Random:
    def __init__(self, seed=42):
        self.seed = seed

    def next(self, limit):
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968


def make_word(random):
    syllables = 2 + random.next(3)
    return "".join(
        CONSONANTS[random.next(len(CONSONANTS))] + VOWELS[random.next(len(VOWELS))]
        for _ in range(syllables)
    )


def make_words(random):
    words = {}
    while len(words) < WORD_COUNT:
        words[make_word(random)] = None
    return list(words)


def change(word, random):
    kind = random.next(4)
    length = len(word)
    if kind == 0:
        place = random.next(length)
        return word[:place] + word[place + 1 :]
    if kind == 1:
        place = random.next(length + 1)
        return word[:place] + ascii_lowercase[random.next(26)] + word[place:]
    if kind == 2:
        place = random.next(length)
        return word[:place] + ascii_lowercase[random.next(26)] + word[place + 1 :]
    place = random.next(length - 1)
    return word[:place] + word[place + 1] + word[place] + word[place + 2 :]


def misspell(word, random):
    for _ in range(1 + random.next(3)):
        word = change(word, random)
    return word


def edit_distance(source, target):
    previous = list(range(len(target) + 1))
    for row, source_letter in enumerate(source, 1):
        current = [row]
        for column, target_letter in enumerate(target, 1):
            current.append(
                min(
                    previous[column] + 1,
                    current[column - 1] + 1,
                    previous[column - 1] + (source_letter != target_letter),
                )
            )
        previous = current
    return previous[-1]


def suggest(misspelled, words):
    distances = {word: edit_distance(misspelled, word) for word in words}
    smallest = min(distances.values())
    return smallest, sorted(word for word in words if distances[word] == smallest)


def main():
    random = Random()
    words = make_words(random)
    distance_counts = Counter()
    first_right = 0
    ambiguous = 0

    for index in range(MISSPELLED_COUNT):
        original = words[random.next(WORD_COUNT)]
        misspelled = misspell(original, random)
        distance, suggestions = suggest(misspelled, words)
        if index < 12:
            print(f"{misspelled} ({original}): {distance} {' '.join(suggestions[:4])}")
        distance_counts[distance] += 1
        first_right += suggestions[0] == original
        ambiguous += len(suggestions) > 1

    for distance, count in sorted(distance_counts.items()):
        print(f"distance {distance}: {count}")
    print(first_right, ambiguous)


if __name__ == "__main__":
    main()
