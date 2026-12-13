# Why I made these choices

*Draft written with the assistant. I will rewrite it in my own words and remove anything I cannot explain.*

**I never edit the raw files.** The files in data/raw stay exactly as I downloaded them. All changes happen in scripts, so anyone can see what changed and rerun it from the original data.

**I study only robbery.** The FBI file includes murder, assault, burglary and other crimes. My question is about robbery, so those columns are left out of the cleaned data. They remain in the raw file.

**I use a rate, not a count.** States differ a lot in size, so I compare robberies per 100,000 residents.

**I look at 50 states from 1995 to 2025, one row per state per year.** This matches my problem statements, and all three publishers cover these years.

**I changed my yes/no target.** I first wanted to predict whether a state's robbery rate would increase. The strongest correlation was only 0.12, below the course minimum of 0.2. I now predict whether a state will be above the national median the following year.

**I treat results as associations.** These data can show what moves together, not what causes robbery.
