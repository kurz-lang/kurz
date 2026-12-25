# Ten programs

Write each one as a single file, named after the task. Each prints exactly what is in `expected/NAME.txt`. Use the algorithm that is described, and anything from the language's standard library that helps.

Several tasks use the same small random generator: `seed` starts at 42, and `next(limit)` sets `seed = (seed * 3877 + 29573) % 139968` and gives `seed * limit // 139968`. Calls happen in the order in which the text mentions them. "Number next(k)" of a list counts from 0.

## digits
Work with whole numbers of any length, kept as a list of groups of 4 digits (0 to 9999), the lowest group first; do not use ready-made big numbers. First work out 3000! (the product of all numbers from 1 to 3000) by multiplying a long number with each small one in turn and carrying from group to group. Print the number of its digits, the sum of its digits, the number of zeros at its end, its first 30 digits, and then for each digit from 0 to 9 a line with how often it occurs in the whole number, as `0: 123`.
Then find the first Fibonacci number with at least 1000 digits by adding long numbers. The first two Fibonacci numbers are 1 and 1, and have the places 1 and 2. Print its place, and on the next line its first 20 and its last 20 digits, separated by a space.

## spelling
Make 500 different words: a word has 2 + next(3) syllables, and each syllable is letter next(12) of `bdfgklmnprst` followed by letter next(5) of `aeiou`. A word that was already made is thrown away, and the next one is tried, until there are 500.
Then misspell 100 words, one after the other. Take word number next(500), and change it 1 + next(3) times. For each change, kind = next(4), and with n as the present length of the word:
- kind 0 deletes the letter at place next(n) (places count from 0);
- kind 1 puts a new letter in front of place p, where p = next(n + 1) is called first and the letter is number next(26) of the alphabet (p = n puts it at the end);
- kind 2 replaces the letter at place p, where p = next(n) is called first, by letter next(26) of the alphabet (it may be the same one);
- kind 3 swaps the letters at places p and p + 1, where p = next(n - 1).

For each misspelled word work out its distance to all 500 words: the smallest number of steps that turn one into the other, where a step inserts, deletes or replaces one letter (a swap is not a step of its own). Use the usual table of the distances between the beginnings of both words. The suggestions are all words with the smallest distance, in alphabetical order.
For the first 12 misspelled words print a line with the misspelled word, the original one, the smallest distance and the first 4 suggestions (or fewer, if there are not so many), as `xekodi (kekodi): 1 kekodi kebodi`. Then for each smallest distance that occurred, from the lowest up, print how many of the 100 words had it, as `distance 1: 12`. Last, print on one line for how many the first suggestion was the original word, and for how many there was more than one suggestion.

## machine
Write a small computer that runs the program below. It has 8 registers, a to h, a memory of 1000 cells numbered from 0, and a stack; registers and cells start at 0. In the program, `#` and everything after it on the line is a comment, and spaces at the start of a line and empty lines do not matter. A line can begin with a label, a name and `:`, which stands for the instruction that follows. An instruction is a name and its parts, separated by spaces. Below, R is a register, L a label, and V and W are either a register, whose value is meant, or a whole number.
- `set R V` puts V into R. `add R V`, `sub R V`, `mul R V`, `div R V` and `mod R V` change R by V; div is whole division and mod its remainder (neither ever sees a negative number).
- `load R V` puts the value of memory cell V into R. `store V W` puts W into memory cell V.
- `jump L` goes on at L. `jless V W L` does so only if V < W, and `jsame V W L` only if V = W.
- `push V` puts V on the stack, `pop R` takes the top value off the stack into R. `call L` puts the place of the following instruction on the same stack and goes on at L; `ret` takes a place off the stack and goes on there.
- `print V` prints V on a line of its own. `halt` ends the program.

The program must be part of your source as text, exactly as it is here, and must be read from that text at the start:
```
# make 300 numbers
      set a 0
      set b 7
fill: mul b 421
      add b 1663
      mod b 7875
      store a b
      add a 1
      jless a 300 fill
      call sort
      load c 0
      print c
      load c 150
      print c
      load c 299
      print c

# add up the greatest common divisors of neighbours
      set a 1
      set h 0
more: load b a
      set c a
      sub c 1
      load c c
      call gcd
      add h b
      add a 1
      jless a 300 more
      print h
      div h 299
      print h
      set a 20
      call fib
      print a
      halt

gcd:  jsame c 0 end   # of b and c, into b
      set d b
      mod d c
      set b c
      set c d
      jump gcd
end:  ret

sort: set d 299
pass: set e 0
step: load f e
      set g e
      add g 1
      load c g
      jless f c keep
      store e c
      store g f
keep: add e 1
      jless e d step
      sub d 1
      jless 0 d pass
      ret

fib:  jless a 2 end   # of a, into a
      push a
      sub a 1
      call fib
      pop b
      push a
      set a b
      sub a 2
      call fib
      pop b
      add a b
      ret
```
After it has ended, print a line like `12 instructions, 345 steps, stack 6`: the number of instructions in the program (without labels and comments), the number of instructions that were carried out (halt is one too), and the greatest number of values that were on the stack at once. Then print the registers as `a=1 b=2` and so on to h, separated by spaces. Then for each kind of instruction that was carried out, the most frequent first and equal ones in alphabetical order, print its name in 6 places on the left and how often it was carried out in 8 places on the right.

## poker
A deck has 36 cards: the ranks 6 7 8 9 T J Q K A, from low to high, in each of the suits C D H S. A card is written as rank and suit, such as `TS`. Play 8000 rounds with 5 players. For each round, make a new deck in order: first all ranks of C from low to high, then D, H and S. Shuffle it: for i from 35 down to 1, swap the cards at places i and next(i + 1) (places from 0). Then deal 25 cards from place 0 on, one card at a time to players 1 to 5 in turn, until each has 5.
The kinds of hands are, from the best to the worst: straight flush (a straight that is also a flush), four (of the same rank), full house (three of one rank and two of another), flush (all of one suit), straight (five ranks that follow each other; the ace is only the highest card, never a low one), three (of the same rank), two pairs, pair, high card (anything else). A hand counts as its best kind. Between two hands of the same kind, compare the ranks: put each rank of the hand once in a list, the ones that occur more often first, and those that occur equally often from high to low; the first difference between the lists decides, and the higher rank wins. Hands with equal lists are equally good; suits do not matter.
Players start with 0 chips and may go below 0. In each round every player pays 10 chips into the pot. The player with the best hand gets the whole pot. If several have equally good best hands, the pot is divided equally between them, in whole chips, and what is left over stays in the pot for the next round.
Print a line for each kind, from the best to the worst: its name in 15 places on the left, how many of all dealt hands were of this kind in 6 places on the right, and how many rounds were won with this kind in 6 places on the right (a round with several winners counts once). Then for each player a line `player 1: -50` with the chips at the end, then a line with the number of rounds that had several winners and the chips left in the pot at the end. Last, print the best hand of all (the first one if several are equally good: the earliest round, and in it the lowest player), as `round 12, player 3: TS 9S AH AD 6C`, with the cards in the order in which they were dealt.

## csv_orders
First write a text with orders, then read it back. Do both by hand, without a ready-made reader or writer for this format.
The text has records, each ended by a line break (one character, `\n`), also the last. A record has fields separated by commas. A field that contains a comma, a double quote or a line break is written between double quotes, and each double quote inside it is written twice; all other fields, also empty ones, are written as they are.
The first record is `number,customer,note,amount`. Then come 40000 orders with the numbers 1 to 40000. For each, the customer is number next(8) of this list, separated here by semicolons: `Miller, Anna`; `Chen`; `Bob "Bo" Ray`; `Silva`; `Haddad, Omar`; `Novak`; `Okafor, Ada`; `Berg`. The note is number next(6) of these: the empty text; `fine`; `call back, please`; `he said "later"`; the words `two` and `lines` with a line break between them; a single double quote `"`. The amount in cents is 1 + next(90000), and is written in euros with exactly two decimals, such as `7.05`. Last, special = next(40): if it is 0, the amount field is `n/a` instead; if it is 1, a fifth field `extra` follows the amount; if it is 2, the amount field is left out, so that the record has only three fields.
Print on one line the number of characters, of line breaks and of double quotes in the whole text.
Then read the whole text character by character with a small state machine (outside of quotes, inside of quotes, and after a quote inside of quotes, which was either the end or the first of two) and get back all records and their fields, without the quotes that were only added for writing. Leave out the first record. Print on one line the number of the other records, the number of those that do not have exactly 4 fields, and the number of those that have 4 fields but the amount `n/a`. Only the remaining, good orders count from here on.
Print a line for each customer, the highest sum of amounts first and equal ones in alphabetical order: the name in 14 places on the left, the number of orders in 6 places on the right, the sum in euros with 2 decimals in 13 places on the right, the average amount in euros with 2 decimals (rounded to the nearest) in 9 places on the right, then two spaces and the order with the highest amount (the lowest number, if several are equal) as `#123 899.99`. Last, print a line for each different note, the shortest first (they all have different lengths): its number of characters and how many orders have it, separated by a space.

## build_order
A project has 15000 jobs, numbered from 0. For each job i in turn: its time is 1 + next(20). Then, except for job 0, count = next(4), and that many times the job i - 1 - next(m), with m the smaller one of i and 50, is one that i needs. If the same job is chosen twice for i, it counts only once. A job can start when all jobs that it needs are finished.
The rest of a job is its own time plus the greatest rest among the jobs that need it (or only its own time, if none does). Since a job needs only jobs with lower numbers, work this out from the last job to the first, without recursion.
Print on one line the number of all needs (pairs of a job and one that it needs), the number of jobs that need nothing, and the number of jobs that no other needs. Then follow the longest chain: begin with the job with the greatest rest, and go on each time to the one with the greatest rest among those that need the present job, until no job needs it; of equal ones always take the lowest number. Print the rest of the first job of the chain and the number of jobs in the chain on one line, and the numbers of the first 8 jobs of the chain on the next, separated by spaces.
Then play through the project with 1, 3, 6, 9, 12, 15 and 20 workers, each time from the start. A worker does one job at a time, without a break until it is finished. At time 0 and at each time when jobs are finished: first all jobs that end at this time are finished, then the free workers start jobs that can start, those with the greatest rest first and equal ones by the lowest number, as long as there are free workers and such jobs. Use a priority queue for the jobs that can start. For each number of workers print a line like `3 workers: 1234, idle 5, queue 67`: the time when the last job is finished, the total time that workers had nothing to do until then (workers times that end, minus the sum of the times of all jobs), and the largest number of jobs that could have started but had no worker, counted each time directly after the free workers have started theirs.
Last, add 8 more needs, one after the other, which stay: a = next(15000), b = next(15000), and job a now also needs job b (if it already does, nothing changes). These can make circles, or a job can even need itself, so that some jobs can never start. After each one, count from the beginning how many jobs could ever be finished with all needs so far, by finishing jobs that need nothing unfinished until there are none left. Print `12 needs 34: 14000`.

## planets
Five bodies move in a plane and pull each other, with 64 bit decimals. Their names, masses, x and y, and the speeds vx and vy are:
```
Sun 1000    0    0    0     0
Ada 0.5    10    0    0    10.5
Bix 1       0   20   -7     0
Cor 0.2   -35    0    0    -5
Dun 2       0  -60    4.2   0
```
Before the start, set the speed of the Sun so that everything together stands still: its vx is minus the sum of mass times vx of the other four, divided by the mass of the Sun, and the same for vy.
Body a is accelerated by each other body b with the mass of b divided by the square of their distance, in the direction from a to b. (So the x part is the mass of b times (b.x - a.x), divided by the third power of the distance.) The energy is the sum of mass times speed squared divided by 2 over all bodies, minus the sum of the product of both masses divided by the distance over all pairs of bodies (each pair once).
Make 24000 steps of the length h = 0.005. In each step, first add h / 2 times the acceleration to the speed of each body, then add h times the speed to the place of each body, then work out all accelerations anew for the new places, and again add h / 2 times the acceleration to each speed. (The accelerations for the first half step are those of the places at the start.)
Print the energy with 6 decimals before the first step and after every 8000 steps. For each of the other four bodies keep, as seen from the Sun (its place minus the place of the Sun): the smallest and the greatest distance, at the start and after each step, and the number of rounds, which are the steps in which its y was below 0 before the step and is 0 or more after it. At the end print for each of the four, in the order above, a line like `Ada: 12 rounds, 9.1234 to 11.1234, at 1.1234 -2.1234`, with the smallest and the greatest distance and its own x and y at the end (not as seen from the Sun), all with 4 decimals.

## merge_sort
Make 20000 people. For each: the number, from 1; a name of 4 letters, each one letter next(26) of the small alphabet; the town, number next(7) of Quito, Bergen, Delhi, Accra, Kyoto, Boston, Lyon; the year 1950 + next(60); the points next(1000).
Write a merge sort yourself (not a ready-made sort) that is told which order to use, for example by a function that says whether one person comes before another. It works from the bottom up: with width 1, then 2, 4, 8 and so on, as long as the width is smaller than the number of people, go through the list from the start and merge each two neighbouring parts of this width into one. (The last part of a pass can be shorter, and if a part has no neighbour to its right, it stays as it is.) To merge, compare the first person that is left of the right part with the first that is left of the left part: if the one from the right comes before the one from the left, take the one from the right, otherwise the one from the left. When one part is empty, take the rest of the other without comparing. Count two things: the comparisons of two people, and the jumps: each time a person is taken from the right part after a comparison, add the number of people that are still left in the left part.
Sort three times, each time starting from the list as the sort before has left it:
1. by points, highest first (nothing else is compared, so people with equal points keep their order);
2. by town in alphabetical order, then in the same town by year, latest first, then in the same year by name in alphabetical order (people who are the same in all three keep their order);
3. by points, highest first, as in 1.

After each sort print the comparisons and the jumps on one line, and then the first 4 and the last 2 people of the list, one per line, as number, name, town, year and points, separated by spaces.

## paragraphs
Break paragraphs into lines of at most 50 characters, in two ways. The words are: a of the and rain cloud window yellow evening mountain butterfly understand comfortable neighbourhood. Make 400 paragraphs, one after the other: each has 80 + next(120) words, and each word is number next(14) of the list. Lines are made of whole words in their order, with one space between them, which gives the length of a line.
- greedy: put as many words as fit in the first line, then as many as fit in the second, and so on.
- best: the penalty of a line is the square of 50 minus its length, and the last line of a paragraph has none. Choose the breaks so that the sum of the penalties of the paragraph is as small as possible. Work from the end of the paragraph to its start: for each word, the smallest possible sum for the text from this word on, if a line begins with it. If several choices for a line give the same smallest sum, take the one with the most words in this line.

When a line is printed or checked for wide gaps, it is stretched to exactly 50 characters, except for the last line of a paragraph, which stays as it is: spread the spaces over the gaps between the words so that all gaps are equally wide, and if this does not come out even, the first gaps from the left get one space more each. (A line with only one word stays as it is.)
Print a line for greedy and then one for best, with the name, the number of lines in all paragraphs, the sum of all penalties, and the number of stretched lines with at least one gap of 3 or more spaces, separated by spaces. Then print the number of paragraphs that have the same breaks in both ways. Then find the paragraph that gains most (its penalty with greedy minus its penalty with best; the first one if several are equal), and print its number, counted from 1, and this gain on one line. Then print this paragraph as greedy breaks it and then as best breaks it, each time after an empty line: its first 8 lines, stretched, and then directly its last line, as it is. (The lines between them are left out.)

## lifts
A house has 20 floors, 0 to 19, and three lifts with room for 4 people each. Lifts 1 and 2 start at floor 0 and lift 3 at floor 10, all empty, with closed doors and without a direction. On each floor people wait in one queue for all lifts.
Time goes in seconds, from second 0. In each second two things happen.
First, only in the seconds before 40000: if next(5) is 0, a person comes. The floor is next(20), and the goal is next(19), plus 1 if this number is equal to the floor or higher. The person goes to the end of the queue of the floor.
Then lift 1, lift 2 and lift 3 act, one after the other; each does the first of these things that applies:
1. If its doors are open, it only waits: the doors stay open for the 3 seconds after the one in which they were opened, and in each of these the lift does nothing else. (In the fourth second after the opening it can act again.)
2. If somebody inside has this floor as goal, or if somebody waits on this floor and the lift is not full, it opens its doors. All with this floor as goal get out. Then people from the queue get in, the first of the queue first, whatever their goal is, until the lift is full or the queue is empty.
3. Its targets are the goals of all people inside and, only if it is not full, all floors where somebody waits. If it has no targets, it rests for this second, and has no direction any more.
4. Otherwise it moves one floor, in the same second in which it decides on the direction. If it has no direction, it takes the one to its nearest target (the lower one of two that are equally near). If it has a direction and there is a target further on in this direction, it keeps it. If there is none, it turns round.

The simulation ends after the first second, from second 39999 on, after which nobody waits and nobody is in a lift.
The waiting time of a person is the second of getting in minus the second of coming, and the travel time is the second of getting out minus the second of coming.
After every 10000 seconds (that is, at the end of seconds 9999, 19999 and so on), print a line like `10000: 15 (0), 3 (2), 11 (1), waiting 5`: the number of seconds that have passed, for each lift its floor and the number of people inside, and the number of people waiting on all floors together. At the end print on one line the number of people that came and the number of seconds that have passed; on the next line the average travel time with 2 decimals; on the next line the longest waiting time, the longest travel time and the largest number of people that waited on all floors together at the end of any second. Then print for each lift a line like `lift 1: carried 12, moved 34, opened 5, rested 6`: the people that got out, the floors it moved, how often it opened its doors, and the seconds in which it rested (point 3).
