from collections import defaultdict
from dataclasses import dataclass, field
import re


@dataclass
class Book:
    title: str
    author: str
    copies: int = 1
    waiting: list = field(default_factory=list)


class Library:
    def __init__(self):
        self.books, self.loans = {}, defaultdict(list)

    def add(self, book):
        self.books[book.title] = book

    def borrow(self, person, title):
        if title not in self.books:
            raise ValueError(f"no book called {title}")
        book = self.books[title]
        if len(self.loans[person]) == 2:
            raise ValueError(f"{person} already has 2 books")
        if book.copies == 0:
            book.waiting.append(person)
            raise ValueError(f"{title} is out, {len(book.waiting)} waiting")
        book.copies -= 1
        self.loans[person].append(title)
        return f"{person} borrows {title}"

    def give_back(self, person, title):
        if title not in self.loans[person]:
            raise ValueError(f"{person} does not have {title}")
        self.loans[person].remove(title)
        book = self.books[title]
        book.copies += 1
        if not book.waiting:
            return f"{person} returns {title}"
        return self.borrow(book.waiting.pop(0), title)


library = Library()
library.add(Book("Emma", "Austen"))
library.add(Book("Dune", "Herbert", 2))
library.add(Book("Persuasion", "Austen"))
for line in "+Ana Emma;+Bo Emma;+Ana Dune;+Ana Persuasion;-Bo Dune;-Ana Emma;+Cy Ulysses".split(";"):
    sign, person, title = re.match(r"(.)(\w+) (.*)", line).groups()
    try:
        print(library.borrow(person, title) if sign == "+" else library.give_back(person, title))
    except ValueError as problem:
        print(f"sorry: {problem}")
for person, titles in sorted(library.loans.items(), key=lambda x: -len(x[1])):
    if titles:
        print(f"{person}: {', '.join(titles)}")
copies = defaultdict(int)
for book in library.books.values():
    copies[book.author] += book.copies
for author, count in copies.items():
    print(author, count)
