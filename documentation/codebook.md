# Codebook for data/processed/state_year.csv

Definitions of the raw columns are in data_dictionary.md.

| Name | Label | Type | Units | Allowed values | Missing | From | Transformation | Notes |
|---|---|---|---|---|---|---|---|---|
| state | State | Category | none | 50 categories | 0.0% | FBI state_name | Footnote numbers removed | One of the 50 states |
| region | Census region | Category | none | 4 categories | 0.0% | state.region in R | North Central renamed Midwest |  |
| year | Calendar year | Whole number | year | 1995 to 2025 | 0.0% | FBI year | None |  |
| population | Population used for the rate | Whole number | people | 479,600 to 39,460,000 | 0.0% | FBI population | None | FBI Crime in the United States tables describe population as Census Bureau estimates as of July 1 (2000 is the census count; 2006-2009 adjusted); the download has no column note, so applying this to it is an assumption |
| robberies | Reported and estimated robberies | Whole number | offenses | 41 to 104,600 | 0.0% | FBI robbery | Renamed |  |
| robbery_rate | Robberies per 100,000 residents | Number | per 100,000 | 5.617 to 423.1 | 0.0% | robberies, population | robberies / population x 100000 | Regression outcome is next year value |
| unemployment_rate | Unemployed share of the labor force | Number | percent | 1.8 to 13.5 | 0.0% | BLS unemployment rate | Text to number | 2025 averages 11 months |
| poverty_rate | People of all ages in poverty | Number | percent | 5.6 to 23.9 | 0.0% | SAIPE Percent in Poverty | Text to number | Survey basis changed in 2005 |
| median_income | Median household income, current dollars | Whole number | dollars | 25,350 to 107,600 | 0.0% | SAIPE Median Household Income | Commas removed | Do not compare across years |
| income_pct_us | Median income as percent of U.S. median that year | Number | percent | 69.89 to 138.8 | 0.0% | SAIPE state and U.S. rows | state / U.S. x 100 |  |
| fbi_note | FBI attached a caveat to the row | Category | 0 or 1 | 0 to 1 | 0.0% | FBI caveats | 1 if a note is present | 1 = note |
| year_2021 | Row is from 2021 | Category | 0 or 1 | 0 to 1 | 0.0% | year | 1 if year is 2021 | FBI reporting system change |
| above_median | Rate above the median of the 50 states that year | Category | 0 or 1 | 0 to 1 | 0.0% | robbery_rate | 1 if above | 1 = above |
| next_robbery_rate | Robbery rate the following year | Number | per 100,000 | 5.617 to 393.2 | 3.2% | robbery_rate | Next year, same state | Numeric target; blank for 2025 |
| next_above_median | Above the median the following year | Category | 0 or 1 | 0 to 1 | 3.2% | above_median | Next year, same state | Yes-or-no target; 1 = above |

Used only in exploration (not saved in the data): period = 1995-2004, 2005-2014, 2015-2025, from year. Used only in the models: population_millions = population / 1,000,000.
