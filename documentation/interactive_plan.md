# Plan for the interactive report

*Choices proposed by the assistant. Change any I disagree with.*

Decision-maker: a national criminal justice policy analyst. Data for every view are written into the page by `scripts/11_export_page_data.R`.

| Report figure | Sub-question | In the page | What the reader can do, and why | Data used |
|---|---|---|---|---|
| 1. Rate by region | 3 | Interactive | Hide regions and read a year, to compare chosen regions | Median rate by region and year |
| 2. Starting rate and change | 4 | Interactive | Point at a dot, to find out which state it is | One row per state |
| 3. Yearly changes | 6 | Static | None; the point is the overall shape | State-year changes |
| 4. Correlation by year | 11 | Interactive | Hide factors and read a year, to follow one line | Correlation by factor and year |
| 5. Income within region | 8 | Static | None; the comparison is visible at once | Box summaries and outliers |
| 6. Correlation matrix | all | Static | Swipe on a narrow screen | 13 by 13 matrix |
| 7. Predicted and actual | model 1 | Static | None | One row per state-year |
| 8. Prediction errors | model 1 | Static | None | One row per state-year |
| 9. Predicted probabilities | model 2 | Static | None | One row per state-year |

## Explorer
Question it answers: how has a chosen state compared with its region and the nation?

| Control | Starting value |
|---|---|
| State | California |
| From year and To year | 1995 to 2025 |

The line chart and a summary table update: average rates, the state's percent change, and years above the U.S. state median. If "From" is after "To", the page shows a message.
