# Exploration: one summary table per sub-question in documentation/eda_plan.md.
# Numbers only. Reads data/processed, writes output/tables.
suppressPackageStartupMessages({library(readr); library(dplyr); library(tidyr)})
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE) |>
  mutate(period = case_when(year <= 2004 ~ "1995-2004", year <= 2014 ~ "2005-2014", TRUE ~ "2015-2025"))
vars <- c(population = "Population", unemployment_rate = "Unemployment rate (%)",
          poverty_rate = "Poverty rate (%)", income_pct_us = "Income (% of U.S. median)")
r2 <- function(x) round(x, 2)
report <- c("# Exploration results (tables only)", "", "Rows are state-years unless stated. 'small' marks a group under 30.", "")
save_table <- function(t, q, name, title) {
  t <- as.data.frame(t)
  if ("rows" %in% names(t)) t$group_size <- ifelse(t$rows < 30, "small", "")
  write_csv(t, sprintf("output/tables/q%02d_%s.csv", q, name))
  cell <- function(x) if (is.numeric(x)) format(x, trim = TRUE, scientific = FALSE, drop0trailing = TRUE, big.mark = "") else as.character(x)
  body <- apply(as.data.frame(lapply(t, cell)), 1, function(r) paste0("| ", paste(r, collapse = " | "), " |"))
  shown <- if (length(body) > 40) c(head(body, 40)) else body
  report <<- c(report, sprintf("## %d. %s", q, title), "", paste0("| ", paste(names(t), collapse = " | "), " |"),
               paste0("|", strrep("---|", ncol(t))), shown,
               if (length(body) > 40) sprintf("\nFirst 40 of %d rows; the full table is in the csv.", length(body)), "")
  cat("\n=== Q", q, name, "===\n"); print(head(t, 14), row.names = FALSE)
}

q1 <- d |> select(robbery_rate, all_of(names(vars))) |> pivot_longer(everything(), names_to = "variable") |> group_by(variable) |>
  summarise(rows = n(), min = r2(min(value)), p25 = r2(quantile(value, .25)), median = r2(median(value)), mean = r2(mean(value)),
            p75 = r2(quantile(value, .75)), max = r2(max(value)))
save_table(q1, 1, "distributions", "Distributions")
save_table(d |> arrange(desc(robbery_rate)) |> slice_head(n = 10) |> transmute(state, year, robbery_rate = r2(robbery_rate)), 1, "highest_rows", "Ten highest state-years")

s <- d |> mutate(win = case_when(year <= 1999 ~ "early", year >= 2021 ~ "late")) |> filter(!is.na(win)) |>
  group_by(state, region, win) |> summarise(rate = mean(robbery_rate), .groups = "drop") |> pivot_wider(names_from = win, values_from = rate) |>
  mutate(rank_early = min_rank(desc(early)), rank_late = min_rank(desc(late)), places_up = rank_early - rank_late,
         change = late - early, change_pct = 100 * (late / early - 1))
save_table(s |> arrange(desc(abs(places_up))) |> transmute(state, rate_1995_99 = r2(early), rate_2021_25 = r2(late), rank_early, rank_late, places_up), 2, "rank_moves", "Rank moves, 1 = highest rate")

by_year <- d |> group_by(region, year) |> summarise(states = n(), median_rate = r2(median(robbery_rate)), .groups = "drop")
write_csv(by_year, "output/tables/q03_region_by_year.csv")
q3 <- by_year |> group_by(region) |> arrange(year, .by_group = TRUE) |> mutate(step = median_rate - lag(median_rate)) |>
  summarise(states = first(states), rate_1995 = first(median_rate), rate_2025 = last(median_rate), change_pct = r2(100 * (last(median_rate) / first(median_rate) - 1)),
            biggest_one_year_drop = r2(min(step, na.rm = TRUE)), drop_year = year[which.min(step)])
save_table(q3, 3, "region_decline", "Decline by region (median state)")

q4 <- s |> mutate(start_group = c("1 lowest", "2", "3", "4 highest")[ntile(early, 4)]) |> group_by(start_group) |>
  summarise(states = n(), mean_start = r2(mean(early)), mean_end = r2(mean(late)), mean_change = r2(mean(change)), mean_change_pct = r2(mean(change_pct)))
save_table(q4, 4, "by_start", "Change by starting level (states in four groups)")
save_table(s |> summarise(states = n(), sd_early = r2(sd(early)), sd_late = r2(sd(late)), gap_early = r2(max(early) - min(early)), gap_late = r2(max(late) - min(late)),
  sd_over_mean_early = r2(sd(early) / mean(early)), sd_over_mean_late = r2(sd(late) / mean(late))), 4, "spread", "Spread between states")

q5 <- bind_rows(d |> mutate(region = "All states"), d) |> group_by(region) |>
  summarise(rows = n(), states = n_distinct(state), cor_population_rate = r2(cor(population, robbery_rate)),
            cor_population_count = r2(cor(population, robberies)), rate_change_per_million = r2(coef(lm(robbery_rate ~ I(population / 1e6)))[2]))
save_table(q5, 5, "population_by_region", "Population and robbery within regions")

ch <- d |> group_by(state) |> arrange(year, .by_group = TRUE) |>
  mutate(d_unemp = unemployment_rate - lag(unemployment_rate), d_rate = robbery_rate - lag(robbery_rate)) |> ungroup() |> filter(!is.na(d_rate))
q6 <- ch |> mutate(unemployment = case_when(d_unemp > 0 ~ "rose", d_unemp < 0 ~ "fell", TRUE ~ "no change")) |> group_by(unemployment) |>
  summarise(rows = n(), mean_rate_change = r2(mean(d_rate)), share_robbery_rose = r2(mean(d_rate > 0)))
save_table(q6, 6, "changes", "Year-to-year changes within states")
save_table(bind_rows(tibble(group = "all years", rows = nrow(ch), cor_of_changes = r2(cor(ch$d_unemp, ch$d_rate))),
  ch |> filter(year %in% c(2009, 2020)) |> group_by(group = as.character(year)) |>
    summarise(rows = n(), cor_of_changes = r2(cor(d_unemp, d_rate)), mean_unemp_change = r2(mean(d_unemp)), mean_rate_change = r2(mean(d_rate)))), 6, "change_correlation", "Correlation of changes")

q7 <- d |> group_by(period) |> summarise(rows = n(), cor_poverty_rate = r2(cor(poverty_rate, robbery_rate)),
  rate_change_per_poverty_point = r2(coef(lm(robbery_rate ~ poverty_rate))[2]), mean_rate = r2(mean(robbery_rate)))
save_table(q7, 7, "poverty_by_period", "Poverty and robbery by period")

q8 <- d |> group_by(region, year) |> mutate(income_group = ifelse(income_pct_us < median(income_pct_us), "lower half", "upper half")) |>
  group_by(region, income_group) |> summarise(rows = n(), median_rate = r2(median(robbery_rate)), mean_rate = r2(mean(robbery_rate)), .groups = "drop")
save_table(q8, 8, "income_within_region", "Income halves within region and year")

sw <- d |> group_by(state) |> arrange(year, .by_group = TRUE) |>
  summarise(region = first(region), years_above = sum(above_median), switches = sum(abs(diff(above_median))))
save_table(sw |> arrange(desc(switches)), 9, "switches_by_state", "Switches across the median")
save_table(sw |> mutate(group = case_when(switches == 0 ~ "never switched", switches <= 2 ~ "1-2 switches", TRUE ~ "3 or more")) |>
  count(group, name = "states"), 9, "switch_summary", "How many states switch")

q10 <- d |> group_by(region, period) |> summarise(rows = n(), share_above_median = r2(mean(above_median)), .groups = "drop")
save_table(q10, 10, "region_share", "Share above the national median")

q11y <- d |> select(year, robbery_rate, all_of(names(vars))) |> pivot_longer(all_of(names(vars)), names_to = "factor") |>
  group_by(factor, year) |> summarise(rows = n(), correlation = r2(cor(value, robbery_rate)), .groups = "drop")
write_csv(q11y, "output/tables/q11_correlation_by_year.csv")
q11 <- q11y |> group_by(factor) |> summarise(years = n(), first5 = r2(mean(correlation[year <= 1999])), last5 = r2(mean(correlation[year >= 2021])),
  change = r2(last5 - first5), lowest = min(correlation), highest = max(correlation))
save_table(q11, 11, "correlation_change", "Yearly correlations, first and last five years (50 states each year)")

sets <- list("all rows" = d, "without 2021" = filter(d, year_2021 == 0), "without flagged rows" = filter(d, fbi_note == 0))
q12 <- bind_rows(lapply(names(sets), function(n) { x <- sets[[n]]
  data.frame(data = n, rows = nrow(x), as.list(sapply(names(vars), function(v) r2(cor(x[[v]], x$robbery_rate))))) }))
save_table(q12, 12, "with_without", "Correlations with and without 2021 and flagged rows")
writeLines(report, "output/tables/exploration_results.md")
