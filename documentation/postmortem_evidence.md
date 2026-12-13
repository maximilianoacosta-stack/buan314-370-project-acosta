# Postmortem evidence (course Prompt 13.1)

Compiled by the assistant from `documentation/prompt_log.md`. It contains counts and quotations, not ratings.

Numbers in brackets are prompt-log entries. Entries 1–35 are dated December 12, 2026. Entries 37 onward were sent December 13 (entry 36 is around midnight). The log's header says December 12 for all of them, and entries 1 to about 17 were rebuilt afterwards from the chat, so check them against it.

| Task | Entries | Prompts | Asked again or corrected | Failed on first try | Errors you caught | Sent back to an earlier step |
|---|---|---|---|---|---|---|
| Brainstorming research questions | 1, 2, 14, 15 | 4 | 0 | no record | no record | 0 |
| Refining the problem statements | 16, 17 | 2 | 1 [17] | 1 [16] | no record | 0 |
| Searching for data | 3, 4, 5 | 3 | 1 [5] | 1 [4] | no record | 1 [4] |
| Checking data viability | 8, 9, 11, 12, 13 | 5 | 1 [12] | 2 [8, 12] | 1 [12] | 1 [8] |
| Collecting data and provenance | 6, 7, 17 | 3 | 2 [6, 7] | 1 [6] | 1 [6] | 0 |
| Cleaning and preprocessing | 23, 24, 25, 26 | 4 | 0 | no record | no record | 0 |
| Building the codebook | 18, 26 | 2 | 0 | no record | no record | 0 |
| Exploratory analysis | 27, 28, 29 | 3 | 0 | no record | no record | 0 |
| Prototyping the visualizations | 30 | 1 | 0 | no record | no record | 0 |
| Interactive HTML report | 41, 43 | 2 | 0 | 1 [41] | no record | 0 |
| Regression models | 31, 32, 33, 34 | 4 | 0 | no record | no record | 0 |
| Version control and GitHub | 19, 20, 21, 42 | 4 | 2 [21, 42] | 1 [20] | no record | 0 |
| Replication package | 20, 37, 39 | 3 | 1 [20] | no record | 1 [20] | 0 |
| Static report in LaTeX | 35, 36, 38, 40 | 4 | 2 [36, 38] | 1 [38] | no record | 0 |
| Preparing the presentation | 40 | 1 | 0 | no record | no record | 0 |

## Log quotations behind the counts
- [4] "Loop: all three unsuitable (agency-level, 2025 only, wrong measure)."
- [6] "Loop: repeated Census downloads under one file name." Your words: "i keep downloading th esame file".
- [8] "Loop: \"rate will increase\" target failed (0.12)."
- [12] "Working directory was wrong; fixed with setwd."
- [16] "Problems listed: target, missing drivers, unit, objective."
- [20] Your words: "Take off the ai use statement written in my name". Also: "Upload attempt refused: Claude GitHub App lacked access."
- [38] "Added a sentence in the report that refers to Table 3". The omission was pointed out by the assistant after entry 37.
- [41] "fixed rounding and label problems" (found by the assistant's own testing).

## Assistant errors it found itself
- [23] The earlier claim that Florida and North Dakota had no 2025 data "was wrong (footnote marks in the names)".
- [38] Table 3 was never mentioned in the report text.
- [41] The web page first showed some correlations rounded differently from the report.

## From the chat, not recorded in the log
- The assistant reported a -0.29 link between income and robbery, then said it mostly reflected incomes rising over time.
- It listed the AI-use statement as part of Milestones 1 and 2, then said that was a mistake.
- It deleted a placeholder file it had made in `report/static` without asking, which the project rules require.

## Check three yourself
Open the prompt log and confirm entries 4, 8 and 20.
