# Model plan

Two ordinary linear regressions on the processed data, using the same predictors. I chose these predictors on December 13, 2026. Nothing has been fitted yet.

- Regression target: next_robbery_rate.
- Classification target: next_above_median (linear probability model).
- Moment of prediction: after year t's data are published. Every predictor is from year t or earlier.

| Predictor (year t) | Correlation with next year's rate | Correlation with above median next year | Rows | Direction I expect, and why |
|---|---|---|---|---|
| Robbery rate | 0.99 | 0.67 | 1,500 | |
| Population | 0.40 | 0.47 | 1,500 | |
| Unemployment rate | 0.25 | 0.25 | 1,500 | |
| Region | see below | see below | 1,500 | |

| Region | Rows | Average rate next year | Share above median next year |
|---|---|---|---|
| Midwest | 360 | 76.0 | 41% |
| Northeast | 270 | 78.6 | 47% |
| South | 480 | 108.4 | 65% |
| West | 390 | 82.9 | 42% |


No two numeric predictors are correlated above 0.8 with each other.
