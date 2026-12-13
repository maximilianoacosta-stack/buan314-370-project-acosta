# Audit of the raw files. Reports only: fixes nothing and saves no data file.
# Writes documentation/data_audit.md. Run from the project folder.
suppressPackageStartupMessages({library(readr); library(dplyr); library(readxl)})

fbi <- read_xlsx("data/raw/estimated_crimes_1979_2025.csv", guess_max = 5000)
bls_path <- unzip("data/raw/staadata.zip", exdir = tempdir())
bls <- suppressMessages(read_xlsx(bls_path, skip = 8, col_names = FALSE, col_types = "text"))
names(bls) <- c("fips", "area", "year", "civ_population", "labor_force", "participation_pct",
                "employment", "employment_pct", "unemployment_level", "unemployment_rate")
read_saipe <- function(f) read_csv(f, col_types = cols(.default = "c"), show_col_types = FALSE,
                                   name_repair = "unique_quiet")
pov <- read_saipe("data/raw/saipe_poverty.csv")
inc <- read_saipe("data/raw/SAIPE_12-12-2026.csv")

out <- c("# Data audit of the raw files", "",
         "Made by scripts/02_audit_raw.R. Nothing was fixed or removed. Planned unit: one state in one year (state, year), 50 states, 1995-2025.", "")
add <- function(...) out <<- c(out, ...)
md <- function(d) {
  d <- as.data.frame(lapply(d, function(x) { x <- as.character(x); x[is.na(x)] <- ""; gsub("\\|", "/", x) }), check.names = FALSE)
  c(paste0("| ", paste(names(d), collapse = " | "), " |"), paste0("|", strrep("---|", ncol(d))),
    apply(d, 1, function(r) paste0("| ", paste(r, collapse = " | "), " |")), "")
}
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x)))
fmt <- function(x) format(round(x, 1), big.mark = ",", trim = TRUE, scientific = FALSE, drop0trailing = TRUE)

profile <- function(d, title) {
  rows <- lapply(names(d), function(v) {
    x <- d[[v]]; n <- num(x); is_num <- all(!is.na(n[!is.na(x)])) && any(!is.na(n))
    top <- ""
    if (!is_num) { t <- sort(table(x), decreasing = TRUE); k <- head(t, 3)
      top <- paste0(substr(names(k), 1, 40), " (", as.integer(k), ")", collapse = "; ") }
    data.frame(column = v, stored_as = class(x)[1], missing_pct = fmt(100 * mean(is.na(x))),
      distinct = n_distinct(x, na.rm = TRUE),
      min = if (is_num) fmt(min(n, na.rm = TRUE)) else "",
      median = if (is_num) fmt(median(n, na.rm = TRUE)) else "",
      mean = if (is_num) fmt(mean(n, na.rm = TRUE)) else "",
      max = if (is_num) fmt(max(n, na.rm = TRUE)) else "", most_common = top)
  })
  add(paste0("## ", title, " (", nrow(d), " rows, ", ncol(d), " columns)"), "", md(bind_rows(rows)))
}
add("# Part A. Column profiles", "")
profile(fbi, "FBI estimated crimes")
profile(bls, "BLS unemployment (rows below the title block)")
profile(pov, "Census poverty")
profile(inc, "Census median household income")

# ---- Problems ----
add("# Part B. Problems found", "")
i <- 0
problem <- function(text, rows) {
  i <<- i + 1
  add(paste0("## ", i, ". ", text, " — ", nrow(rows), " rows"), "")
  if (nrow(rows) > 0) add(md(head(rows, 3)))
}
st <- state.name
f <- fbi |> filter(state_name %in% st, year >= 1995)
b <- bls |> mutate(yr = num(substr(year, 1, 4))) |> filter(area %in% st, yr >= 1995)

problem("State names with a footnote number or other suffix attached (Florida3 and North Dakota3 are the 2025 rows for those states)",
  fbi |> filter(grepl("[0-9]$|Total", state_name)) |> arrange(!grepl("^Florida|^North", state_name)) |> select(year, state_name, population, robbery, caveats))
problem("FBI rows that are national totals (no state name)", fbi |> filter(is.na(state_name)) |> select(year, state_abbr, state_name, robbery))
problem("FBI rows for areas outside the 50 states", fbi |> filter(!is.na(state_name), !state_name %in% st) |> select(year, state_name, robbery))
problem("FBI rows before 1995 (outside the study period)", fbi |> filter(year < 1995) |> select(year, state_name, robbery))
all <- expand.grid(state_name = st, year = 1995:2025, stringsAsFactors = FALSE)
problem("State-years with no exact name match in the FBI file, 1995-2025 (caused by problem 1)", anti_join(all, f, by = c("state_name", "year")))
problem("Duplicated state and year: FBI", f |> count(state_name, year) |> filter(n > 1))
problem("Duplicated state and year: BLS", b |> count(area, yr) |> filter(n > 1))
problem("Duplicated state and year: Census poverty", pov |> count(Name, Year) |> filter(n > 1))
problem("Duplicated state and year: Census income", inc |> count(Name, Year) |> filter(n > 1))
problem("Study rows with an FBI caveat note", f |> filter(!is.na(caveats)) |> transmute(year, state_name, robbery, note = paste0(substr(caveats, 1, 110), "...")))
problem("Study rows with zero or negative robbery or population", f |> filter(robbery <= 0 | population <= 0) |> select(year, state_name, robbery, population))
j <- f |> arrange(state_name, year) |> group_by(state_name) |>
  mutate(rate = robbery / population * 1e5, previous = lag(rate), change_pct = 100 * (rate / previous - 1),
         pop_change_pct = 100 * (population / lag(population) - 1)) |> ungroup()
problem("Robbery rate changed by more than 40% from the year before (check, not necessarily wrong)",
  j |> filter(abs(change_pct) > 40) |> arrange(desc(abs(change_pct))) |> transmute(year, state_name, previous = fmt(previous), rate = fmt(rate), change_pct = fmt(change_pct)))
problem("Population changed by more than 5% in one year",
  j |> filter(abs(pop_change_pct) > 5) |> arrange(desc(abs(pop_change_pct))) |> transmute(year, state_name, population, change_pct = fmt(pop_change_pct)))
problem("Violent crime total does not equal its four parts (using the older rape count where present)",
  f |> mutate(parts = homicide + coalesce(rape_legacy, rape_revised) + robbery + aggravated_assault) |>
    filter(violent_crime != parts) |> transmute(year, state_name, violent_crime, parts))
problem("BLS rows for areas that are not one of the 50 states", bls |> filter(!is.na(year), !area %in% st) |> select(fips, area, year, unemployment_rate))
problem("BLS footnote or blank rows below the data", bls |> filter(is.na(year)) |> transmute(text = substr(coalesce(fips, ""), 1, 100)))
problem("BLS numbers stored as text: year carries a footnote mark", b |> filter(grepl("\\(", year)) |> select(area, year, unemployment_rate))
problem("BLS unemployment rate outside 0 to 100", b |> filter(!between(num(unemployment_rate), 0, 100)) |> select(area, year, unemployment_rate))
saipe_checks <- function(d, label, value) {
  names(d)[names(d) == value] <- "v"
  lohi <- grep("Confidence", names(d), value = TRUE); ci <- d[[tail(lohi, 1)]]
  lo <- num(sub(" *(to|-|–) .*", "", ci)); hi <- num(sub(".* (to|-|–) *", "", ci))
  add(paste0("Interval format in the ", label, " file, first value: `", ci[1], "`"), "")
  problem(paste0(label, ": estimate missing or not a number"), d |> filter(is.na(num(v))) |> select(Year, Name, v))
  problem(paste0(label, ": estimate outside its own 90% interval"), d[which(num(d$v) < lo | num(d$v) > hi), c("Year", "Name", "v")])
  problem(paste0(label, ": national rows"), d |> filter(Name == "United States") |> select(Year, Name, v))
  problem(paste0(label, ": District of Columbia rows"), d |> filter(Name == "District of Columbia") |> select(Year, Name, v))
  problem(paste0(label, ": years before 1995"), d |> filter(num(Year) < 1995) |> select(Year, Name, v))
}
saipe_checks(pov, "Poverty", "Percent in Poverty")
saipe_checks(inc, "Income", "Median Household Income*")
for (n in list(list("BLS", b$area, b$yr), list("Census poverty", pov$Name, num(pov$Year)), list("Census income", inc$Name, num(inc$Year)))) {
  k <- tibble(state_name = n[[2]], year = n[[3]])
  problem(paste0("State-years with no ", n[[1]], " row, 1995-2025"), anti_join(all, k, by = c("state_name", "year")))
}
add("# Part C. Columns without a publisher definition", "", "See documentation/data_dictionary.md for every column marked UNDOCUMENTED.", "",
    "# Other cautions", "",
    "- Household income is in current dollars, not adjusted for inflation.",
    "- The Census Bureau changed its survey basis in 2005, which reduces comparability across that year.",
    "- BLS 2025 averages cover 11 months (October missing).")
writeLines(out, "documentation/data_audit.md")
cat(grep("^## ", out, value = TRUE), grep("^Interval", out, value = TRUE), sep = "\n")
