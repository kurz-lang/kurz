from collections import Counter
from string import ascii_lowercase

CONSONANTS = "bdfgklmnprst"
VOWELS = "aeiou"
WORD_COUNT = 500
MISSPELLED_COUNT = 100
SHOWN_WORDS = 12
SHOWN_SUGGESTIONS = 4


class Random:
    def __init__(self, seed: int = 42) -> None:
        self.seed = seed

    def next(self, limit: int) -> int:
        self.seed = (self.seed * 3877 + 29573) % 139968
        return self.seed * limit // 139968

    def choice(self, items: str) -> str:
        return items[self.next(len(items))]


def make_words(random: Random) -> list[str]:
    words: dict[str, None] = {}
    while len(words) < WORD_COUNT:
        syllable_count = 2 + random.next(3)
        word = "".join(
            random.choice(CONSONANTS) + random.choice(VOWELS)
            for _ in range(syllable_count)
        )
        words[word] = None
    return list(words)


def change_once(word: str, random: Random) -> str:
    match random.next(4):
        case 0:
            place = random.next(len(word))
            return word[:place] + word[place + 1 :]
        case 1:
            place = random.next(len(word) + 1)
            return word[:place] + random.choice(ascii_lowercase) + word[place:]
        case 2:
            place = random.next(len(word))
            return word[:place] + random.choice(ascii_lowercase) + word[place + 1 :]
        case _:
            place = random.next(len(word) - 1)
            return word[:place] + word[place + 1] + word[place] + word[place + 2 :]


def misspell(word: str, random: Random) -> str:
    for _ in range(1 + random.next(3)):
        word = change_once(word, random)
    return word


def edit_distance(first: str, second: str) -> int:
    previous = list(range(len(second) + 1))
    for row, first_letter in enumerate(first, start=1):
        current = [row]
        for column, second_letter in enumerate(second, start=1):
            current.append(
                min(
                    previous[column] + 1,
                    current[column - 1] + 1,
                    previous[column - 1] + (first_letter != second_letter),
                )
            )
        previous = current
    return previous[-1]


def suggest(misspelled: str, words: list[str]) -> tuple[int, list[str]]:
    distances = {word: edit_distance(misspelled, word) for word in words}
    smallest = min(distances.values())
    return smallest, sorted(
        word for word, distance in distances.items() if distance == smallest
    )


def main() -> None:
    random = Random()
    words = make_words(random)
    distance_counts: Counter[int] = Counter()
    first_is_original = 0
    several_suggestions = 0

    for number in range(MISSPELLED_COUNT):
        original = words[random.next(WORD_COUNT)]
        misspelled = misspell(original, random)
        distance, suggestions = suggest(misspelled, words)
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
