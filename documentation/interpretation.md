# Model interpretation

*Draft written by the assistant at my request. I will check it and rewrite it in my own words.*

1. **This year's robbery rate is the strongest predictor.** Holding the other factors fixed, 1 more robbery per 100,000 this year goes with about 0.94 more next year. Robbery levels carry over from one year to the next.
2. **Population and unemployment add almost nothing to the rate model.** Their slopes are close to zero once this year's rate is included.
3. **In the yes/no model they matter somewhat.** Holding the other factors fixed, 1 million more people goes with a 1.6 point higher chance of being above the median, and 1 more point of unemployment with a 1.7 point higher chance. A likely reason is that a straight line fits a yes/no outcome less well than it fits the rate, leaving more for other factors to pick up.
4. **My guess about the South was only partly right.** It was highest in the yes/no model (5.3 points above the Midwest) but not in the rate model, where the West was slightly higher. The regional gaps in the rate model are small and uncertain.
5. **California's predicted value is 1.02.** A probability can't exceed 1, so I read this as "very likely above the median." This is a known limitation of the linear probability model.

These are associations, not causes. Both models were judged on the same rows used to fit them, so they may do worse on new data.
