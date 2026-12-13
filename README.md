# Robbery rates across U.S. states, 1995-2025

Maximiliano Acosta · BUAN 314-370 course project · University of San Diego

Looking at why some states have more robberies than others, and whether that changed as robbery dropped from 1995 to 2025.

**Status:** data cleaned, models fitted and a first version of the static report compiled. A first version of the interactive report is built.

## Research question
How are differences in state robbery rates related to population size, unemployment, poverty, and household income, and how have these relationships changed as robbery rates declined between 1995 and 2025?

The three problem statements and the viability scorecard are in [documentation/proposal.md](documentation/proposal.md).

## Links
- Static report (PDF): [report/buan314-370-report-acosta.pdf](report/buan314-370-report-acosta.pdf)
- Interactive report: https://maximilianoacosta-stack.github.io/buan314-370-project-acosta/
- Postmortem: [documentation/postmortem.md](documentation/postmortem.md)

## Data
FBI estimated crimes, BLS state unemployment, and Census SAIPE poverty and income. Downloaded files are in `data/raw`; see [documentation/data_provenance.md](documentation/data_provenance.md) and [documentation/data_dictionary.md](documentation/data_dictionary.md).

## How to run
1. Install R and RStudio.
2. In the R console: `install.packages(c("readr", "dplyr", "readxl", "tidyr", "ggplot2"))`
3. Download this repository and unzip it.
4. Set the working directory to the project folder.
5. Run in this order: `source("scripts/01_viability_screen.R")`, then `02_audit_raw.R`, `03_clean.R`, `04_validate.R`, `05_codebook.R`, `06_explore.R`, `08_figures.R`, `09_models.R`, `10_report_files.R` and `11_export_page_data.R` the same way (`07_style.R` is loaded by `08_figures.R`).

## AI-use statement
I used Claude and Google Gemini on this project to brainstorm and refine ideas, write and troubleshoot R code, download and compile data, draft documentation, build visualizations, draft report text and interpretations, and polish or reword text, including my postmortem answers. I chose the research question and wrote the problem statements, my expectations and my model predictions. To check the assistants' work, I ran the correlation screen on my own computer and got the same numbers. My prompts to Claude are recorded in [documentation/prompt_log.md](documentation/prompt_log.md).
