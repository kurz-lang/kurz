# AIPL token benchmark

How many tokens does draft AIPL save compared with other languages, while staying readable?
Current target: 40% fewer than Python.

- `SYNTAX.md`: the draft syntax (v1)
- `tasks/`: one folder per task, with solutions, input files and expected output
- `v0/`: the first version of the syntax and the AIPL solutions to tasks 1-20
- `python benchmark/run.py`: runs the solutions and checks them (its header lists what it needs)
- `python benchmark/count.py`: counts tokens, after `pip install tiktoken "tokenizers<1"`

**This folder is mostly about the early draft.** For the language as it works today, see `today/`: run
`python benchmark/today/check.py`. It uses 14% fewer tokens than Python on average, 32% fewer than Nim, 36% fewer
than TypeScript, 51% fewer than Go and 58% fewer than C.

## Main finding

| Average saving against Python (OpenAI o200k_base) | |
|---|---|
| Tasks 1-20, v0 | 28% |
| Tasks 1-20, v1, which was tuned on these tasks | 40% |
| **Tasks 21-30, new, written after v1 was frozen** | **23%** |

The new tasks are the fairer measure. Savings come from built-in features (web, files, grouping);
plain logic such as tasks 26, 27, 29 and 30 saves only 1-5%.

## Status

- Token counts come from real tokenizers: two from OpenAI, plus Qwen2.5-Coder and DeepSeek-V3.
  Claude's tokenizer is not included.
- All 101 Python, TypeScript, Go, Nim and C programs pass their checks, including the web servers.
- The AIPL programs here cannot be run yet: they use features the compiler does not support so far.
- Tasks 21-30 have only AIPL and Python versions. Nim has 17 of tasks 1-20, and C has 14.

## Limits of this comparison

- The same author wrote the syntax, the tasks and every solution.
- The new AIPL solutions needed a few things `SYNTAX.md` does not describe: `redirect`, a length for
  `random_token`, `extension` and `size` on files, and negative list positions.
- The standard messages in `SYNTAX.md` match the wording required by task 4.
- The tasks are small. Larger programs may give different results.
- It measures source size only, not the language guide, context, mistakes or retries.

## Results

### OpenAI o200k_base

| Task | AIPL | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|---|
| 01_web_crud | 96 | 313 | 351 | 727 | - | - |
| 02_web_auth | 138 | 321 | 428 | 690 | - | - |
| 03_web_fetch | 35 | 117 | 84 | 166 | 123 | - |
| 04_json_validate | 57 | 128 | 158 | 230 | 146 | - |
| 05_db_report | 113 | 167 | 190 | 293 | - | 308 |
| 06_csv_group | 33 | 85 | 135 | 245 | 125 | 340 |
| 07_inventory | 147 | 199 | 223 | 258 | 228 | 464 |
| 08_word_count | 23 | 66 | 128 | 172 | 98 | 396 |
| 09_log_stats | 69 | 124 | 181 | 247 | 129 | 371 |
| 10_duplicate_files | 42 | 83 | 165 | 222 | 86 | - |
| 11_todo_cli | 86 | 149 | 205 | 334 | 190 | - |
| 12_binary_search | 111 | 119 | 136 | 150 | 124 | 172 |
| 13_shortest_path | 121 | 153 | 210 | 376 | 203 | 336 |
| 14_lru_cache | 109 | 167 | 196 | 309 | 194 | 385 |
| 15_matrix_multiply | 63 | 81 | 108 | 161 | 129 | 234 |
| 16_prime_sieve | 64 | 91 | 107 | 123 | 80 | 149 |
| 17_calculator | 187 | 219 | 248 | 392 | 265 | 352 |
| 18_game_of_life | 82 | 175 | 216 | 285 | 220 | 265 |
| 19_bouncing_balls | 151 | 204 | 252 | 219 | 233 | 277 |
| 20_thermostat | 92 | 118 | 145 | 189 | 140 | 195 |
| 21_url_shortener | 73 | 145 | - | - | - | - |
| 22_csv_join | 49 | 98 | - | - | - | - |
| 23_invoice | 93 | 121 | - | - | - | - |
| 24_markdown_contents | 55 | 72 | - | - | - | - |
| 25_disk_usage | 26 | 60 | - | - | - | - |
| 26_merge_intervals | 102 | 107 | - | - | - | - |
| 27_edit_distance | 105 | 106 | - | - | - | - |
| 28_build_order | 123 | 148 | - | - | - | - |
| 29_tic_tac_toe | 157 | 164 | - | - | - | - |
| 30_button_debounce | 74 | 75 | - | - | - | - |

Tokens saved by AIPL, on the tasks both languages have:

| Group | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|
| Web | 64% | 69% | 83% | 72% | - |
| Data | 40% | 50% | 66% | 53% | 74% |
| Scripts | 48% | 68% | 77% | 56% | 88% |
| Algorithms | 21% | 35% | 57% | 34% | 60% |
| Games, devices | 35% | 47% | 53% | 45% | 56% |
| **Tasks 1-20 (used to design v1): total** | 41% | 53% | 69% | 46% | 68% |
| **Tasks 21-30 (new): total** | 22% | - | - | - | - |
| **Tasks 1-20 (used to design v1): average per task** | 40% | 52% | 65% | 47% | 65% |
| **Tasks 21-30 (new): average per task** | 23% | - | - | - | - |

### OpenAI cl100k_base

| Task | AIPL | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|---|
| 01_web_crud | 96 | 312 | 351 | 708 | - | - |
| 02_web_auth | 137 | 314 | 426 | 674 | - | - |
| 03_web_fetch | 35 | 114 | 83 | 163 | 121 | - |
| 04_json_validate | 57 | 127 | 155 | 228 | 144 | - |
| 05_db_report | 113 | 165 | 189 | 293 | - | 308 |
| 06_csv_group | 33 | 84 | 129 | 243 | 122 | 338 |
| 07_inventory | 148 | 195 | 223 | 259 | 225 | 464 |
| 08_word_count | 23 | 66 | 124 | 168 | 98 | 396 |
| 09_log_stats | 69 | 122 | 176 | 242 | 128 | 367 |
| 10_duplicate_files | 42 | 82 | 160 | 213 | 85 | - |
| 11_todo_cli | 86 | 148 | 200 | 331 | 188 | - |
| 12_binary_search | 111 | 119 | 136 | 150 | 124 | 172 |
| 13_shortest_path | 120 | 150 | 210 | 373 | 203 | 341 |
| 14_lru_cache | 109 | 165 | 196 | 308 | 194 | 388 |
| 15_matrix_multiply | 63 | 81 | 108 | 161 | 129 | 234 |
| 16_prime_sieve | 64 | 91 | 107 | 123 | 80 | 145 |
| 17_calculator | 187 | 219 | 247 | 392 | 262 | 346 |
| 18_game_of_life | 80 | 173 | 215 | 278 | 216 | 263 |
| 19_bouncing_balls | 151 | 205 | 249 | 219 | 233 | 277 |
| 20_thermostat | 92 | 118 | 143 | 189 | 140 | 195 |
| 21_url_shortener | 70 | 140 | - | - | - | - |
| 22_csv_join | 49 | 98 | - | - | - | - |
| 23_invoice | 94 | 122 | - | - | - | - |
| 24_markdown_contents | 54 | 72 | - | - | - | - |
| 25_disk_usage | 26 | 60 | - | - | - | - |
| 26_merge_intervals | 102 | 107 | - | - | - | - |
| 27_edit_distance | 105 | 106 | - | - | - | - |
| 28_build_order | 122 | 145 | - | - | - | - |
| 29_tic_tac_toe | 159 | 167 | - | - | - | - |
| 30_button_debounce | 74 | 75 | - | - | - | - |

Tokens saved by AIPL, on the tasks both languages have:

| Group | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|
| Web | 64% | 69% | 83% | 71% | - |
| Data | 39% | 50% | 66% | 52% | 74% |
| Scripts | 47% | 67% | 77% | 56% | 88% |
| Algorithms | 21% | 35% | 57% | 34% | 60% |
| Games, devices | 35% | 47% | 53% | 45% | 56% |
| **Tasks 1-20 (used to design v1): total** | 40% | 53% | 68% | 45% | 68% |
| **Tasks 21-30 (new): total** | 22% | - | - | - | - |
| **Tasks 1-20 (used to design v1): average per task** | 40% | 52% | 65% | 47% | 65% |
| **Tasks 21-30 (new): average per task** | 23% | - | - | - | - |

### Qwen/Qwen2.5-Coder-7B

| Task | AIPL | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|---|
| 01_web_crud | 100 | 324 | 361 | 735 | - | - |
| 02_web_auth | 139 | 329 | 445 | 702 | - | - |
| 03_web_fetch | 35 | 114 | 83 | 163 | 121 | - |
| 04_json_validate | 57 | 127 | 155 | 228 | 144 | - |
| 05_db_report | 121 | 173 | 197 | 302 | - | 316 |
| 06_csv_group | 33 | 84 | 129 | 246 | 122 | 347 |
| 07_inventory | 148 | 195 | 223 | 259 | 225 | 468 |
| 08_word_count | 23 | 66 | 124 | 168 | 98 | 400 |
| 09_log_stats | 70 | 123 | 177 | 243 | 129 | 379 |
| 10_duplicate_files | 44 | 84 | 162 | 221 | 85 | - |
| 11_todo_cli | 86 | 148 | 200 | 333 | 188 | - |
| 12_binary_search | 112 | 120 | 137 | 151 | 125 | 173 |
| 13_shortest_path | 120 | 150 | 210 | 373 | 203 | 341 |
| 14_lru_cache | 109 | 165 | 196 | 308 | 194 | 388 |
| 15_matrix_multiply | 66 | 84 | 111 | 164 | 132 | 237 |
| 16_prime_sieve | 65 | 92 | 108 | 124 | 81 | 146 |
| 17_calculator | 188 | 220 | 248 | 398 | 263 | 347 |
| 18_game_of_life | 80 | 173 | 215 | 278 | 216 | 263 |
| 19_bouncing_balls | 164 | 218 | 262 | 234 | 246 | 290 |
| 20_thermostat | 104 | 130 | 155 | 203 | 152 | 207 |
| 21_url_shortener | 72 | 146 | - | - | - | - |
| 22_csv_join | 49 | 98 | - | - | - | - |
| 23_invoice | 94 | 122 | - | - | - | - |
| 24_markdown_contents | 54 | 72 | - | - | - | - |
| 25_disk_usage | 26 | 60 | - | - | - | - |
| 26_merge_intervals | 107 | 112 | - | - | - | - |
| 27_edit_distance | 105 | 106 | - | - | - | - |
| 28_build_order | 122 | 145 | - | - | - | - |
| 29_tic_tac_toe | 159 | 167 | - | - | - | - |
| 30_button_debounce | 84 | 85 | - | - | - | - |

Tokens saved by AIPL, on the tasks both languages have:

| Group | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|
| Web | 64% | 69% | 83% | 71% | - |
| Data | 38% | 49% | 65% | 52% | 73% |
| Scripts | 47% | 66% | 77% | 55% | 88% |
| Algorithms | 21% | 35% | 57% | 34% | 60% |
| Games, devices | 33% | 45% | 51% | 43% | 54% |
| **Tasks 1-20 (used to design v1): total** | 40% | 52% | 68% | 45% | 67% |
| **Tasks 21-30 (new): total** | 22% | - | - | - | - |
| **Tasks 1-20 (used to design v1): average per task** | 39% | 51% | 64% | 46% | 65% |
| **Tasks 21-30 (new): average per task** | 23% | - | - | - | - |

### deepseek-ai/DeepSeek-V3

| Task | AIPL | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|---|
| 01_web_crud | 98 | 324 | 371 | 775 | - | - |
| 02_web_auth | 143 | 342 | 435 | 749 | - | - |
| 03_web_fetch | 36 | 122 | 85 | 181 | 124 | - |
| 04_json_validate | 58 | 130 | 157 | 242 | 148 | - |
| 05_db_report | 118 | 176 | 199 | 310 | - | 337 |
| 06_csv_group | 33 | 89 | 140 | 262 | 127 | 350 |
| 07_inventory | 156 | 208 | 232 | 268 | 241 | 479 |
| 08_word_count | 24 | 67 | 132 | 191 | 101 | 412 |
| 09_log_stats | 72 | 130 | 186 | 268 | 135 | 380 |
| 10_duplicate_files | 42 | 91 | 174 | 240 | 87 | - |
| 11_todo_cli | 90 | 156 | 206 | 365 | 195 | - |
| 12_binary_search | 111 | 119 | 136 | 151 | 125 | 172 |
| 13_shortest_path | 121 | 152 | 212 | 392 | 205 | 350 |
| 14_lru_cache | 109 | 170 | 199 | 333 | 198 | 394 |
| 15_matrix_multiply | 64 | 81 | 110 | 163 | 133 | 236 |
| 16_prime_sieve | 66 | 92 | 111 | 133 | 81 | 152 |
| 17_calculator | 190 | 222 | 260 | 432 | 266 | 357 |
| 18_game_of_life | 84 | 176 | 224 | 289 | 222 | 273 |
| 19_bouncing_balls | 151 | 220 | 267 | 226 | 239 | 287 |
| 20_thermostat | 93 | 119 | 144 | 196 | 141 | 209 |
| 21_url_shortener | 74 | 150 | - | - | - | - |
| 22_csv_join | 50 | 107 | - | - | - | - |
| 23_invoice | 104 | 129 | - | - | - | - |
| 24_markdown_contents | 56 | 74 | - | - | - | - |
| 25_disk_usage | 26 | 65 | - | - | - | - |
| 26_merge_intervals | 103 | 109 | - | - | - | - |
| 27_edit_distance | 106 | 109 | - | - | - | - |
| 28_build_order | 125 | 148 | - | - | - | - |
| 29_tic_tac_toe | 158 | 166 | - | - | - | - |
| 30_button_debounce | 77 | 78 | - | - | - | - |

Tokens saved by AIPL, on the tasks both languages have:

| Group | Python | TypeScript | Go | Nim | C |
|---|---|---|---|---|---|
| Web | 65% | 69% | 84% | 71% | - |
| Data | 39% | 50% | 66% | 52% | 74% |
| Scripts | 49% | 67% | 79% | 56% | 88% |
| Algorithms | 21% | 36% | 59% | 34% | 60% |
| Games, devices | 36% | 48% | 54% | 46% | 57% |
| **Tasks 1-20 (used to design v1): total** | 42% | 53% | 70% | 46% | 68% |
| **Tasks 21-30 (new): total** | 23% | - | - | - | - |
| **Tasks 1-20 (used to design v1): average per task** | 41% | 52% | 66% | 47% | 66% |
| **Tasks 21-30 (new): average per task** | 24% | - | - | - | - |
