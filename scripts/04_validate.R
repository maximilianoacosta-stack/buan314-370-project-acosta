# Checks the processed data. Changes nothing. Stops with an error if any test fails.
suppressPackageStartupMessages({library(readr); library(dplyr)})
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE)
log <- grep("^\\| [0-9]", readLines("documentation/wrangling_log.md"), value = TRUE)
parts <- strsplit(log, " *\\| *")
before <- as.integer(sapply(parts, `[`, 5)); after <- as.integer(sapply(parts, `[`, 6))
tests <- c(
  "One row per state and year"           = !any(duplicated(d[c("state", "year")])),
  "Row count is 1,550"                   = nrow(d) == 1550,
  "50 states and years 1995-2025"        = n_distinct(d$state) == 50 && identical(range(d$year), c(1995, 2025)),
  "No missing values except next-year"   = !anyNA(select(d, -starts_with("next_"))),
  "Next-year values missing only in 2025" = all(is.na(d$next_robbery_rate) == (d$year == 2025)),
  "Population and robberies positive"    = all(d$population > 0 & d$robberies > 0),
  "Percentages between 0 and 100"        = all(between(c(d$unemployment_rate, d$poverty_rate), 0, 100)),
  "Flags are 0 or 1"                     = all(c(d$fbi_note, d$year_2021, d$above_median, na.omit(d$next_above_median)) %in% 0:1),
  "Region has the four Census values"    = setequal(d$region, c("Northeast", "Midwest", "South", "West")),
  "Row accounting adds up"               = all(after[-length(after)] == before[-1]) && before[1] == 2440 && after[length(after)] == nrow(d))
print(data.frame(test = names(tests), result = ifelse(tests, "PASS", "FAIL")), row.names = FALSE)
stopifnot(all(tests))

x <- c("year", "population", "robbery_rate", "unemployment_rate", "poverty_rate", "income_pct_us")
y <- c("next_robbery_rate", "next_above_median")
cat("\nCorrelations on the cleaned data:\n")
print(round(sapply(y, function(t) sapply(x, function(v) cor(d[[v]], d[[t]], use = "complete.obs"))), 2))
