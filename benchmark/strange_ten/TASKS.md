# Ten programs

Write each one as a single file, named after the task. Each prints exactly what is in `expected/NAME.txt`. Use the algorithm that is described, and anything from the language's standard library that helps.

Several tasks use the same small random generator: `seed` starts at 42, and `next(limit)` sets `seed = (seed * 3877 + 29573) % 139968` and gives `seed * limit // 139968`. Calls happen in the order in which the text mentions them.

In all tasks `//` is division of whole numbers that rounds down, "in 8 places on the right" means filled up with spaces on the left to a width of 8, and "in 8 places on the left" means filled up with spaces after the text. Whole numbers fit in 64 bits.

## odd_dice
A die has 6 faces, each with a number from 1 to 9, and here the six numbers always add up to 30. The order of the faces does not matter, so a die is written as its six digits from the smallest to the largest, such as `115788`. List all such dice in ascending order of this text. The margin of die A over die B is the number of the 36 possible throws in which A shows more, minus the number in which B shows more. A beats B if the margin is above 0; the pair is drawn if it is 0.
A ring is three dice of which the first beats the second, the second beats the third and the third beats the first. The same ring started at another die counts only once, and is written starting with the die that comes first in the list. Print
`dice: ` and the number of dice;
`drawn pairs: ` and the number of drawn pairs of two different dice;
`most wins: ` and the die that beats the most others, with how many (`most wins: 123456 7`; the first in the list if several are equal);
`most losses: ` and in the same way the die that is beaten by the most others;
`rings: ` and the number of rings;
`best ring: ` and the ring whose smallest margin of the three is the largest, as its three dice, the word `margin` and this smallest margin, separated by spaces (of equal ones the ring that comes first when they are ordered by the first die, then the second, then the third);
`dice that never lose: ` and the number of dice that no other die beats.

## sound_shift
Languages change their sounds by rules. A rule is written `OLD > NEW / LEFT _ RIGHT`: the letter OLD becomes NEW wherever LEFT stands directly before it and RIGHT directly after it. OLD is a single letter, or a group of letters in square brackets. NEW is nothing (the letter disappears), or one or more letters, or a group with as many letters as OLD, which means that the first letter of OLD becomes the first of NEW, the second the second, and so on. LEFT and RIGHT are each a row of any number of parts, also none, separated by spaces, each of which stands for one position: a letter, a group in square brackets (any one of its letters), `V` (one of a e i o u), `C` (any other letter), or `#` (the edge of the word: the position directly before the first letter or directly after the last one). A letter, group, `V` or `C` never fits outside the word. Every place in the word is judged by how the word was before this rule, so changes made by the same rule do not influence each other.
Make 24000 words. Each has 2 + next(2) syllables, and each syllable is letter number next(12) of `ptkbdgsmnlrh`, then letter number next(5) of `aeiou`, and then, if next(4) is 0, also letter number next(4) of `nslr`. Then apply these rules to all words, one rule after the other. The program has to read the rules from this text, not have them built in one by one:
```
h > / _
[ptk] > [bdg] / V _ V
s > z / V _ V
[aeiou] > / V _
k > ch / _ [ei]
n > m / _ [pb]
l > r / _ C V
[ei] > [ie] / _ C #
p > f / # _
u > o / _ [rl]
[aeo] > / V C _ #
[bdg] > [ptk] / _ #
```
Print a line for each rule: its number from 1 in 2 places on the right, two spaces, the rule in 24 places on the left, the number of words it changed in 8 places on the right, and the number of letters it was applied to in all words in 8 places on the right. Then `different words: A -> B`, with the number of different words before the first rule and after the last, and `letters: A -> B`, with the number of letters in all 24000 words before and after. Then the first 5 words made, as `old -> new`. The origins of a new word are the different old words that became it. Print `words with several origins: ` and the number of different new words with more than one origin, and then the 5 new words with the most origins, equal ones in alphabetical order, each with its number of origins and the first 4 of them in alphabetical order: `lol: 9 origins, lohal lohol lola lole`.

## watershed
A landscape of 220 rows and 220 columns. First each cell gets the height next(10000), row by row. Then 3 times all heights are replaced at once: the new height of a cell is the sum of the old heights of the cell itself and its up to 8 neighbours (also diagonal; at the edge there are fewer) // the number of these cells.
From here on, neighbours are only the cells up, down, left and right. Water runs off over the edge of the landscape. Find where it runs by flooding from the edge: a queue gives out the cell with the lowest water level first, and of equal ones the one that was put in first. At the start, put in all cells of the edge, in reading order, each with its height as water level. As long as the queue is not empty, take out a cell, and look at its neighbours in the order up, down, left, right: each one that was never in the queue gets as water level the larger of its own height and the level of the cell taken out, its water runs to the cell taken out, and it is put in the queue.
A cell whose water level is above its height is under water. A lake is a group of such cells connected through neighbours (their levels may differ), and its water is the sum of level minus height. The area of a cell is 1 plus the areas of all cells whose water runs directly to it. The length of a cell is 0 if no cell runs to it, otherwise 1 plus the greatest length of those that run directly to it.
Print `lowest A highest B` with the smallest and largest height after the smoothing. Print `lakes: A cells: B water: C` with the number of lakes and the sums of their cells and their water. Print the 4 lakes with the most water, as `lake at 81 86: 3039 cells, water 1291201`, where the place is the row and column (from 0) of the lake's first cell in reading order; equal ones in the reading order of these cells. Then the 4 cells of the edge with the largest area, equal ones in reading order, as `river to 114 0: area 9330, length 245`. Last, draw rows 70 to 89, columns 70 to 119: `~` for a cell under water, otherwise `#` if its area is 100 or more, `+` if it is 10 or more, and `.` for the rest.

## ballot_count
An election for 5 seats with the 12 candidates, numbered from 0, Adler Brook Cedar Dunes Ember Frost Grove Heath Islet Junco Knoll Larch. There are 30000 ballots, each a list of candidates, the favourite first. To make one ballot, call next(6) and do the following 1 + that many times: a = next(12), b = next(12), and the choice is the smaller of the two; but if the ballot is not empty, call next(2), and if that is 0, the choice is instead (the last candidate on the ballot + 4) % 12. Add the choice to the ballot, unless it is on it already.
Every ballot has a value, at first 1 vote. Values are counted in whole ten-thousandths of a vote. A candidate needs 30000 // 6 + 1 votes, the quota, to be elected. At the start all candidates are running. Then come rounds, until all 5 seats are filled:
If as many candidates are running as there are seats free, they are all elected without a count, in the order of their numbers, and that is the end.
Otherwise every ballot counts with its value for the first candidate on it who is still running (elected ones and those who are out are passed over). If there is none, its value is lost in this round.
If the candidate with the most (the lowest number if equal) has at least the quota, he is elected and no longer running. His surplus is what he has above the quota, and each ballot that counted for him in this round gets the new value `value * surplus // his total`, all three in ten-thousandths.
Otherwise the candidate with the least (the lowest number if equal) is out. The values do not change.
Print `quota ` and the quota in whole votes. Print a line for each round, from 1: `round 5: Adler elected with 5530.0000, lost 621.0000` or `round 1: Larch out with 207.0000, lost 0.0000`, with the total of that candidate and the sum of the values lost in this round, both in votes with 4 decimals. In a last round without a count, print for each candidate `round 11: Dunes elected without a count`, all with the same round number. Then print `elected: ` and the names of the elected ones in the order in which they were elected, separated by spaces.
Last, compare every two candidates directly, with the original ballots: a ballot is for A against B if A stands before B on it, or if only A stands on it. A wins against B if more ballots are for A than for B. Print a line for each candidate, the most wins first and equal ones by their number: the name in 8 places on the left, and then, each in 8 places on the right except the first, the number of wins (in 4 places on the right), the smallest difference (ballots for him minus ballots against him) of his 11 comparisons, and the number of ballots on which he is the first.

## bell_touches
Six bells are rung in rows; the first row is `123456`. A change makes the next row from the last one: bells in neighbouring places swap, and some stay in their place. A change is written as the places (from 1) that stay; all other places, from left to right, swap in pairs of neighbours. So `14` keeps places 1 and 4 and swaps 2 with 3 and 5 with 6, and turns `123456` into `132465`. An `x` means that none stays: 1 and 2, 3 and 4, 5 and 6 swap.
A lead has 12 changes: 11 fixed ones, which are given by the method, and a last one, which the conductor chooses with a call: P is `12`, B is `14` and S is `1234`. There are two methods, given as the texts
first: `x.16.x.16.x.16.x.16.x.16.x`
second: `x.16.x.36.x.36.x.36.x.16.x`
A touch is a row of calls, one for each lead, with which the ringing begins at `123456`, comes back to `123456` exactly at the end of the last lead, and has no row twice (`123456` at the start and at the end is allowed, but it may not come anywhere in between). For each method, find all touches of 1 to 10 leads by trying the calls in the order P, B, S lead by lead, and giving up as soon as a row comes twice. Go as deep as possible before trying the next call, so that the touches, of whatever length, are found in the order of their texts, compared letter by letter with P before B and B before S.
Print for each method `first method` or `second method`. Then for every number of leads for which there are touches, in ascending order, `9 leads: 114 touches, first PPBPPSBBS`, with the first touch of this length in the order of the search. Then `most music: PSPPPSPB with 8 of 96 rows`: a row is music if its last two bells are 5 and 6 in this order; count the rows of a touch without the `123456` at the start but with the one at the end, and print the touch (of any length) with the most music, the one that the search finds first if several are equal, its number of music rows and its number of rows. After both methods, print in one line, separated by spaces, the 13 rows from `123456` on of one lead of the second method with the call B.

## lens_focus
Follow rays of light through a glass lens, in a plane. A lens has two surfaces, which cross the axis (y = 0) at x = 0 and x = 8. The curvature of a surface is 1 divided by its radius, so 0 is a flat surface; it is positive if the centre of the circle lies to the right. The curvatures are c1 and c2. The refractive index of air is 1, that of the glass n.
A ray has a point and a direction (u, v) of length 1. First follow it to the height y at which it crosses the upright line through the point where the surface crosses the axis (x = 0 or x = 8). From there, with c the curvature and r the index before the surface divided by the one behind it, it goes on like this:
```
b = u - c*y*v
t = c*y*y / (b + sqrt(b*b - c*c*y*y))
x' = t*u         (measured from where the surface crosses the axis)
y' = y + t*v
p = 1 - c*x'     q = -c*y'
g = u*p + v*q
k = sqrt(1 - r*r*(1 - g*g)) - r*g
u' = r*u + k*p   v' = r*v + k*q
```
It leaves the surface at (x', y') in the direction (u', v'). All rays come from the left, parallel to the axis: u = 1, v = 0, at a height h, which is also their height at the line x = 0. After the second surface, take the height y at which the ray (or its straight continuation backwards) crosses the line x = 8, and its slope s = v / u. At the distance f behind this line, the ray has the height y + s*f.
For 121 values c1 = i * 0.00025, i from 0 to 120, find the c2 for which the ray with h = 0.01 crosses the axis at the distance 100, for n = 1.5168: start with low = -0.03 and high = 0.03, and 50 times take the middle of them; if the height of the ray at the distance 100 is above 0, the middle becomes the new high, otherwise the new low. c2 is the middle of the last low and high. Then send 600 rays through this lens with h = 12 * j / 600, j from 1 to 600. The focus is the distance f at which the sum of the squares of their heights is smallest: f = -(sum of y*s) / (sum of s*s). The blur is the square root of the mean of the squares of the 600 heights at the distance f.
Print a heading with the words `c1`, `c2`, `focus` and `blur`, exactly `    c1        c2       focus    blur`, and for i = 0, 10, 20 ... 120 a line with c1 in 8 places with 5 decimals, c2 in 10 places with 5 decimals, the focus in 10 places with 3 decimals and the blur in 9 places with 5 decimals, all on the right. The best lens is the one of all 121 with the smallest blur. Print `best ` and its c1 and c2 with 5 decimals. For this lens, print focus (3 decimals) and blur (5 decimals), worked out with the same 600 rays, for three colours of light: `red` with n = 1.5143, `green` with n = 1.5168 and `blue` with n = 1.5224, each as `red 99.656 0.02456`. Last, print the distances -y / s at which the rays with h = 12 and h = 0.01 cross the axis behind this lens for n = 1.5168, with 3 decimals, as `edge ray 98.600, middle ray 100.000`.

## knitting
A row of knitting is written like `k * 2, [p, yo, k2tog] to 3, k * 3`. The stitches are, each with the number of old stitches it uses up, the number of new ones it makes and the yarn it takes in mm: k 1 1 9, p 1 1 10, yo 0 1 14, k2tog 2 1 12, ssk 2 1 12, kfb 1 2 17, cdd 3 1 15.
The text is made of words (a small letter and then small letters or digits), whole numbers and the signs `[ ] , *`; spaces only separate. A row is a list, and nothing may come after it. A list is one item, and more items as long as a comma comes next. An item is the name of a stitch, or a list in square brackets; after either can come `*` and a number, or the word `to` and a number. Reading goes from left to right, and the first of these problems ends it: a word that is not a stitch stands where an item has to begin (`unknown stitch purl`, with the word; `to` counts as such a word too); something else or the end of the text stands there (`stitch expected`); the list in brackets is not followed by `]` (`] expected`); `*` or `to` is not followed by a number (`number expected`); something is left after the row (`unexpected p`, with the next word, number or sign).
Only when the whole row is read is it knitted, from left to right, with a number of old stitches on the needle. An item with `* N` is done N times. An item with `to N` is done again and again as long as more than N old stitches are left; this is checked before each time, so it may also be done not at all. Problems: a stitch needs more old stitches than are left (`too few stitches`); doing a `to` item once has not used up any old stitch (`endless`); after the row, old stitches are left (`3 left over`, with their number). Again the first problem ends the row.
Start with 12 stitches and knit these 19 rows. For each one print the line, ` -> `, and then the number of new stitches made or the problem. The new stitches are the old ones for the next row; a row with a problem changes nothing.
```
k * 12
[k, p] * 6
[k, p] to 0
k * 3, kfb to 3, k * 3
k, [k2tog, yo] to 1, k
k * 2, [p, [yo, k2tog] * 2, p] to 2, p * 2
k * 2, [p, [yo, k2tog] * 2] to 1, p
[ssk, k * 2, k2tog] * 3
k * 9
k * 13
k * 4, yo to 2, k * 8
k, [cdd, yo * 2] * 3, k * 2
[k, p * 2, k
k, purl, p
k * 2 p
[k, p] to, k
k * 2, , p
k * 2, [yo, cdd, yo] to 1, k
k] * 2
[[k, yo] * 2, [p, [kfb] * 2] * 2, k * 2] * 1, k
```
Then knit a shawl: start again with 7 stitches, and knit 800 rows, repeating these four:
```
k * 2, yo, k to 2, yo, k * 2
k * 2, p to 2, k * 2
k * 2, yo, k, [k, yo, cdd, yo] to 2, yo, k * 2
k * 2, p to 2, k * 2
```
Do it stitch by stitch, because the yarn comes in balls of 200000 mm. If a stitch needs more yarn than is left of the ball, the rest is thrown away and the stitch begins a new ball. Print for each new ball `ball 2 from row 188, stitch 117`: the first ball is number 1 and gets no line, rows are counted from 1, and stitches from 1 within the row, where each stitch that is done counts as one, whatever it uses or makes. Then print `stitches at the end: ` and the number of stitches after the last row; the number of times each stitch was done in the shawl, in the order of the list above and without those never done, as `k=10 p=20` separated by spaces; and `waste A left B` with the yarn thrown away and the yarn left on the last ball, in mm.

## noisy_link
Send 1500 packets, numbered from 0, over a line that loses some of them, delays them and mixes up their order. Do it for each window of 1, 4, 12 and 30, and for each window with a loss of 0, 5, 15, 30 and 50 percent, in this order (20 runs; the random numbers simply go on from one run to the next).
Everything put on the line, in either direction, goes the same way: if next(100) is below the loss, it is lost. Otherwise it arrives 4 + next(4) ticks later (next(4) is only called if it is not lost). Things that arrive on the same side in the same tick are handled in the order in which they were put on the line.
Time runs in ticks, from 0. In every tick, these steps happen:
1. The receiver handles the packets that arrive in this tick. For each: if he already has this packet, it is counted as double; otherwise he keeps it. Packets are passed on in the order of their numbers, so a packet that he has got waits until he has all packets with lower numbers; after each new packet, once all those that can be passed on are, look at how many are still waiting, for the largest such number of the run. Then, for every packet, also a double one, he puts a confirmation with its number on the line back.
2. The sender handles the confirmations that arrive in this tick: the packets with these numbers are confirmed (more than once does not matter). If now all 1500 packets are confirmed, the run ends at once, and its length is the number of this tick.
3. The sender puts at most one packet on the line. If there are packets that were sent, are not confirmed, and were last sent 20 or more ticks ago, he sends the one of these with the lowest number again. Otherwise he sends the lowest packet that was never sent, if there is one and its number is less than the lowest number that is not confirmed plus the window. Otherwise he sends nothing.
Print the heading `window  loss   ticks    sent   again  double    most   speed`, and for each run a line: the window in 6 places, the loss in 6, and in 8 places each the length of the run, how many times a packet was put on the line (again or not), how many of these were sent again, the number of doubles, the largest number of waiting packets, and 1500 divided by the length with 3 decimals; all on the right. Last, print `ticks altogether: ` and the sum of the 20 lengths.

## flat_swap
700 tenants, numbered from 0, want to swap their flats; tenant i lives in flat i. First make the flats. For each: the size is 20 + next(100), the floor next(10), the rent 5 * size + next(300), and the district next(6). Then for each tenant the wishes: the size is 20 + next(100), the floor next(10), and the district next(6). How badly a flat suits a tenant is 3 times the difference between its size and the wished one, plus 10 times the difference between the floors (both differences without a sign), plus the rent // 4, plus 60 if the district is not the wished one. The list of a tenant has all 700 flats, the one that suits best (the smallest number) first, and equal ones by the number of the flat. Place 1 is the first of the list.
They swap in rounds. In every round, each tenant who is still there points at the first flat of his list whose tenant is still there (this can be his own). Following from tenant to the tenant of the flat he points at, one always ends up in a ring; a tenant who points at his own flat is a ring of one. All rings of the round are carried out at the same time: every tenant in a ring gets the flat he points at, and leaves with it. The rounds go on until nobody is there any more.
Print `rounds: ` and the number of rounds. Print `still there before rounds 1 to 8: ` and the number of tenants still there before each of the first 8 rounds, separated by spaces. Print `rings: A tenants who stay: B` with the number of all rings and of the tenants who get their own flat. A ring is written starting with its lowest tenant, followed by the tenant whose flat he gets, and so on. Print the longest ring of all rounds, of equal ones the one with the lowest first tenant, as `longest ring (3): 5 17 9`. Print `first wish: ` and the number of tenants who got the first flat of their list, `one of the first ten: ` and the number who got one of the places 1 to 10, and `average place on the list: A -> B` with the average place of the old flats and of the new ones, with 3 decimals. Then print the 5 tenants who won the most places, equal ones by their number, as `tenant 353: place 697 -> 4, flat 553`, with the old and the new place on his list and the new flat. Last, print `ring lengths: ` and for each length that occurs, in ascending order, the length, a colon and how many rings have it (`1:19 2:17`), separated by spaces.

## pedigree
A herd starts with 24 animals of year 0, which are not related; the first is male, the second female, and so on in turns. Then in each of the years 1 to 28, 45 calves are born. The possible fathers are all males, the possible mothers all females, that were born in the 4 years before this one (for year 6, the years 2 to 5; for years 1 to 4, also year 0), each list in the order of birth. For each calf: a = next(number of possible fathers), the father is number next(a + 1) of the list; the mother is number next(number of possible mothers) of her list; and the calf is male if next(2) is 0. The animals are numbered in the order of birth from 1, and are written as `M` or `F` and the number, such as `M1` or `F360`.
The relationship R(i, j) of two animals is a decimal number, and R(i, j) = R(j, i). For the animals of year 0, R(i, i) is 1 and R(i, j) is 0. For a calf i with father f and mother m, and any older animal j (with a lower number, also of the same year), R(i, j) = (R(f, j) + R(m, j)) / 2, and R(i, i) = 1 + R(f, m) / 2. Work this out for all pairs. The inbreeding of an animal is R(i, i) - 1; it is printed in percent (times 100) with 3 decimals.
Print `animals: ` and the number of animals. Print for the years 1 to 4, 5 to 8 and so on up to 25 to 28 a line about the calves born in them: `years  1- 4`, with both years in 2 places on the right, the number of males in 6 places on the right, that of females in 6, the average inbreeding in 9 places on the right with `%` after it, and the highest inbreeding in the same way.
Print the 4 animals with the highest inbreeding, equal ones by their number, as `F360 from M161 and F205: 29.297%`, with the father first. Print the 4 animals with the most calves, equal ones by their number, as `M1 born 0: 22 calves, 1066 descendants`, with the year of birth; the descendants are the calves, their calves and so on, each animal counted once.
Each animal has half of its blood from each parent. Print the 5 animals of year 0 that gave the most to the calves of year 28, equal ones by their number, as `M1 gave 12.685% of the last year`: the average, over the 45 calves of year 28, of the part of a calf's blood that comes from this animal, in percent with 3 decimals. Last, print `fathers: `, and the first calf of year 28, its father, the father's father and so on up to an animal of year 0, separated by spaces.
