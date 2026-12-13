# Cleaning plan (carried out December 13, 2026)

Based on documentation/data_audit.md. I told the assistant to choose what made sense under the course instructions; these are its recommendations, which I need to review. Row counts are for the study set (50 states, 1995-2025).

| # | Problem and evidence | Options | Recommended and why | Rows or values affected | My decision |
|---|---|---|---|---|---|
| 1 | Footnote numbers in names ("Florida3", "North Dakota3") | A: remove the number. B: leave out those rows. | A: they are real 2025 data for those states. | 2 rows kept (A) or lost (B) | A |
| 2 | National, D.C. and sub-state rows | A: keep only the 50 states. B: also keep D.C. | A: matches my problem statements. | A: removes 90 FBI rows. B: keeps D.C.'s 31 study years. | A |
| 3 | FBI years before 1995 | A: start at 1995. B: start later, at 2005. | A: all sources cover 1995-2025; B loses 10 years. | A: removes 800 state rows. B: removes a further 500. | A |
| 4 | Columns not needed (other crimes, intervals, other labor measures) | A: leave them out of the cleaned file. B: keep them all. | A: robbery is the only crime studied. Raw files keep everything. | No rows | A |
| 5 | Numbers stored as text, commas, "2025(1)" | A: convert to numbers and drop the footnote mark. B: leave as text. | A: text cannot be modeled. | BLS 2025: 50 values; income: all values | A |
| 6 | FBI caveat notes | A: keep and add a yes/no flag. B: keep the row, mark robbery missing. C: drop. | A: they are the publisher's estimates, and the flag shows which. | 60 rows | A |
| 7 | Robbery rate jumps of more than 40% in a year | A: keep. B: keep the row, mark robbery missing. C: drop. | A: no evidence they are errors; small states swing more. | 16 rows | A |
| 8 | 2021, around the FBI's change of reporting system | A: keep and note it. B: add a 2021 flag. C: drop the year. | B: keeps the data and makes the issue visible. | 50 rows | B |
| 9 | Income is not adjusted for inflation | A: adjust to 2025 dollars with the BLS CPI-U (needs one more file). B: express as percent of the U.S. median that year. C: leave as is. | A: standard and easy to explain. | 1,550 values | B (changed from A) |
| 10 | Census survey basis changed in 2005 | A: keep all years and state the limit. B: use 2005 onward only. | A: the study is about change since 1995. | B removes 500 rows | A |
| 11 | BLS 2025 covers 11 months | A: keep and state it. B: drop 2025. | A: one missing month in an annual average. | 50 rows | A |
| 12 | Unclear column names | A: rename to state, year, population, robberies, unemployment_rate, poverty_rate, median_income. B: keep originals. | A: readable and consistent across files. | No rows | A |
| 13 | New variables needed | A: create robbery_rate, region, above_median, next_rate, next_above_median. B: only robbery_rate. | A: the two models need them. Region uses Census names (Midwest). | 50 rows have no next-year value (2025); they are kept | A |

With 1A, 2A and 3A the cleaned file has 1,550 rows.

On item 9 the assistant switched from A to B: it needs no extra download, and it removes both inflation and the national income trend. A remains a valid alternative.
