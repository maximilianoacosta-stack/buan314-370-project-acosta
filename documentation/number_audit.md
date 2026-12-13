# Number audit

Written by `scripts/12_number_audit.R`. It changes nothing.
Checked: numbers in the report text (sections 00 to 06) and the web page text. Tables and figures are built by scripts from the same files.

**Numbers checked:** 94
**Do not match their source:** 0
**Report numbers with no source listed:** none
**Page numbers with no source listed:** none

Rounding: each source value is rounded to the digits shown. Signs are stated in the text, so sizes are compared.
Not audited as findings (years, units, definitions, model and course numbers): 0; 1; 2; 0.5; 100,000; 1995; 1996; 1999; 99; 2004; 2005; 2014; 2015; 2021; 25; 2025; 2026; 12; 314; 381; 11

| Number shown | Source value | Source | Match | Appears in |
|---|---|---|---|---|
| 1,550 | 1550 | state_year.csv, row count | yes | report and page |
| 50 | 50 | state_year.csv, distinct states | yes | report and page |
| 81 | 81.103 | state_year.csv, median robbery_rate | yes | report and page |
| 91 | 90.719 | state_year.csv, mean robbery_rate | yes | report and page |
| 423 | 423.13 | state_year.csv, highest robbery_rate (Maryland 1995) | yes | report and page |
| 37 | 37 | q02_rank_moves, Colorado rank_early | yes | report and page |
| 10 | 10 | q02_rank_moves, Colorado rank_late | yes | report and page |
| 5 | 5 | q02_rank_moves, Florida rank_early | yes | report and page |
| 26 | 26 | q02_rank_moves, Florida rank_late | yes | report and page |
| 82 | -82.48 | q03_region_decline, change_pct, South | yes | report and page |
| 80 | -80.03 | q03_region_decline, change_pct, Northeast | yes | report and page |
| 76 | -75.99 | q03_region_decline, change_pct, Midwest | yes | report and page |
| 62 | -62.31 | q03_region_decline, change_pct, West | yes | report and page |
| 72 | -71.86 | q04_by_start, highest quarter | yes | report and page |
| 28 | -27.66 | q04_by_start, lowest quarter | yes | report and page |
| 44 | -43.984 | state_year.csv, lowest quarter without North Dakota | yes | report and page |
| 500 | 500 | 50 states x 10 years | yes | page |
| 27 | 27 | q09_switch_summary | yes | report and page |
| 11 | 11 | q09_switch_summary | yes | report and page |
| 12 | 12 | q09_switch_summary | yes | report and page |
| 35 | 35 | q10_region_share, West 1995-2004 | yes | report and page |
| 58 | 58 | q10_region_share, West 2015-2025 | yes | report and page |
| 69 | 69 | q10_region_share, South 1995-2004 | yes | report and page |
| 59 | 59 | q10_region_share, South 2015-2025 | yes | report and page |
| 51 | 51 | q10_region_share, Northeast 1995-2004 | yes | report and page |
| 37 | 37 | q10_region_share, Northeast 2015-2025 | yes | report and page |
| 40 | 40 | q10_region_share, Midwest 1995-2004 (report says near 40; 2015-2025 is 39) | yes | report and page |
| 0.73 | 0.73 | q05_population_by_region, Midwest | yes | report and page |
| 0.69 | 0.69 | q05_population_by_region, Northeast | yes | report and page |
| 0.41 | 0.41 | q05_population_by_region, West | yes | report and page |
| 0.11 | 0.11 | q05_population_by_region, South | yes | report and page |
| 0.07 | -0.07 | q06_change_correlation, all years (negative) | yes | report and page |
| 30 | 30 | q06_changes, rose | yes | report and page |
| 36 | 36 | q06_changes, fell | yes | report and page |
| 0.28 | 0.28 | q11_correlation_change, unemployment first5 | yes | report and page |
| 0.56 | 0.56 | q11_correlation_change, unemployment last5 | yes | report and page |
| 0.07 | 0.07 | q11_correlation_change, largest other change | yes | report and page |
| 0.18 | 0.18 | q07_poverty_by_period, 1995-2004 | yes | report and page |
| 0.07 | 0.07 | q07_poverty_by_period, 2005-2014 | yes | report and page |
| 0.26 | 0.26 | q07_poverty_by_period, 2015-2025 | yes | report and page |
| 130 | 130.15 | q08, upper half, South | yes | report and page |
| 84 | 84.13 | q08, lower half, South | yes | report and page |
| 92 | 92.32 | q08, upper half, Northeast | yes | report and page |
| 31 | 30.65 | q08, lower half, Northeast | yes | report and page |
| 81 | 80.93 | q08, upper half, West | yes | report and page |
| 61 | 61.49 | q08, lower half, West | yes | report and page |
| 80 | 79.86 | q08, upper half, Midwest | yes | report and page |
| 56 | 56.47 | q08, lower half, Midwest | yes | report and page |
| 0.02 | 0.02 | q12_with_without, largest difference | yes | report and page |
| 0.99 | 0.9853 | state_year.csv, correlation of this year and next year rate (matrix table shows 0.985) | yes | report and page |
| 0.40 | 0.403 | correlation_matrix, next rate with Population | yes | report and page |
| 0.25 | 0.252 | correlation_matrix, next rate with Unemployment rate | yes | report and page |
| 0.67 | 0.669 | correlation_matrix, above median next year with Robbery rate | yes | report and page |
| 0.47 | 0.466 | correlation_matrix, above median next year with Population | yes | report and page |
| 0.25 | 0.25 | correlation_matrix, above median next year with Unemployment rate | yes | report and page |
| 1,500 | 1500 | model_fit, rows | yes | report and page |
| 50 | 50 | state_year.csv, rows from 2025 | yes | report and page |
| 1.65 | 1.65 | model_regression, intercept | yes | report and page |
| 0.9382 | 0.9382 | model_regression, rate | yes | report and page |
| 0.0136 | 0.01364 | model_regression, population | yes | report and page |
| 0.0157 | -0.01567 | model_regression, unemployment | yes | report and page |
| 0.455 | -0.4547 | model_regression, Northeast | yes | report and page |
| 0.310 | 0.3096 | model_regression, South | yes | report and page |
| 0.615 | 0.61546 | rate model refitted, West (table shows 0.6155) | yes | report and page |
| 0.94 | 0.9382 | model_regression, rate | yes | report and page |
| 0.01 | 0.01364 | model_regression, population | yes | report and page |
| 0.02 | -0.01567 | model_regression, unemployment | yes | report and page |
| 0.45 | -0.4547 | model_regression, Northeast | yes | report and page |
| 0.31 | 0.3096 | model_regression, South | yes | report and page |
| 0.62 | 0.6155 | model_regression, West | yes | report and page |
| 0.1194 | -0.1194 | model_lpm, intercept | yes | report and page |
| 0.00449 | 0.004494 | model_lpm, rate | yes | report and page |
| 0.0164 | 0.01644 | model_lpm, population | yes | report and page |
| 0.0169 | 0.0169 | model_lpm, unemployment | yes | report and page |
| 0.036 | 0.03572 | model_lpm, Northeast | yes | report and page |
| 0.053 | 0.05343 | model_lpm, South | yes | report and page |
| 0.028 | -0.02843 | model_lpm, West | yes | report and page |
| 0.45 | 0.4494 | model_lpm, rate x 100 | yes | report and page |
| 1.6 | 1.644 | model_lpm, population x 100 | yes | report and page |
| 1.7 | 1.69 | model_lpm, unemployment x 100 | yes | report and page |
| 3.6 | 3.572 | model_lpm, Northeast x 100 | yes | report and page |
| 5.3 | 5.343 | model_lpm, South x 100 | yes | report and page |
| 2.8 | -2.843 | model_lpm, West x 100 | yes | report and page |
| 10 | 9.9689 | model_fit, rmse (about 10) | yes | report and page |
| 9.97 | 9.9689 | model_fit, rmse | yes | page |
| 0.971 | 0.9709 | model_fit, R-squared | yes | page |
| 85 | 85.27 | model_fit, share correct | yes | report and page |
| 85.3 | 85.27 | model_fit, share correct | yes | page |
| 50 | 50 | model_fit, always guessing | yes | page |
| 0.50 | 0.5001 | model_fit, R-squared yes-or-no | yes | page |
| 179 | 179 | model_fit, outside 0 to 1 | yes | page |
| 11.9 | 11.93 | model_fit, share outside | yes | page |
| 1.02 | 1.02 | scenario_predictions, California | yes | report and page |
| 2,440 | 2440 | wrangling_log, step 1 rows before | yes | report |
