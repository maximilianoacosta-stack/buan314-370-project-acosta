# Viability screen: reads the raw files, combines them in memory, tests correlations.
# Changes nothing in data/raw. Run from the project folder.
library(readr); library(dplyr); library(readxl)

states <- tibble(state = c(state.name), region = as.character(state.region))

# FBI (the file is named .csv but is an Excel workbook)
fbi <- read_xlsx("data/raw/estimated_crimes_1979_2025.csv", guess_max = 5000) |>
  filter(year >= 1995, state_name %in% state.name) |>
  transmute(state = state_name, year = as.integer(year), population, robbery,
            robbery_rate = robbery / population * 1e5, caveats)

# BLS unemployment rate, annual averages
bls_file <- unzip("data/raw/staadata.zip", exdir = tempdir())
bls <- read_xlsx(bls_file, skip = 8, col_names = FALSE, col_types = "text") |>
  select(fips = 1, state = 2, year = 3, unemployment = 10) |>
  filter(state %in% state.name) |>
  mutate(year = as.integer(substr(year, 1, 4)), unemployment = as.numeric(unemployment)) |>
  select(state, year, unemployment)

# Census SAIPE
pov <- read_csv("data/raw/saipe_poverty.csv", show_col_types = FALSE) |>
  transmute(state = Name, year = as.integer(Year), poverty = `Percent in Poverty`)
inc <- read_csv("data/raw/SAIPE_12-12-2026.csv", show_col_types = FALSE) |>
  transmute(state = Name, year = as.integer(Year), income = `Median Household Income*`)

d <- fbi |>
  inner_join(bls, by = c("state", "year")) |>
  inner_join(pov, by = c("state", "year")) |>
  inner_join(inc, by = c("state", "year")) |>
  inner_join(states, by = "state") |>
  arrange(state, year) |>
  group_by(year) |> mutate(above_median = as.integer(robbery_rate > median(robbery_rate))) |>
  group_by(state) |>
  mutate(next_rate = lead(robbery_rate),
         next_increase = as.integer(next_rate > robbery_rate),
         next_above_median = lead(above_median)) |>
  ungroup()

cat("Rows:", nrow(d), " States:", n_distinct(d$state), " Years:", min(d$year), "-", max(d$year), "\n")
cat("Duplicate state-years:", sum(duplicated(d[c("state", "year")])), "\n")
cat("Missing values:\n"); print(colSums(is.na(d)))

x <- c("year", "robbery_rate", "population", "unemployment", "poverty", "income")
y <- c("robbery_rate", "next_rate", "next_increase", "next_above_median")
r <- sapply(y, function(t) sapply(x, function(v) cor(d[[v]], d[[t]], use = "complete.obs")))
cat("\nCorrelations (rows = predictors in year t, columns = outcomes):\n"); print(round(r, 2))
write.csv(round(r, 3), "output/tables/viability_correlations.csv")
cat("\nShare of state-years where the rate rose the next year:",
    round(mean(d$next_increase, na.rm = TRUE), 3), "\n")
cat("\nRows with an FBI caveat note:", sum(!is.na(d$caveats)), "\n")
print(d |> filter(!is.na(caveats)) |> count(year) |> tail(8))
cat("\nAverage state robbery rate by year:\n")
print(d |> group_by(year) |> summarise(mean_rate = round(mean(robbery_rate), 1)), n = 40)

# Check that the strongest correlations are not produced by a few extreme rows
cat("\nGroup check: this year's rate split into four equal-sized groups\n")
print(d |> filter(!is.na(next_rate)) |> mutate(group = ntile(robbery_rate, 4)) |> group_by(group) |>
  summarise(rows = n(), mean_next_rate = round(mean(next_rate), 1),
            share_above_median_next = round(mean(next_above_median), 2)))
