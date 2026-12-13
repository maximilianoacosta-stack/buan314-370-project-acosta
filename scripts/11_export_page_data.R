# Builds the data the HTML report needs and writes it into docs/index.html,
# between the DATA-START and DATA-END marks. Reads data/processed and output/tables only.
# Run from the project folder, after 08_figures.R and 09_models.R.
suppressPackageStartupMessages({library(readr); library(dplyr); library(tidyr)})
source("scripts/07_style.R")
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE)

# Small JSON writer, so no extra package is needed
js <- function(x) {
  if (is.data.frame(x)) return(js(as.list(x)))
  if (is.list(x)) return(paste0("{", paste0('"', names(x), '":', vapply(x, js, ""), collapse = ","), "}"))
  v <- if (is.numeric(x)) ifelse(is.na(x), "null", format(round(x, 4), scientific = FALSE, trim = TRUE, drop0trailing = TRUE))
       else paste0('"', gsub('"', '\\\\"', as.character(x)), '"')
  if (is.numeric(x)) v <- trimws(vapply(x, function(n) if (is.na(n)) "null" else format(round(n, 4), scientific = FALSE), ""))
  paste0("[", paste(v, collapse = ","), "]")
}

q03 <- d |> group_by(region, year) |> summarise(rate = median(robbery_rate), .groups = "drop")
q04 <- d |> mutate(w = case_when(year <= 1999 ~ "early", year >= 2021 ~ "late")) |> filter(!is.na(w)) |>
  group_by(state, region, w) |> summarise(rate = mean(robbery_rate), .groups = "drop") |>
  pivot_wider(names_from = w, values_from = rate) |> mutate(change = 100 * (late / early - 1))
q06 <- d |> group_by(state) |> arrange(year, .by_group = TRUE) |>
  mutate(du = unemployment_rate - lag(unemployment_rate), dr = robbery_rate - lag(robbery_rate)) |>
  ungroup() |> filter(!is.na(dr)) |> select(state, year, du, dr)
b <- d |> group_by(region, year) |>
  mutate(group = ifelse(income_pct_us < median(income_pct_us), "Lower-income half", "Upper-income half")) |> ungroup()
box <- b |> group_by(region, group) |> summarise(n = n(), q1 = quantile(robbery_rate, .25), med = median(robbery_rate),
    q3 = quantile(robbery_rate, .75),
    lo = min(robbery_rate[robbery_rate >= q1 - 1.5 * (q3 - q1)]),
    hi = max(robbery_rate[robbery_rate <= q3 + 1.5 * (q3 - q1)]), .groups = "drop")
out <- b |> left_join(box, by = c("region", "group")) |> filter(robbery_rate < lo | robbery_rate > hi) |>
  select(region, group, rate = robbery_rate)
labs4 <- c(population = "Population", unemployment_rate = "Unemployment rate", poverty_rate = "Poverty rate", income_pct_us = "Relative income")
q11 <- d |> select(year, robbery_rate, all_of(names(labs4))) |> pivot_longer(all_of(names(labs4))) |>
  group_by(name, year) |> summarise(r = cor(value, robbery_rate), .groups = "drop") |> mutate(name = unname(labs4[name]))
cm <- read_csv("output/tables/correlation_matrix.csv", show_col_types = FALSE)
# Recompute from the data so each cell is rounded once, as in the report figure
vars <- c("year", "population", "robberies", "robbery_rate", "unemployment_rate", "poverty_rate", "median_income",
          "income_pct_us", "fbi_note", "year_2021", "above_median", "next_robbery_rate", "next_above_median")
full <- cor(d[vars], use = "pairwise.complete.obs")

# Model values, fitted exactly as in 09_models.R
m <- d |> mutate(population_millions = population / 1e6) |> filter(!is.na(next_robbery_rate))
f <- ~ robbery_rate + population_millions + unemployment_rate + region
reg <- lm(update(f, next_robbery_rate ~ .), data = m); lpm <- lm(update(f, next_above_median ~ .), data = m)
model <- data.frame(state = m$state, year = m$year, region = m$region, predicted = fitted(reg),
                    actual = m$next_robbery_rate, prob = fitted(lpm), above = m$next_above_median)

tab <- function(file) read_csv(file.path("output/tables", file), show_col_types = FALSE)
data <- list(colors = as.list(c(region_colors, factor_colors, income_colors)), q03 = q03, q04 = q04, q06 = q06,
  box = box, out = out, q11 = q11, matrix = list(labels = cm[[1]], values = sprintf("%.2f", t(full))),
  model = model, states = d |> select(state, region, year, rate = robbery_rate),
  reg = tab("model_regression.csv"), lpm = tab("model_lpm.csv"), fit = tab("model_fit.csv"),
  class = tab("model_lpm_classification.csv"), cases = tab("scenario_predictions.csv"))

page <- paste(readLines("docs/index.html", encoding = "UTF-8"), collapse = "\n")
a <- regexpr("/*DATA-START*/", page, fixed = TRUE); z <- regexpr("/*DATA-END*/", page, fixed = TRUE)
stopifnot(a > 0, z > a)
page <- paste0(substr(page, 1, a + attr(a, "match.length") - 1), "\nconst DATA = ", js(data), ";\n", substr(page, z, nchar(page)))
writeLines(page, "docs/index.html", useBytes = TRUE)
cat("Page size (KB):", round(file.size("docs/index.html") / 1024), "\n")
for (n in c("q03", "q04", "q06", "box", "out", "q11", "model", "states")) cat(n, "records:", nrow(data[[n]]), "\n")
