# Writes documentation/codebook.md. Ranges and missing shares come from the processed file.
suppressPackageStartupMessages(library(readr))
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE)
m <- read_delim(I('name|label|type|units|from|how|notes
state|State|Category|none|FBI state_name|Footnote numbers removed|One of the 50 states
region|Census region|Category|none|state.region in R|North Central renamed Midwest|
year|Calendar year|Whole number|year|FBI year|None|
population|Population used for the rate|Whole number|people|FBI population|None|FBI Crime in the United States tables describe population as Census Bureau estimates as of July 1 (2000 is the census count; 2006-2009 adjusted); the download has no column note, so applying this to it is an assumption
robberies|Reported and estimated robberies|Whole number|offenses|FBI robbery|Renamed|
robbery_rate|Robberies per 100,000 residents|Number|per 100,000|robberies, population|robberies / population x 100000|Regression outcome is next year value
unemployment_rate|Unemployed share of the labor force|Number|percent|BLS unemployment rate|Text to number|2025 averages 11 months
poverty_rate|People of all ages in poverty|Number|percent|SAIPE Percent in Poverty|Text to number|Survey basis changed in 2005
median_income|Median household income, current dollars|Whole number|dollars|SAIPE Median Household Income|Commas removed|Do not compare across years
income_pct_us|Median income as percent of U.S. median that year|Number|percent|SAIPE state and U.S. rows|state / U.S. x 100|
fbi_note|FBI attached a caveat to the row|Category|0 or 1|FBI caveats|1 if a note is present|1 = note
year_2021|Row is from 2021|Category|0 or 1|year|1 if year is 2021|FBI reporting system change
above_median|Rate above the median of the 50 states that year|Category|0 or 1|robbery_rate|1 if above|1 = above
next_robbery_rate|Robbery rate the following year|Number|per 100,000|robbery_rate|Next year, same state|Numeric target; blank for 2025
next_above_median|Above the median the following year|Category|0 or 1|above_median|Next year, same state|Yes-or-no target; 1 = above'), delim = "|", show_col_types = FALSE)
stopifnot(identical(m$name, names(d)))
values <- sapply(d, function(x) if (is.numeric(x)) paste(format(signif(range(x, na.rm = TRUE), 4), big.mark = if (max(x, na.rm = TRUE) == 2025) "" else ",", scientific = FALSE, trim = TRUE, drop0trailing = TRUE), collapse = " to ") else paste(length(unique(x)), "categories"))
miss <- sprintf("%.1f%%", 100 * colMeans(is.na(d)))
writeLines(c("# Codebook for data/processed/state_year.csv", "", "Definitions of the raw columns are in data_dictionary.md.", "",
  "| Name | Label | Type | Units | Allowed values | Missing | From | Transformation | Notes |", "|---|---|---|---|---|---|---|---|---|",
  sprintf("| %s | %s | %s | %s | %s | %s | %s | %s | %s |", m$name, m$label, m$type, m$units, values, miss, m$from, m$how, ifelse(is.na(m$notes), "", m$notes))),
  "documentation/codebook.md")
cat("\nUsed only in exploration (not saved in the data): period = 1995-2004, 2005-2014, 2015-2025, from year. Used only in the models: population_millions = population / 1,000,000.\n", file = "documentation/codebook.md", append = TRUE)
cat("Codebook rows:", nrow(m), " Columns in file:", ncol(d), "\n")
