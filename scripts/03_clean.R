# Cleaning. Applies only the approved steps in documentation/cleaning_plan.md.
# Reads data/raw, writes data/processed/state_year.csv and documentation/wrangling_log.md.
suppressPackageStartupMessages({library(readr); library(dplyr); library(readxl)})

steps <- list()
log_step <- function(change, why, before, after) {
  steps[[length(steps) + 1]] <<- sprintf("| %d | %s | %s | %d | %d | 03_clean.R |", length(steps) + 1, change, why, before, after)
}

fbi <- read_xlsx("data/raw/estimated_crimes_1979_2025.csv", guess_max = 5000)
n <- nrow(fbi)
fbi <- mutate(fbi, state_name = sub("[0-9]+$", "", state_name))
log_step("Removed footnote numbers from FBI state names", "Florida and North Dakota 2025 rows are real data (plan 1A)", n, nrow(fbi))

n <- nrow(fbi); fbi <- filter(fbi, state_name %in% state.name)
log_step("Kept the 50 states; removed national and D.C. rows", "Matches the problem statements (plan 2A)", n, nrow(fbi))

n <- nrow(fbi); fbi <- filter(fbi, year >= 1995)
log_step("Kept 1995-2025", "All sources cover these years (plan 3A)", n, nrow(fbi))

d <- fbi |> transmute(state = state_name, year = as.integer(year), population = as.integer(population),
                      robberies = as.integer(robbery), fbi_note = as.integer(!is.na(caveats)))
log_step("Kept only the needed FBI columns, renamed them, and flagged rows with a caveat note", "Robbery is the only crime studied; flag keeps the publisher's warnings (plan 4A, 6A, 12A)", nrow(fbi), nrow(d))

bls_path <- unzip("data/raw/staadata.zip", exdir = tempdir())
bls <- suppressMessages(read_xlsx(bls_path, skip = 8, col_names = FALSE, col_types = "text")) |>
  select(state = 2, year = 3, unemployment_rate = 10) |> filter(state %in% state.name) |>
  mutate(year = as.integer(substr(year, 1, 4)), unemployment_rate = as.numeric(unemployment_rate))
saipe <- function(f) read_csv(f, col_types = cols(.default = "c"), show_col_types = FALSE, name_repair = "unique_quiet") |>
  mutate(year = as.integer(Year))
pov <- saipe("data/raw/saipe_poverty.csv") |> transmute(state = Name, year, poverty_rate = as.numeric(`Percent in Poverty`))
inc_all <- saipe("data/raw/SAIPE_12-12-2026.csv") |>
  transmute(state = Name, year, median_income = as.numeric(gsub(",", "", `Median Household Income*`)))
us <- inc_all |> filter(state == "United States") |> select(year, us_income = median_income)

join_one <- function(d, x, label) {
  n <- nrow(d); out <- left_join(d, x, by = c("state", "year"), relationship = "one-to-one")
  log_step(paste("Joined", label, "by state and year; text converted to numbers"), "Adds a factor from the research question (plan 4A, 5A, 12A)", n, nrow(out))
  out
}
d <- join_one(d, bls, "BLS unemployment rate")
d <- join_one(d, pov, "Census poverty rate")
d <- join_one(d, inc_all, "Census median household income")

n <- nrow(d)
d <- d |> left_join(us, by = "year") |> mutate(income_pct_us = 100 * median_income / us_income) |> select(-us_income)
log_step("Added income as a percent of the U.S. median of the same year", "Makes years comparable despite inflation (plan 9B)", n, nrow(d))

region <- setNames(sub("North Central", "Midwest", as.character(state.region)), state.name)
n <- nrow(d)
d <- d |> mutate(region = unname(region[state]), robbery_rate = robberies / population * 1e5, year_2021 = as.integer(year == 2021)) |>
  group_by(year) |> mutate(above_median = as.integer(robbery_rate > median(robbery_rate))) |>
  group_by(state) |> arrange(year, .by_group = TRUE) |>
  mutate(next_robbery_rate = lead(robbery_rate), next_above_median = lead(above_median)) |> ungroup() |>
  select(state, region, year, population, robberies, robbery_rate, unemployment_rate, poverty_rate,
         median_income, income_pct_us, fbi_note, year_2021, above_median, next_robbery_rate, next_above_median)
log_step("Created region, robbery_rate, year_2021, above_median and next-year targets", "Needed for the two models and the 2021 flag (plan 8B, 13A)", n, nrow(d))

write_csv(d, "data/processed/state_year.csv")
writeLines(c("# Wrangling log", "", "Kept without changing values: large one-year jumps (plan 7A), all years around the 2005 Census change (10A) and the 11-month 2025 unemployment averages (11A).", "",
             "Rows before and after refer to the FBI table, then the joined table.", "",
             "| Step | What changed | Why | Rows before | Rows after | Script |", "|---|---|---|---|---|---|", unlist(steps), "",
             "Interactive report (`11_export_page_data.R`): the processed data are not changed. For the page only, the script summarizes them (regional medians, state averages, box summaries, correlations) and rounds numbers to 4 decimals."),
           "documentation/wrangling_log.md")
cat(unlist(steps), sep = "\n")
