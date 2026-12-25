# Kurz and Python, written by fresh AI agents

Four new AI agents (Claude) each wrote the same ten programs on 25 December 2026: two in Kurz and two in Python 3.14. The results are in the [benchmark page](../README.md#kurz-and-python-with-the-guide).

- Each agent got [TASKS.md](TASKS.md), the expected output and a program that checks the output. The Kurz agents also got [GUIDE.md](GUIDE.md), which is the `llms.txt` of that day.
- They were asked for normal, clean code without comments. They were not told that the length would be compared.
- They were asked to stay in their own folder. The logs of their commands show that they did.
- `attempts.txt` in each folder lists every check, also the wrong ones.

`python check.py` runs all forty programs again and counts their tokens.
