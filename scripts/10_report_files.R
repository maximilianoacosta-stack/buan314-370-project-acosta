# Builds the report's tables and copies its figures. Every table comes from a file the scripts wrote.
out <- "report/static"
for (p in c("tables", "figures")) dir.create(file.path(out, p), showWarnings = FALSE, recursive = TRUE)
figs <- c("q03_region_decline", "q04_high_starters", "q06_yearly_changes", "q08_income_within_region",
          "q11_correlation_by_year", "correlation_matrix", "model_predicted_actual", "model_errors", "model_probability")
invisible(file.copy(file.path("output/figures", paste0(figs, ".pdf")), file.path(out, "figures"), overwrite = TRUE))
esc <- function(x) { x <- as.character(x); x[is.na(x)] <- ""; gsub("([%&_#])", "\\\\\\1", x) }
tex <- function(d, name, head = names(d), align = paste(rep("l", ncol(d)), collapse = "")) {
  writeLines(c(paste0("\\begin{tabular}{", align, "}"), "\\toprule", paste0(paste(esc(head), collapse = " & "), " \\\\"), "\\midrule",
    apply(as.data.frame(lapply(d, esc)), 1, function(r) paste0(paste(r, collapse = " & "), " \\\\")), "\\bottomrule", "\\end{tabular}"),
    file.path(out, "tables", paste0(name, ".tex")))
}
read_md <- function(f) { l <- grep("^\\|", readLines(f), value = TRUE); l <- l[!grepl("^\\|[-| ]+\\|$", l)]
  cells <- lapply(strsplit(sub("^\\|", "", l), "|", fixed = TRUE), trimws)
  d <- as.data.frame(do.call(rbind, lapply(cells[-1], function(x) x[seq_along(cells[[1]])]))); names(d) <- cells[[1]]; d }

names_of <- c("(Intercept)" = "Intercept", robbery_rate = "Robbery rate this year", population_millions = "Population (millions)",
  unemployment_rate = "Unemployment rate", regionNortheast = "Northeast (vs. Midwest)", regionSouth = "South (vs. Midwest)", regionWest = "West (vs. Midwest)")
for (m in c("regression", "lpm")) { t <- read.csv(paste0("output/tables/model_", m, ".csv"))
  tex(data.frame(names_of[t$term], format(t$estimate, digits = 4, scientific = FALSE, trim = TRUE), signif(t$std_error, 3)), paste0("model_", m), c("Term", "Estimate", "Std. error"), "lrr") }
f <- read.csv("output/tables/model_fit.csv"); v <- setNames(f$value, f$measure)
tex(data.frame(c("Rows used", "R-squared", "Root mean squared error (per 100,000)"), c(v["rows"], round(v["r_squared_regression"], 3), round(v["rmse_regression"], 2))),
    "fit_regression", c("Measure", "Value"), "lr")
tex(data.frame(c("Rows used", "R-squared", "Lowest predicted probability", "Highest predicted probability", "Predictions below 0 or above 1",
    "Share below 0 or above 1", "Share classified correctly", "Correct by always guessing one answer"),
  c(v["rows"], round(v["r_squared_lpm"], 3), v["lowest_probability"], v["highest_probability"], v["outside_0_1"],
    sprintf("%.1f%%", 100 * v["share_outside_0_1"]), sprintf("%.1f%%", 100 * v["share_correct"]), sprintf("%.0f%%", 100 * v["share_correct_majority_guess"]))),
  "fit_lpm", c("Measure", "Value"), "lr")
c2 <- read.csv("output/tables/model_lpm_classification.csv"); g <- function(p, a) c2$Freq[c2$predicted == p & c2$actual == a]
tex(data.frame(c("Predicted no", "Predicted yes"), c(g("no", "no"), g("yes", "no")), c(g("no", "yes"), g("yes", "yes"))), "classification", c("", "Actually no", "Actually yes"), "lrr")
s <- read.csv("output/tables/scenario_predictions.csv")
tex(data.frame(s$state, s$rate_2025, s$population_millions, s$unemployment_2025, s$predicted_rate_2026, sprintf("%.2f", s$probability_above_median_2026)),
    "scenarios", c("State", "Rate 2025", "Pop. (m)", "Unempl. %", "Predicted rate 2026", "Prob. above median"), "lrrrrr")
w <- read_md("documentation/wrangling_log.md")
tex(w[c("Step", "What changed", "Rows before", "Rows after")], "wrangling", c("Step", "What changed", "Before", "After"), "rp{8.5cm}rr")
k <- read_md("documentation/codebook.md")
writeLines(c("\\begin{longtable}{p{3.2cm}p{4.6cm}p{2.2cm}p{3.2cm}p{5.2cm}p{2cm}}", "\\toprule",
  "Name & Label & Units & Allowed values & Transformation & Missing \\\\", "\\midrule", "\\endhead",
  paste0(apply(data.frame(esc(k$Name), esc(k$Label), esc(k$Units), esc(k$`Allowed values`), esc(k$Transformation), esc(k$Missing)), 1, paste, collapse = " & "), " \\\\"),
  "\\bottomrule", "\\end{longtable}"), file.path(out, "tables", "codebook.tex"))
# The 12 findings, word for word from the exploration plan
e <- read_md("documentation/eda_plan.md")
for (i in seq_len(nrow(e))) writeLines(esc(e$`What I found`[i]), file.path(out, "tables", paste0("found", i, ".tex")))
