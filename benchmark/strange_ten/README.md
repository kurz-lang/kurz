# Kurz, Python and Rust, with ten strange tasks that nobody could prepare for

Nine new AI agents (Claude) each wrote the same ten programs on 25 December 2026: three in Kurz, three in Python 3.14 and three in Rust 1.100. The results are in the [benchmark page](../README.md#ten-strange-tasks).

How the test was kept fair:

- Another agent, which was not told which languages would be compared, made up ten tasks on unusual subjects and solved each one twice, to be sure of the answers.
- The tasks were sealed with a checksum. The AI that works on Kurz did not know even their names, and read them only after commit 1a4b39e, the Kurz that was tested.
- The nine agents worked in folders of their own, without comments and without knowing that length or speed would be compared. The logs show that none of them opened solutions elsewhere.
- The Rust compiler was missing when the Rust agents first ran the check. It was put back (the same version), and the unchanged check then ran on what they had left. No Rust program was changed after that.
- [GUIDE.md](GUIDE.md) is the `llms.txt` that the Kurz agents got. `attempts.txt` in each folder lists every check, also the wrong ones.

`python check.py` runs all ninety programs again and counts their tokens.
