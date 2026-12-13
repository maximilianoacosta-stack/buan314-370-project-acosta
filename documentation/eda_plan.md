# Exploration plan

Research question: How are differences in state robbery rates related to population size, unemployment, poverty, and household income, and how have these relationships changed as robbery rates declined between 1995 and 2025?

"What I expect" is written before the numbers are run. Some overall results were already seen in the correlation screen.

| # | Sub-question | Variables | Comparison that answers it | Chart form | Part of my statement it serves | What I expect | What I found |
|---|---|---|---|---|---|---|---|
| 1 | What is typical and what is unusual for robbery rates and the four factors? | robbery_rate, population, unemployment_rate, poverty_rate, income_pct_us | Median, spread and extreme states | Histograms | how robbery rates differed | | |
| 2 | Which states moved most in the robbery ranking between the first and last five years? | state, year, robbery_rate | Rank in 1995-1999 against 2021-2025 | Slope chart | compare states over time | | |
| 3 | Did every region share the decline, and when did each fall fastest? | region, year, robbery_rate | Median rate by region and year | Line panels | geographic patterns | | |
| 4 | Did states that started high fall more, in robberies and in percent? | robbery_rate, state, region | Starting rate against change | Scatter, colored by region | changes over time | | |
| 5 | Do bigger states have higher rates inside every region, or only overall? | population, robbery_rate, region | Relationship within each region | Scatter panels | by population | | |
| 6 | When a state's unemployment rises, does its own robbery rate rise too? | unemployment_rate, robbery_rate, state, year | Year-to-year changes within states, marking 2009 and 2020 | Scatter of changes | by unemployment | | |
| 7 | Did the link between poverty and robbery strengthen or weaken as robbery fell? | poverty_rate, robbery_rate, year | Relationship in 1995-2004, 2005-2014, 2015-2025 | Scatter panels | by poverty | | |
| 8 | Do lower-income states have more robbery than higher-income states in the same region? | income_pct_us, robbery_rate, region | Rate by income group within region | Box plots | by household income | | |
| 9 | Do states stay above or below the national median, or switch? | state, year, above_median | Number of switches per state | State-by-year tile map | identify patterns | | |
| 10 | Has above-median robbery shifted from some regions to others? | region, above_median, year | Share of states above the median by region and period | Stacked bars | geographic patterns | | |
| 11 | Which factor's link with robbery changed most from year to year? | year and the four factors, robbery_rate | Correlation calculated for each year | Lines, one per factor | how relationships changed | | |
| 12 | Do 2021 and the flagged rows change the main relationships? | fbi_note, year_2021, four factors, robbery_rate | Correlations with and without those rows | Dot plot | checks the findings | | |

The correlation matrix and heat map required by the course are made in addition to these.
