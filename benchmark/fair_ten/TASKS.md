# Ten programs

Write each one as a single file, named after the task. Each prints exactly what is in `expected/NAME.txt`. Use the algorithm that is described, and anything from the language's standard library that helps.

Several tasks use the same small random generator: `seed` starts at 42, and `next(limit)` sets `seed = (seed * 3877 + 29573) % 139968` and gives `seed * limit // 139968`. Calls happen in the order in which the text mentions them.

## collatz
For each start from 1 to 500000, count the steps of the Collatz sequence down to 1, where the start itself counts as the first step (1 has 1 step). An even n becomes n / 2, an odd one 3n + 1. No table of earlier results. Print the first start with the most steps.

## look_and_say
Start with the text "1". 49 times, replace it by its description: each run of the same digit becomes how long it is and the digit. Print the length and how often the digits 1, 2 and 3 are in it.

## mandelbrot
A picture of 600 columns and 400 rows, at most 200 steps. For each point, cx = col * 3 / 600 - 2 and cy = row * 2 / 400 - 1. x and y start at 0. In step i (from 0), if x² + y² > 4 the escape time is i; otherwise y becomes 2xy + cy and x becomes x² - y² + cx (both from the old values). A point that never escapes has the time 200 and is inside. Print how many are inside and the sum of all escape times.

## heat
A plate of 200 by 200 decimals, all 0, except the first row, which is 100. 500 times, every cell that is not on the edge becomes the average of its four neighbours, all from the previous plate. Print the sum of each row added together with 3 decimals, and column 100 of the rows 1, 10, 50 and 100 with 4 decimals.

## huffman
Make a text of 1000000 letters: for each letter, set the seed twice as in the generator above, take a = seed % 26 after the first and b = seed % 26 after the second time, and use letter number min(a, b) of the alphabet (0 is a). Build a Huffman tree: a leaf for each letter in alphabetical order, then again and again join the two nodes with the smallest count (of equal ones, the one made first); the first taken is the left one. Left is 0, right is 1. Print for each letter in alphabetical order its count and code, then the number of bits of the encoded text. Encode the text as a text of 0 and 1, decode that with the tree, and print whether the result is the same.

## json_reader
Do not use a JSON library. Make a JSON text with a list of 30000 records, joined by ", ". Record i (from 0) is `{"id": i, "name": NAME, "score": SCORE, "tags": [TAGS], "active": ACTIVE, "boss": BOSS}`. The name is `the \"i\"` with the backslashes in the JSON if i is divisible by 10, otherwise `useri`. The score is next(1000) - 500. There are next(4) tags, `"tN"` with N = next(50), joined by ", ". Active is true if next(2) is 1. The boss is null if i is divisible by 3, otherwise `{"id": next(i), "since": 1990 + next(30)}`. Then parse the text into values (null, true and false, whole numbers, texts with backslash escapes for `"` and `\`, lists, objects) with a parser written by hand. Go through all values and print the size of the text, the number of values (each list and object counts too, the keys do not), the greatest depth (the outer list has depth 1), the sum of all numbers and the number of letters in all text values (not keys). Write the value of record 10 as JSON again, in the same format, and print whether writing everything gives the same text.

## cheapest_road
A map of 700 by 700 cells. The cost of each cell, row by row, is 1 + seed % 9 after setting the seed as above. Find the cheapest way from the top left to the bottom right cell, moving up, down, left and right, with Dijkstra's algorithm and a priority queue. Both ends count. Entries in the queue are ordered by distance, then by cell number (row * 700 + column); an entry whose distance is no longer the best is skipped, and the search stops when the last cell is taken out. Look at the neighbours in the order up, down, left, right, and only a shorter distance replaces an old one. Print the cost, the number of cells on the way, how often the way turns, and how many entries were taken out and not skipped.

## autocomplete
The syllables are ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze. A random word has 2 + next(3) syllables, each one number next(20). Put 100000 random words into a trie that counts how often each word was added. Then 3000 times: make a random word, take its first 4 letters as a prefix, and find all words in the trie that start with it, the most frequent first and equal ones in alphabetical order. Print the first 5 prefixes with their best 3 words and counts, then the number of all matches together, and the sum of the counts of the best 3 of each search.

## spreadsheet
A sheet has the columns A to Z and the rows 1 to 200. A cell holds a formula with whole numbers, cells such as B12, +, - and *, brackets, and SUM, MIN and MAX of a range such as SUM(A1:C9). A value is worked out when it is needed and kept until the sheet is cleared; the formula is parsed each time it is worked out. A cell that needs itself is bad, and so is every cell that uses a bad one; its value then counts as whatever is there (0 at the start, or the one from before).
Column number c (A is 0) and row r, set column by column: for A the number r * 37 % 101. Otherwise let P be the column before and k = (c + r) % 4. If k is 0 and r > 1: `Pr+P(r-1)`. If k is 1: `MAX(Ar:Pr)-MIN(Ar:Pr)+c`. If k is 2: `SUM(A1:Ar)-Pr`. Otherwise: `(Pr+3)*2-Ar`. For example, C5 is `(B5+3)*2-A5`. Then X9 becomes `Y9+1` and Y9 `X9*2`.
30 rounds, i from 0: set A1 to i * 10, clear all kept values, work out every cell, count the bad ones and add up the others, and set checksum = (checksum * 31 + the absolute total) % 1000007, starting from 0. Print the last total, the last number of bad cells, the checksum, and the cells A1, E7, M100, Z200, X9 and Z9, with CYCLE for a bad one.

## airport
Six airlines: Aero, Borealis, Condor, Delta, Eagle, Falcon. 2 runways, 22 gates, 60000 flights. All randomness uses one generator. For each flight: the time (from 0) goes up by next(6), the airline is number next(6), the fuel lasts 20 + next(40), and it is heavy if next(5) is 0. It arrives at that time, and its deadline is the arrival plus the fuel. After the last flight, with T its arrival, add an event "storm over" at n * 1000 + 50 for each n from 0 to T // 1000 + 1.
Handle the events in the order of their time, and equal ones in the order they were made:
- An arriving flight joins the flights that wait to land.
- When a runway becomes free after a landing, that flight is ready to leave 40 later, or 65 if it is heavy. After a take-off, its airline has one more departed flight.
- A flight that is ready joins the end of the line of flights that wait to leave.
- "Storm over" does nothing itself.
After every event: first, flights that wait to land and whose deadline is before now are diverted: they leave and count for their airline. Then remember the longest number of flights waiting to land. In a storm (time % 1000 < 50) nothing else happens. Otherwise, as long as a runway is free: if a flight waits to land and a gate is free, the one with the smallest deadline (the first of equal ones) lands and takes the gate; otherwise the first in the line to leave takes off and frees its gate; otherwise stop. Either one keeps the runway for 2, or 3 if it is heavy. The delay of an airline goes up by the time a flight waited to land, and by the time it waited to leave after it was ready.
Print a table of the airlines with the numbers landed, diverted and departed and the average delay for each landed flight: the delay * 100 // the number landed (at least 1), shown divided by 100 with 2 decimals. Sort by that average, then by name. Then print the longest queue and the time of the last event.
