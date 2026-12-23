# The first token study, with draft Kurz

A study from before Kurz had a compiler. The Kurz programs here use the draft syntax and cannot be run. Its results said
nothing about the language as it works today, so they are not shown any more; see [the benchmarks](../README.md) instead.
The tasks and the programs in other languages are still used by `benchmark/check.py`.

- `SYNTAX.md`: the draft syntax (v1)
- `tasks/`: one folder per task, with solutions, input files and expected output
- `v0/`: the first version of the syntax and the Kurz solutions to tasks 1-20
- `python benchmark/draft/run.py`: runs the solutions and checks them (its header lists what it needs)
- `python benchmark/draft/count.py`: counts tokens, after `pip install tiktoken "tokenizers<1"`
