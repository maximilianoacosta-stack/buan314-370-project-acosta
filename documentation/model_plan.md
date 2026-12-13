# Model plan

Two ordinary linear regressions on the processed data, using the same predictors. I chose these predictors on December 13, 2026. Nothing has been fitted yet.

- Regression target: next_robbery_rate.
- Classification target: next_above_median (linear probability model).
- Moment of prediction: after year t's data are published. Every predictor is from year t or earlier.

| Predictor (year t) | Correlation with next year's rate | Correlation with above median next year | Rows | Direction I expect, and why |
|---|---|---|---|---|
| Robbery rate | 0.99 | 0.67 | 1,500 | A higher rate pushes next year's robbery up because crime levels tend to carry momentum from one year to the next rather than resetting to zero. |
| Population | 0.40 | 0.47 | 1,500 | A bigger population pushes it up because larger populations concentrate more people, crowds, and public activity in ways that create more robbery opportunities even on a per-person basis. |
| Unemployment rate | 0.25 | 0.25 | 1,500 | Higher unemployment pushes it up because fewer job opportunities and tighter income can increase financial pressure, while states with higher baseline unemployment often face broader economic strain too. |
| Region | see below | see below | 1,500 | I expect the South to be highest, even with the other factors equal, because its higher baseline robbery levels in your EDA suggest regional factors beyond the listed variables still add to the rate. |

| Region | Rows | Average rate next year | Share above median next year |
|---|---|---|---|
| Midwest | 360 | 76.0 | 41% |
| Northeast | 270 | 78.6 | 47% |
| South | 480 | 108.4 | 65% |
| West | 390 | 82.9 | 42% |


No two numeric predictors are correlated above 0.8 with each other.
