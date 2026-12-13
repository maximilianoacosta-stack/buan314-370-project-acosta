# The six figures. Reads data/processed only; writes output/figures and the correlation matrix.
suppressPackageStartupMessages({library(readr); library(dplyr); library(tidyr)})
source("scripts/07_style.R")
d <- read_csv("data/processed/state_year.csv", show_col_types = FALSE)
src <- "Sources: FBI, BLS, U.S. Census Bureau (SAIPE)."

# Figure for sub-question 3
a <- d |> group_by(region, year) |> summarise(rate = median(robbery_rate), .groups = "drop")
save_fig(ggplot(a, aes(year, rate, color = region, shape = region)) + geom_line(linewidth = 0.9) + geom_point(size = 1.6) +
  scale_color_manual(values = region_colors) + scale_shape_manual(values = region_shapes) + expand_limits(y = 0) +
  labs(title = wrap("Robbery fell sharply in every region: 62% to 82% from 1995 to 2025"), x = "Year",
       y = "Median state robberies per 100,000", caption = paste(src, "1,550 state-years, 50 states.")) + theme_project, "q03_region_decline")

# Sub-question 4
s <- d |> mutate(w = case_when(year <= 1999 ~ "early", year >= 2021 ~ "late")) |> filter(!is.na(w)) |>
  group_by(state, region, w) |> summarise(rate = mean(robbery_rate), .groups = "drop") |> pivot_wider(names_from = w, values_from = rate) |>
  mutate(change_pct = 100 * (late / early - 1))
ends <- s |> arrange(desc(early)) |> slice(c(1:3, n()))
save_fig(ggplot(s, aes(early, change_pct)) + geom_hline(yintercept = 0, color = "#888888") +
  geom_point(aes(color = region, shape = region), size = 2.4) + geom_text(data = ends, aes(label = state), size = 2.8, vjust = -0.9) +
  scale_color_manual(values = region_colors) + scale_shape_manual(values = region_shapes) + scale_x_continuous(expand = expansion(mult = 0.1)) + scale_y_continuous(expand = expansion(mult = c(0.05, 0.14))) +
  labs(title = wrap("The highest-starting quarter of states fell 72%, the lowest quarter 28%"), x = "Average robberies per 100,000, 1995-1999",
       y = "Change by 2021-2025 (%)", caption = paste(src, "50 states; averages of 500 state-years.")) + theme_project, "q04_high_starters")

# Sub-question 8
b <- d |> group_by(region, year) |> mutate(group = ifelse(income_pct_us < median(income_pct_us), "Lower-income half", "Upper-income half")) |> ungroup()
save_fig(ggplot(b, aes(region, robbery_rate, fill = group)) + geom_boxplot(outlier.size = 0.7, linewidth = 0.4) +
  scale_fill_manual(values = income_colors) +
  labs(title = wrap("In all four regions, upper-income states had higher median robbery rates"), x = "Census region (income halves set within region and year)",
       y = "Robberies per 100,000", caption = paste(src, "1,550 state-years, 1995-2025.")) + theme_project, "q08_income_within_region")

# Sub-question 6
c6 <- d |> group_by(state) |> arrange(year, .by_group = TRUE) |>
  mutate(du = unemployment_rate - lag(unemployment_rate), dr = robbery_rate - lag(robbery_rate)) |> ungroup() |> filter(!is.na(dr)) |>
  mutate(mark = factor(ifelse(year %in% c(2009, 2020), as.character(year), "Other years"), c("Other years", "2009", "2020")))
save_fig(ggplot(c6, aes(du, dr, color = mark, shape = mark)) + geom_hline(yintercept = 0, color = "#888888") + geom_vline(xintercept = 0, color = "#888888") +
  geom_point(size = 1.5, alpha = 0.75) + scale_color_manual(values = c("Other years" = "#AAAAAA", "2009" = "#0072B2", "2020" = "#D55E00")) +
  scale_shape_manual(values = c("Other years" = 16, "2009" = 17, "2020" = 15)) +
  labs(title = wrap("Yearly changes in unemployment and robbery show almost no link (correlation -0.07)"), x = "Change in unemployment rate from year before (points)",
       y = "Change in robberies per 100,000", caption = paste(src, "1,500 state-year changes, 1996-2025.")) + theme_project, "q06_yearly_changes")

# Sub-question 11
labs4 <- c(population = "Population", unemployment_rate = "Unemployment rate", poverty_rate = "Poverty rate", income_pct_us = "Relative income")
e <- d |> select(year, robbery_rate, all_of(names(labs4))) |> pivot_longer(all_of(names(labs4))) |>
  group_by(name, year) |> summarise(r = cor(value, robbery_rate), .groups = "drop") |> mutate(name = factor(labs4[name], labs4))
save_fig(ggplot(e, aes(year, r, color = name, linetype = name)) + geom_hline(yintercept = 0, color = "#888888") + geom_line(linewidth = 0.9) +
  scale_color_manual(values = factor_colors) + scale_linetype_manual(values = factor_lines) +
  labs(title = wrap("Unemployment's link with robbery grew most: 0.28 to 0.56 (first vs. last 5 years)"), x = "Year",
       y = "Correlation with robbery rate, across states", caption = paste(src, "50 states in each year; 1,550 state-years.")) + theme_project, "q11_correlation_by_year")

# Correlation matrix
labels <- c(year = "Year", population = "Population", robberies = "Robberies", robbery_rate = "Robbery rate", unemployment_rate = "Unemployment rate",
  poverty_rate = "Poverty rate", median_income = "Median income ($)", income_pct_us = "Relative income", fbi_note = "FBI note (0/1)",
  year_2021 = "Year 2021 (0/1)", above_median = "Above median (0/1)", next_robbery_rate = "Next year's rate", next_above_median = "Next year above (0/1)")
m <- cor(d[names(labels)], use = "pairwise.complete.obs")
dimnames(m) <- list(labels, labels)
write.csv(round(m, 3), "output/tables/correlation_matrix.csv")
h <- as.data.frame(as.table(m))
save_fig(ggplot(h, aes(Var1, factor(Var2, rev(labels)), fill = Freq)) + geom_tile(color = "white") +
  geom_text(aes(label = sprintf("%.2f", Freq), color = abs(Freq) > 0.65), size = 2.2) + scale_color_manual(values = c("black", "white"), guide = "none") +
  scale_fill_gradient2(low = "#0072B2", mid = "white", high = "#D55E00", midpoint = 0, limits = c(-1, 1), name = "Correlation") +
  labs(title = wrap("Next year's robbery rate tracks this year's rate far more than any other factor"), x = NULL, y = NULL,
       caption = paste(src, "1,550 state-years (1,500 for next-year variables).")) + theme_project +
  theme(axis.text.x = element_text(angle = 45, hjust = 1), panel.grid = element_blank(), legend.position = "right", legend.title = element_text(size = 8)),
  "correlation_matrix", h = 5.8)

pairs <- which(upper.tri(m) & abs(m) >= 0.2, arr.ind = TRUE)
p <- data.frame(first = rownames(m)[pairs[, 1]], second = colnames(m)[pairs[, 2]], correlation = round(m[pairs], 2))
write.csv(p[order(-abs(p$correlation)), ], "output/tables/correlation_pairs_02.csv", row.names = FALSE)
cat("Pairs at 0.2 or more:", nrow(p), "\n")
