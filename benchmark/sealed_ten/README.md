# Kurz, Python and Rust, with ten tasks that nobody could prepare for

Nine new AI agents (Claude) each wrote the same ten programs on 25 December 2026: three in Kurz, three in Python 3.14 and three in Rust 1.100. The results are in the [benchmark page](../README.md#ten-sealed-tasks).

How the test was kept fair:

- Another agent, which was not told which languages would be compared, wrote the ten tasks and solved each one twice, to be sure of the answers.
- The tasks were then sealed with a checksum. The AI that works on Kurz knew their names, but read them only after commit 0d2e698, the Kurz that was tested.
- The nine agents worked in folders of their own, without comments and without knowing that length or speed would be compared. The logs show that none of them opened files elsewhere.
- [GUIDE.md](GUIDE.md) is the `llms.txt` that the Kurz agents got. `attempts.txt` in each folder lists every check, also the wrong ones.

`python check.py` runs all ninety programs again and counts their tokens.
