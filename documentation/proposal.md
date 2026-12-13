# Project proposal (Milestone 1)

Maximiliano Acosta · BUAN 314 · Draft of December 12, 2026

## Research question
How are differences in state robbery rates related to population size, unemployment, poverty, and household income, and how have these relationships changed as robbery rates declined between 1995 and 2025?

## Problem statements (my wording)

**Descriptive (what happened).** A national criminal justice policy analyst needs to see how robbery rates (measured in robberies per 100,000 residents) differed across the 50 U.S. states, by population, unemployment, poverty, and household income, from 1995 to 2025, with one row representing one state in one year, in order to identify geographic patterns and understand changes in robbery rates over time.

**Predictive (what could happen).** Once a year's data are published, the analyst wants to estimate, for each state, the robbery rate (per 100,000 residents) and whether the state's robbery rate will be above the national median in the following year, in order to identify states likely to have higher robbery rates and prioritize further analysis.

**Prescriptive (what should be done).** The analyst must decide which states should receive additional crime prevention resources in order to reduce robberies per 100,000 residents, without exceeding the available criminal justice and public safety budget.

## Data sources (open each link and confirm before submitting)
| Source | Publisher | Page | Opened by me? |
|---|---|---|---|
| Estimated crimes, Summary Reporting System | FBI | https://cde.ucr.cjis.gov/LATEST/webapp/#/pages/downloads | Yes, December 13, 2026 |
| Local Area Unemployment Statistics, state annual averages | Bureau of Labor Statistics | https://www.bls.gov/lau/rdscnp16.htm | Yes, December 13, 2026 |
| Small Area Income and Poverty Estimates (SAIPE) | U.S. Census Bureau | https://www.census.gov/data-tools/demo/saipe/ | Yes, December 13, 2026 |

## Viability scorecard
Evidence comes from the four downloaded files and scripts/01_viability_screen.R.

| Criterion | Score | Evidence | What would resolve a concern |
|---|---|---|---|
| Access | Pass | All three download free with no account. | |
| License | Pass | DOJ: "Unless otherwise indicated, information on Department of Justice websites is in the public domain" (https://justice.gov/legalpolicies). BLS: material "is in the public domain, except for previously copyrighted photographs and illustrations" (https://www.bls.gov/opub/copyright-information.htm). Census: cite the Bureau as source (https://census.gov/about/policies/citation.html); that page does not state public-domain status. | Confirm the Census reuse terms and that the DOJ notice covers the FBI site. |
| Relevance | Pass | Has robbery counts and population, plus unemployment, poverty and income. | |
| Granularity | Pass | One row is one state in one year. | |
| Size | Pass | After cleaning, 1,550 rows (50 states, 1995-2025); 1,500 have a next-year outcome. The screen before cleaning used 1,548. | |
| Variable mix | Pass | Numeric: year, robbery rate, population, unemployment rate, poverty rate, median income. Categorical: state, region (from R's state.region), above/below national median (two categories). | |
| Correlation | Pass | Next year's rate: 0.99 with this year's rate, 0.41 with population. Above median next year: 0.67 with this year's rate, 0.47 with population. The 0.99 is near 1 because state rates change slowly; it will be disclosed. | |
| Documentation | Concern | Every raw column is listed in data_dictionary.md. Unemployment, poverty, income and robbery are defined by their publishers. The downloaded FBI file has no note on its population column; the FBI's published tables describe their population figures as Census estimates, and applying that to the download is an assumption. Some other unused columns have no definition found. | State the assumption in the codebook and report. |
| Provenance | Pass | Each file comes from the original federal publisher. See data_provenance.md. | |
| Privacy and ethics | Pass | State totals only; no personal information. | |
| Room to grow | Concern | The decision is where to send prevention resources. The data have no prevention spending or evidence that spending lowers robbery. | Find state-level justice or police spending data; needed only for the prescriptive proposal. |

**Recommendation:** go. The decision is mine.

## Changes made after testing
- The first yes/no target, "will the rate increase next year", had a strongest correlation of 0.12, below the 0.2 minimum. It was replaced with "above the national median next year", where the median is taken across the states reporting that year.

## Known cautions
- Poverty and income estimates from 2005 on use a different survey (ACS instead of CPS), which the Census Bureau says reduces comparability between years.
- Income is compared as a percent of the U.S. median of the same year. On this measure its correlation with next year's rate is 0.17, not the -0.27 the screen showed with unadjusted dollars.
- 2025 unemployment averages cover 11 months (October is missing because of the government shutdown).
- These are associations, not causes.
