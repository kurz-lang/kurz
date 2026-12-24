"""Draws ten projects at random from thirty ideas that were written down first. The seed is the date of the draw."""
import random
IDEAS = """bank ledger with transfers, limits and a statement
library loans with waiting lists and late fees
hospital bed planner with priorities
elevator simulation for a tall building
traffic lights at a crossing, simulated
game of life with patterns and statistics
snake game played by a simple robot
connect four with alpha-beta search
word ladder between two words
crossword filler for a small grid
tax and payslip calculator for a company
recipe scaler and shopping list from a text file
timetable maker for a school without clashes
warehouse robot that packs orders by shortest way
flight search with changes and prices
INI and CSV reader with checked columns and a report
command line parser with subcommands and help
roman numbers, words for numbers and unit conversion
polynomial calculator with roots by Newton
matrix solver with fractions
Huffman and run-length packing with bit writing
binary file format reader and writer with checksum
diffs and patches applied to a text
brainfuck compiler to steps, with optimised loops
type checker for a small language with functions
physics of bouncing balls with collisions
k-means clustering and nearest neighbours
stock exchange report with moving averages and signals
LRU cache and key-value store with expiry
job scheduler with dependencies, retries and a log""".split("\n")
for number in sorted(random.Random(20261224).sample(range(30), 10)): print(number + 1, IDEAS[number])
