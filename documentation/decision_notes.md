# Why I made these choices

*Draft written with the assistant. I will rewrite it in my own words and remove anything I cannot explain.*

**I never edit the raw files.** The files in data/raw stay exactly as I downloaded them. All changes happen in scripts, so anyone can see what changed and rerun it from the original data.

**I study only robbery.** The FBI file includes murder, assault, burglary and other crimes. My question is about robbery, so those columns are left out of the cleaned data. They remain in the raw file.

**I use a rate, not a count.** States differ a lot in size, so I compare robberies per 100,000 residents.

**I look at 50 states from 1995 to 2025, one row per state per year.** This matches my problem statements, and all three publishers cover these years.

**I changed my yes/no target.** I first wanted to predict whether a state's robbery rate would increase. The strongest correlation was only 0.12, below the course minimum of 0.2. I now predict whether a state will be above the national median the following year.

**I treat results as associations.** These data can show what moves together, not what causes robbery.

**I compare income with the U.S. median of the same year.** Dollar amounts from 1995 and 2025 cannot be compared directly because of inflation. A percent of that year's national median can.

**I kept unusual rows and flagged them.** Rows with FBI notes and large one-year changes are published figures, and I have no evidence they are wrong. 2021 has its own flag because the FBI changed reporting systems.

**I left the 2025 rows out when fitting the models.** Each model predicts the following year, and there is no following year for 2025 yet, so those 50 rows have no outcome to learn from. They stay in the data, and I use the 2025 values of California, Texas and Ohio to predict 2026.
