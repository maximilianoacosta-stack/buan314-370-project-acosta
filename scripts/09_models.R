# Two ordinary linear regressions on all rows with a next-year value (documentation/model_plan.md).
suppressPackageStartupMessages({library(readr); library(dplyr)})
source("scripts/07_style.R")
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE) |> mutate(population_millions = population / 1e6)
m <- d |> filter(!is.na(next_robbery_rate))
cat("Rows used:", nrow(m), " Left out:", nrow(d) - nrow(m), "(2025 rows: no next year yet)\n")
f <- ~ robbery_rate + population_millions + unemployment_rate + region   # Midwest is the comparison region
reg <- lm(update(f, next_robbery_rate ~ .), data = m)
lpm <- lm(update(f, next_above_median ~ .), data = m)
save_est <- function(model, file) {
  t <- as.data.frame(summary(model)$coefficients)
  t <- data.frame(term = rownames(t), estimate = signif(t[, 1], 4), std_error = signif(t[, 2], 3), p_value = signif(t[, 4], 2))
  write_csv(t, file); print(t, row.names = FALSE)
}
equation <- function(model, name) { b <- coef(model)
  paste0(name, " = ", signif(b[1], 4), paste0(ifelse(b[-1] < 0, " - ", " + "), signif(abs(b[-1]), 4), " x ", names(b)[-1], collapse = "")) }
cat("\n--- Regression: next year's robbery rate ---\n"); save_est(reg, "output/tables/model_regression.csv")
e1 <- equation(reg, "next_robbery_rate"); cat(e1, "\n")
r2 <- summary(reg)$r.squared; rmse <- sqrt(mean(resid(reg)^2)); cat("R-squared:", round(r2, 3), " RMSE:", round(rmse, 2), "per 100,000\n")

cat("\n--- Linear probability model: above the median next year ---\n"); save_est(lpm, "output/tables/model_lpm.csv")
e2 <- equation(lpm, "probability_above_median"); cat(e2, "\n")
p <- fitted(lpm); pred <- as.integer(p >= 0.5); actual <- m$next_above_median
tab <- table(predicted = factor(pred, 0:1, c("no", "yes")), actual = factor(actual, 0:1, c("no", "yes")))
print(tab)
outside <- sum(p < 0 | p > 1); acc <- mean(pred == actual); base <- max(mean(actual), 1 - mean(actual))
stats <- data.frame(measure = c("rows", "r_squared_regression", "rmse_regression", "r_squared_lpm", "lowest_probability", "highest_probability",
  "outside_0_1", "share_outside_0_1", "share_correct", "share_correct_majority_guess", "share_yes_actual", "mean_predicted_probability"),
  value = round(c(nrow(m), r2, rmse, summary(lpm)$r.squared, min(p), max(p), outside, outside / nrow(m), acc, base, mean(actual), mean(p)), 4))
print(stats, row.names = FALSE); write_csv(stats, "output/tables/model_fit.csv")
write.csv(as.data.frame(tab), "output/tables/model_lpm_classification.csv", row.names = FALSE)
writeLines(c("# Fitted equations", "", "Comparison region: Midwest. Population is in millions. Predictors are from year t, targets from year t+1.", "", e1, "", e2),
           "output/tables/model_equations.md")

z <- data.frame(predicted = fitted(reg), actual = m$next_robbery_rate, error = resid(reg), region = m$region)
src <- "Sources: FBI, BLS, Census. 1,500 state-years used to fit and to judge the model."
base_plot <- function(x, y) ggplot(z, aes({{x}}, {{y}}, color = region, shape = region)) + geom_point(alpha = 0.6, size = 1.4) +
  scale_color_manual(values = region_colors) + scale_shape_manual(values = region_shapes) + theme_project
save_fig(base_plot(predicted, actual) + geom_abline(linetype = "dashed") +
  labs(title = wrap(sprintf("The model's predictions are typically off by about %.0f robberies per 100,000", rmse)),
       x = "Predicted rate next year (per 100,000)", y = "Actual rate next year (per 100,000)", caption = src), "model_predicted_actual")
save_fig(base_plot(predicted, error) + geom_hline(yintercept = 0, linetype = "dashed") +
  labs(title = wrap("Prediction errors spread wider as the predicted rate gets higher"), x = "Predicted rate next year (per 100,000)", y = "Actual minus predicted", caption = src), "model_errors")
g <- data.frame(p = p, actual = factor(actual, 0:1, c("Actually not above", "Actually above")))
save_fig(ggplot(g, aes(p)) + geom_histogram(binwidth = 0.05, boundary = 0, fill = "#555555") + facet_wrap(~actual, ncol = 1) +
  geom_vline(xintercept = 0.5, linetype = "dashed") +
  labs(title = wrap(sprintf("The yes-or-no model classified %.0f%% of state-years correctly", 100 * acc)),
       x = "Predicted probability of being above the median next year", y = "State-years", caption = src) + theme_project, "model_probability")

cat("\n--- Check three rows by hand ---\n")
for (i in which(m$year == 2024 & m$state %in% c("California", "Ohio", "Texas"))) { x <- m[i, ]; b <- coef(reg)
  reg_term <- if (x$region == "Midwest") 0 else b[[paste0("region", x$region)]]
  hand <- b[[1]] + b[[2]] * x$robbery_rate + b[[3]] * x$population_millions + b[[4]] * x$unemployment_rate + reg_term
  cat(sprintf("%s 2024: rate %.1f, pop %.2f m, unemployment %.1f, %s -> predicted %.1f, actual 2025 %.1f\n",
              x$state, x$robbery_rate, x$population_millions, x$unemployment_rate, x$region, hand, x$next_robbery_rate)) }

# --- Three cases: use 2025 values to predict 2026 ---
cases <- d |> filter(year == 2025, state %in% c("California", "Texas", "Ohio"))
rng <- sapply(c("robbery_rate", "population_millions", "unemployment_rate"), function(v) range(m[[v]]))
beyond <- apply(cases[colnames(rng)], 1, function(r) any(r < rng[1, ] | r > rng[2, ]))
sc <- data.frame(state = cases$state, rate_2025 = round(cases$robbery_rate, 1), population_millions = round(cases$population_millions, 2),
  unemployment_2025 = cases$unemployment_rate, region = cases$region, predicted_rate_2026 = round(predict(reg, cases), 1),
  probability_above_median_2026 = round(predict(lpm, cases), 2), beyond_data_range = ifelse(beyond, "yes", "no"))
write_csv(sc, "output/tables/scenario_predictions.csv")
cat("\n--- Scenario predictions ---\n"); print(sc, row.names = FALSE); print(coef(reg)); print(cases[c("state", "robbery_rate", "population_millions", "unemployment_rate")])
