# Wrangling log

Kept without changing values: large one-year jumps (plan 7A), all years around the 2005 Census change (10A) and the 11-month 2025 unemployment averages (11A).

Rows before and after refer to the FBI table, then the joined table.

| Step | What changed | Why | Rows before | Rows after | Script |
|---|---|---|---|---|---|
| 1 | Removed footnote numbers from FBI state names | Florida and North Dakota 2025 rows are real data (plan 1A) | 2440 | 2440 | 03_clean.R |
| 2 | Kept the 50 states; removed national and D.C. rows | Matches the problem statements (plan 2A) | 2440 | 2350 | 03_clean.R |
| 3 | Kept 1995-2025 | All sources cover these years (plan 3A) | 2350 | 1550 | 03_clean.R |
| 4 | Kept only the needed FBI columns, renamed them, and flagged rows with a caveat note | Robbery is the only crime studied; flag keeps the publisher's warnings (plan 4A, 6A, 12A) | 1550 | 1550 | 03_clean.R |
| 5 | Joined BLS unemployment rate by state and year; text converted to numbers | Adds a factor from the research question (plan 4A, 5A, 12A) | 1550 | 1550 | 03_clean.R |
| 6 | Joined Census poverty rate by state and year; text converted to numbers | Adds a factor from the research question (plan 4A, 5A, 12A) | 1550 | 1550 | 03_clean.R |
| 7 | Joined Census median household income by state and year; text converted to numbers | Adds a factor from the research question (plan 4A, 5A, 12A) | 1550 | 1550 | 03_clean.R |
| 8 | Added income as a percent of the U.S. median of the same year | Makes years comparable despite inflation (plan 9B) | 1550 | 1550 | 03_clean.R |
| 9 | Created region, robbery_rate, year_2021, above_median and next-year targets | Needed for the two models and the 2021 flag (plan 8B, 13A) | 1550 | 1550 | 03_clean.R |

Interactive report (`11_export_page_data.R`): the processed data are not changed. For the page only, the script summarizes them (regional medians, state averages, box summaries, correlations) and rounds numbers to 4 decimals.
