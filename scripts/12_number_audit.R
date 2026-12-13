# Number audit: checks each number printed in the static report and web page against its source file.
# Reports only. Writes documentation/number_audit.md.
suppressPackageStartupMessages({library(readr); library(dplyr)})
rd <- function(f) suppressMessages(read_csv(file.path("output/tables", paste0(f, ".csv")), show_col_types = FALSE, name_repair = "minimal"))
d <- suppressMessages(read_csv("data/processed/state_year.csv", show_col_types = FALSE))
fit <- with(rd("model_fit"), setNames(value, measure))
reg <- with(rd("model_regression"), setNames(estimate, term)); lpm <- with(rd("model_lpm"), setNames(estimate, term))
q3 <- rd("q03_region_decline"); q4 <- rd("q04_by_start"); q5 <- rd("q05_population_by_region"); q6 <- rd("q06_changes")
q6c <- rd("q06_change_correlation"); q7 <- rd("q07_poverty_by_period"); q8 <- rd("q08_income_within_region")
q9 <- rd("q09_switch_summary"); q10 <- rd("q10_region_share"); q11 <- rd("q11_correlation_change"); q2 <- rd("q02_rank_moves")
m <- read.csv("output/tables/correlation_matrix.csv", row.names = 1, check.names = FALSE)
cls <- rd("model_lpm_classification"); sc <- rd("scenario_predictions")
log_lines <- grep("^\\| [0-9]", readLines("documentation/wrangling_log.md"), value = TRUE)
log_cell <- function(step, column) as.numeric(trimws(strsplit(log_lines[step], "|", fixed = TRUE)[[1]][column + 1]))
# North Dakota check: change from 1995-99 to 2021-25 for the lowest quarter of states, without North Dakota
w <- d |> group_by(state) |> summarise(early = mean(robbery_rate[year <= 1999]), late = mean(robbery_rate[year >= 2021]))
low <- w |> arrange(early) |> slice(1:13)
low_no_nd <- low |> filter(state != "North Dakota") |> summarise(x = mean(100 * (late - early) / early)) |> pull(x)

# Unrounded values, for two numbers where the saved table is already rounded and rounding twice would mislead
x <- d |> filter(!is.na(next_robbery_rate)) |> mutate(population_millions = population / 1e6)
exact <- coef(lm(next_robbery_rate ~ robbery_rate + population_millions + unemployment_rate + region, x))
res <- list()
chk <- function(shown, value, source, digits = 0, where = "report and page") {
  ok <- isTRUE(abs(round(abs(value), digits) - as.numeric(gsub(",", "", shown))) < 1e-8)
  res[[length(res) + 1]] <<- data.frame(shown = shown, source_value = signif(value, 5), source = source, match = if (ok) "yes" else "NO", where = where)
}
chk("1,550", nrow(d), "state_year.csv, row count")
chk("50", n_distinct(d$state), "state_year.csv, distinct states")
chk("81", median(d$robbery_rate), "state_year.csv, median robbery_rate")
chk("91", mean(d$robbery_rate), "state_year.csv, mean robbery_rate")
chk("423", max(d$robbery_rate), "state_year.csv, highest robbery_rate (Maryland 1995)")
co <- q2[q2$state == "Colorado", ]; fl <- q2[q2$state == "Florida", ]
chk("37", co$rank_early, "q02_rank_moves, Colorado rank_early"); chk("10", co$rank_late, "q02_rank_moves, Colorado rank_late")
chk("5", fl$rank_early, "q02_rank_moves, Florida rank_early"); chk("26", fl$rank_late, "q02_rank_moves, Florida rank_late")
for (r in list(c("South", "82"), c("Northeast", "80"), c("Midwest", "76"), c("West", "62")))
  chk(r[2], q3$change_pct[q3$region == r[1]], paste("q03_region_decline, change_pct,", r[1]))
chk("72", q4$mean_change_pct[4], "q04_by_start, highest quarter"); chk("28", q4$mean_change_pct[1], "q04_by_start, lowest quarter")
chk("44", low_no_nd, "state_year.csv, lowest quarter without North Dakota")
chk("500", 50 * 10, "50 states x 10 years", where = "page")
chk("27", q9$states[q9$group == "never switched"], "q09_switch_summary"); chk("11", q9$states[q9$group == "1-2 switches"], "q09_switch_summary")
chk("12", q9$states[q9$group == "3 or more"], "q09_switch_summary")
sh <- function(r, p) 100 * q10$share_above_median[q10$region == r & q10$period == p]
chk("35", sh("West", "1995-2004"), "q10_region_share, West 1995-2004"); chk("58", sh("West", "2015-2025"), "q10_region_share, West 2015-2025")
chk("69", sh("South", "1995-2004"), "q10_region_share, South 1995-2004"); chk("59", sh("South", "2015-2025"), "q10_region_share, South 2015-2025")
chk("51", sh("Northeast", "1995-2004"), "q10_region_share, Northeast 1995-2004"); chk("37", sh("Northeast", "2015-2025"), "q10_region_share, Northeast 2015-2025")
chk("40", sh("Midwest", "1995-2004"), "q10_region_share, Midwest 1995-2004 (report says near 40; 2015-2025 is 39)")
for (r in list(c("Midwest", "0.73"), c("Northeast", "0.69"), c("West", "0.41"), c("South", "0.11")))
  chk(r[2], q5$cor_population_rate[q5$region == r[1]], paste("q05_population_by_region,", r[1]), 2)
chk("0.07", q6c$cor_of_changes[q6c$group == "all years"], "q06_change_correlation, all years (negative)", 2)
chk("30", 100 * q6$share_robbery_rose[q6$unemployment == "rose"], "q06_changes, rose"); chk("36", 100 * q6$share_robbery_rose[q6$unemployment == "fell"], "q06_changes, fell")
u <- q11[q11$factor == "unemployment_rate", ]
chk("0.28", u$first5, "q11_correlation_change, unemployment first5", 2); chk("0.56", u$last5, "q11_correlation_change, unemployment last5", 2)
chk("0.07", max(abs(q11$change[q11$factor != "unemployment_rate"])), "q11_correlation_change, largest other change", 2)
chk("0.18", q7$cor_poverty_rate[1], "q07_poverty_by_period, 1995-2004", 2); chk("0.07", q7$cor_poverty_rate[2], "q07_poverty_by_period, 2005-2014", 2)
chk("0.26", q7$cor_poverty_rate[3], "q07_poverty_by_period, 2015-2025", 2)
med <- function(r, g) q8$median_rate[q8$region == r & q8$income_group == g]
for (r in list(c("South", "130", "84"), c("Northeast", "92", "31"), c("West", "81", "61"), c("Midwest", "80", "56"))) {
  chk(r[2], med(r[1], "upper half"), paste("q08, upper half,", r[1])); chk(r[3], med(r[1], "lower half"), paste("q08, lower half,", r[1])) }
q12 <- rd("q12_with_without"); vars <- c("population", "unemployment_rate", "poverty_rate", "income_pct_us")
chk("0.02", max(abs(sweep(as.matrix(q12[2:3, vars]), 2, unlist(q12[1, vars])))), "q12_with_without, largest difference", 2)
chk("0.99", cor(x$robbery_rate, x$next_robbery_rate), "state_year.csv, correlation of this year and next year rate (matrix table shows 0.985)", 2)
for (r in list(c("0.40", "Population"), c("0.25", "Unemployment rate")))
  chk(r[1], m["Next year's rate", r[2]], paste("correlation_matrix, next rate with", r[2]), 2)
for (r in list(c("0.67", "Robbery rate"), c("0.47", "Population"), c("0.25", "Unemployment rate")))
  chk(r[1], m["Next year above (0/1)", r[2]], paste("correlation_matrix, above median next year with", r[2]), 2)
chk("1,500", fit["rows"], "model_fit, rows"); chk("50", sum(d$year == 2025), "state_year.csv, rows from 2025")
chk("1.65", reg["(Intercept)"], "model_regression, intercept", 2); chk("0.9382", reg["robbery_rate"], "model_regression, rate", 4)
chk("0.0136", reg["population_millions"], "model_regression, population", 4); chk("0.0157", reg["unemployment_rate"], "model_regression, unemployment", 4)
chk("0.455", reg["regionNortheast"], "model_regression, Northeast", 3); chk("0.310", reg["regionSouth"], "model_regression, South", 3); chk("0.615", exact["regionWest"], "rate model refitted, West (table shows 0.6155)", 3)
chk("0.94", reg["robbery_rate"], "model_regression, rate", 2); chk("0.01", reg["population_millions"], "model_regression, population", 2); chk("0.02", reg["unemployment_rate"], "model_regression, unemployment", 2)
chk("0.45", reg["regionNortheast"], "model_regression, Northeast", 2); chk("0.31", reg["regionSouth"], "model_regression, South", 2); chk("0.62", reg["regionWest"], "model_regression, West", 2)
chk("0.1194", lpm["(Intercept)"], "model_lpm, intercept", 4); chk("0.00449", lpm["robbery_rate"], "model_lpm, rate", 5); chk("0.0164", lpm["population_millions"], "model_lpm, population", 4)
chk("0.0169", lpm["unemployment_rate"], "model_lpm, unemployment", 4); chk("0.036", lpm["regionNortheast"], "model_lpm, Northeast", 3); chk("0.053", lpm["regionSouth"], "model_lpm, South", 3); chk("0.028", lpm["regionWest"], "model_lpm, West", 3)
chk("0.45", 100 * lpm["robbery_rate"], "model_lpm, rate x 100", 2); chk("1.6", 100 * lpm["population_millions"], "model_lpm, population x 100", 1); chk("1.7", 100 * lpm["unemployment_rate"], "model_lpm, unemployment x 100", 1)
chk("3.6", 100 * lpm["regionNortheast"], "model_lpm, Northeast x 100", 1); chk("5.3", 100 * lpm["regionSouth"], "model_lpm, South x 100", 1); chk("2.8", 100 * lpm["regionWest"], "model_lpm, West x 100", 1)
chk("10", fit["rmse_regression"], "model_fit, rmse (about 10)"); chk("9.97", fit["rmse_regression"], "model_fit, rmse", 2, "page"); chk("0.971", fit["r_squared_regression"], "model_fit, R-squared", 3, "page")
chk("85", 100 * fit["share_correct"], "model_fit, share correct"); chk("85.3", 100 * fit["share_correct"], "model_fit, share correct", 1, "page")
chk("50", 100 * fit["share_correct_majority_guess"], "model_fit, always guessing", 0, "page"); chk("0.50", fit["r_squared_lpm"], "model_fit, R-squared yes-or-no", 2, "page")
chk("179", fit["outside_0_1"], "model_fit, outside 0 to 1", 0, "page"); chk("11.9", 100 * fit["share_outside_0_1"], "model_fit, share outside", 1, "page")
chk("1.02", sc$probability_above_median_2026[sc$state == "California"], "scenario_predictions, California", 2)
chk("2,440", log_cell(1, 4), "wrangling_log, step 1 rows before", where = "report")
res <- bind_rows(res)

# Coverage: numbers in the text that no check above covers
strip <- function(x) {
  x <- x[!grepl("^\\s*(%|\\\\(fig|tab|vspace|rule|begin|end|newcommand))", x)]
  x <- gsub("\\\\(ref|label|url)\\{[^}]*\\}", " ", x); gsub("\\{,\\}", ",", x)
}
numbers <- function(x) unlist(regmatches(x, gregexpr("[0-9]+(,[0-9]{3})*(\\.[0-9]+)?", x)))
tex <- numbers(strip(unlist(lapply(list.files("report/static/sections", "^0[0-6].*tex$", full.names = TRUE), readLines))))
html <- paste(readLines("docs/index.html", warn = FALSE), collapse = "\n")
html <- gsub("(?s)<(script|style)[^>]*>.*?</\\1>", " ", html, perl = TRUE); html <- numbers(gsub("<[^>]+>", " ", html))
constants <- c("0", "1", "2", "0.5", "100,000", "1995", "1996", "1999", "99", "2004", "2005", "2014", "2015", "2021", "25", "2025", "2026", "12", "314", "381", "11")
loose <- function(x) sort(setdiff(unique(x), c(res$shown, constants)))
bad <- res[res$match == "NO", ]
line <- function(x) if (length(x)) paste(x, collapse = ", ") else "none"
writeLines(c("# Number audit", "", "Written by `scripts/12_number_audit.R`. It changes nothing.",
  "Checked: numbers in the report text (sections 00 to 06) and the web page text. Tables and figures are built by scripts from the same files.", "",
  paste("**Numbers checked:**", nrow(res)), paste("**Do not match their source:**", nrow(bad)),
  paste("**Report numbers with no source listed:**", line(loose(tex))), paste("**Page numbers with no source listed:**", line(loose(html))), "",
  "Rounding: each source value is rounded to the digits shown. Signs are stated in the text, so sizes are compared.",
  paste("Not audited as findings (years, units, definitions, model and course numbers):", paste(constants, collapse = "; ")), "",
  "| Number shown | Source value | Source | Match | Appears in |", "|---|---|---|---|---|",
  sprintf("| %s | %s | %s | %s | %s |", res$shown, res$source_value, res$source, res$match, res$where)), "documentation/number_audit.md")
cat(readLines("documentation/number_audit.md")[5:10], sep = "\n")
if (nrow(bad)) print(bad)
