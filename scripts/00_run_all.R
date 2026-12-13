# Master script: runs every numbered script in order, each in a clean R session.
# Run from the project folder:  source("scripts/00_run_all.R")
scripts <- c("01_viability_screen.R", "02_audit_raw.R", "03_clean.R", "04_validate.R", "05_codebook.R",
             "06_explore.R", "08_figures.R", "09_models.R", "10_report_files.R", "11_export_page_data.R", "12_number_audit.R")
# 07_style.R is not listed: 08 and 09 load it.
if (!dir.exists("data/raw")) stop("Set the working directory to the project folder first.")
rscript <- file.path(R.home("bin"), "Rscript")
started <- Sys.time()
for (i in seq_along(scripts)) {
  cat(sprintf("\n[%d of %d] %s\n", i, length(scripts), scripts[i]))
  status <- system2(rscript, shQuote(file.path("scripts", scripts[i])))
  if (status != 0) stop(scripts[i], " failed. Fix its first error, then run this again.")
  cat("Finished", scripts[i], "\n")
}
cat(sprintf("\nAll %d scripts finished in %.0f seconds.\n", length(scripts), as.numeric(difftime(Sys.time(), started, units = "secs"))))
