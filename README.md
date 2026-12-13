# Robbery rates across U.S. states, 1995-2025

Maximiliano Acosta · BUAN 314 course project · University of San Diego

Looking at why some states have more robberies than others, and whether that changed as robbery dropped from 1995 to 2025.

**Status:** analysis, static report and interactive report complete.

## Research question
How are differences in state robbery rates related to population size, unemployment, poverty, and household income, and how have these relationships changed as robbery rates declined between 1995 and 2025?

## Problem statements
**Descriptive (what happened).** A national criminal justice policy analyst needs to see how robbery rates (measured in robberies per 100,000 residents) differed across the 50 U.S. states, by population, unemployment, poverty, and household income, from 1995 to 2025, with one row representing one state in one year, in order to identify geographic patterns and understand changes in robbery rates over time.

**Predictive (what could happen).** Once a year's data are published, the analyst wants to estimate, for each state, the robbery rate (per 100,000 residents) and whether the state's robbery rate will be above the national median in the following year, in order to identify states likely to have higher robbery rates and prioritize further analysis.

**Prescriptive (what should be done).** The analyst must decide which states should receive additional crime prevention resources in order to reduce robberies per 100,000 residents, without exceeding the available criminal justice and public safety budget.

The viability scorecard is in [documentation/proposal.md](documentation/proposal.md).

## Links
- Static report (PDF): [report/buan314-370-report-acosta.pdf](report/buan314-370-report-acosta.pdf)
- Interactive report: https://maximilianoacosta-stack.github.io/buan314-370-project-acosta/
- Postmortem: [documentation/postmortem.md](documentation/postmortem.md)

## Data
| Source | What it gives | Reuse | How to obtain |
|---|---|---|---|
| FBI Crime Data Explorer | Robberies and population | Justice Department site content is public domain unless noted | Downloads page, Summary Reporting System |
| Bureau of Labor Statistics | State unemployment | Public domain | https://www.bls.gov/lau/staadata.zip |
| Census Bureau SAIPE | Poverty and median income | Cite the Census Bureau | SAIPE data tool, table view, download CSV |

The downloaded files are already in `data/raw`, so nothing needs to be fetched. Details and file checksums are in [documentation/data_provenance.md](documentation/data_provenance.md).

## How to run
Tested with R 4.3.3, readr 2.1.5, dplyr 1.1.4, readxl 1.4.3, tidyr 1.3.1 and ggplot2 3.4.4 ([how to restore these versions](documentation/software_versions.txt)). The full run also finished on a Mac with R 4.6 and newer packages. If `08_figures.R` stops with an error about `@`, choose Session > Restart R, run `install.packages(c("S7", "ggplot2", "scales", "gtable"))` and try again.

1. Install R and RStudio.
2. In the R console: `install.packages(c("readr", "dplyr", "readxl", "tidyr", "ggplot2"))`
3. Download this repository and unzip it.
4. Set the working directory to the project folder.
5. Run `source("scripts/00_run_all.R")`. It should take under two minutes.

## Scripts
| Script | What it does |
|---|---|
| `00_run_all.R` | Runs all the others in order |
| `01_viability_screen.R` | First correlation check on the raw data |
| `02_audit_raw.R` | Reports problems in the raw files |
| `03_clean.R` | Builds the processed data and wrangling log |
| `04_validate.R` | Tests the processed data |
| `05_codebook.R` | Writes the codebook |
| `06_explore.R` | Tables for the 12 exploration questions |
| `07_style.R` | Shared figure style and colors |
| `08_figures.R` | Exploration figures and correlation matrix |
| `09_models.R` | Both regression models and their figures |
| `10_report_files.R` | Tables and figures for the LaTeX report |
| `11_export_page_data.R` | Writes the data into the web page |
| `12_number_audit.R` | Checks the report and page numbers against their sources |

## Folders
| Folder | Contents |
|---|---|
| `data/` | Raw downloads and processed data |
| `scripts/` | All code |
| `output/` | Figures and tables |
| `documentation/` | Proposal, logs, codebook, postmortem |
| `report/` | LaTeX source and the PDF |
| `docs/` | The interactive report |

## AI-use statement
I used Claude and Google Gemini on this project to brainstorm and refine ideas, write and troubleshoot R code, download and compile data, draft documentation, build visualizations, draft report text and interpretations, and polish or reword text, including my postmortem answers. I chose the research question and wrote the problem statements, my expectations and my model predictions. To check the assistants' work, I ran the correlation screen on my own computer and got the same numbers. My prompts to Claude are recorded in [documentation/prompt_log.md](documentation/prompt_log.md).
