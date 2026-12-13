# One style and one set of colors for every figure. Loaded by 08_figures.R.
suppressPackageStartupMessages(library(ggplot2))
region_colors <- c(Midwest = "#E69F00", Northeast = "#0072B2", South = "#D55E00", West = "#009E73")
region_shapes <- c(Midwest = 16, Northeast = 17, South = 15, West = 18)
factor_colors <- c("Population" = "#CC79A7", "Unemployment rate" = "#000000", "Poverty rate" = "#56B4E9", "Relative income" = "#777777")
factor_lines  <- c("Population" = "longdash", "Unemployment rate" = "solid", "Poverty rate" = "dotdash", "Relative income" = "dotted")
income_colors <- c("Lower-income half" = "#F0E442", "Upper-income half" = "#7F6BB0")
theme_project <- theme_minimal(base_size = 11) +
  theme(plot.title = element_text(face = "bold", size = 12), plot.title.position = "plot",
        plot.caption = element_text(size = 8, color = "#555555", hjust = 0), plot.caption.position = "plot",
        panel.grid.minor = element_blank(), legend.position = "top", legend.title = element_blank(),
        plot.background = element_rect(fill = "white", color = NA))
wrap <- function(x, w = 68) paste(strwrap(x, w), collapse = "\n")
save_fig <- function(p, name, h = 4.4) {
  ggsave(file.path("output/figures", paste0(name, ".png")), p, width = 6.5, height = h, dpi = 300, bg = "white")
  ggsave(file.path("output/figures", paste0(name, ".pdf")), p, width = 6.5, height = h, device = "pdf")
}
# Same colors for the HTML report
writeLines(c("{", sprintf('  "%s": "%s",', names(c(region_colors, factor_colors)), c(region_colors, factor_colors)),
             sprintf('  "%s": "%s"%s', names(income_colors), income_colors, c(",", "")), "}"), "output/palette.json")
