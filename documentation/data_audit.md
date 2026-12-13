# Data audit of the raw files

Made by scripts/02_audit_raw.R. Nothing was fixed or removed. Planned unit: one state in one year (state, year), 50 states, 1995-2025.

# Part A. Column profiles

## FBI estimated crimes (2440 rows, 15 columns)

| column | stored_as | missing_pct | distinct | min | median | mean | max | most_common |
|---|---|---|---|---|---|---|---|---|
| year | numeric | 0 | 47 | 1,979 | 2,002 | 2,002 | 2,025 |  |
| state_abbr | character | 1.8 | 51 |  |  |  |  | NC (48); AK (47); AL (47) |
| state_name | character | 1.6 | 55 |  |  |  |  | Alabama (47); Alaska (47); Arizona (47) |
| population | numeric | 0 | 2363 | 406,000 | 3,873,920 | 10,413,937 | 341,784,857 |  |
| violent_crime | numeric | 0 | 2358 | 322 | 15,344 | 52,546.3 | 1,932,274 |  |
| homicide | numeric | 0 | 913 | 1 | 205.5 | 689.1 | 24,703 |  |
| rape_legacy | numeric | 19 | 1451 | 50 | 1,230.5 | 3,518.8 | 109,062 |  |
| rape_revised | numeric | 72.5 | 628 | 117 | 1,868.5 | 4,277.8 | 140,902 |  |
| robbery | numeric | 0 | 2135 | 41 | 3,754.5 | 16,274.7 | 687,732 |  |
| aggravated_assault | numeric | 0 | 2330 | 213 | 9,657.5 | 31,886.5 | 1,135,607 |  |
| property_crime | numeric | 0 | 2425 | 6,111 | 128,134.5 | 371,099.9 | 12,961,116 |  |
| burglary | numeric | 0 | 2397 | 592 | 26,790.5 | 85,622.3 | 3,795,200 |  |
| larceny | numeric | 0 | 2424 | 4,841 | 89,228.5 | 244,413.2 | 8,142,228 |  |
| motor_vehicle_theft | numeric | 0 | 2324 | 184 | 11,242 | 41,064.6 | 1,661,738 |  |
| caveats | character | 97 | 44 |  |  |  |  | All agencies 1993 and 2005-Present (with (11); The state UCR Program was unable to prov (11); District of Columbia data include report (9) |

## BLS unemployment (rows below the title block) (2652 rows, 10 columns)

| column | stored_as | missing_pct | distinct | min | median | mean | max | most_common |
|---|---|---|---|---|---|---|---|---|
| fips | character | 0 | 54 |  |  |  |  | 01 (50); 02 (50); 037 (50) |
| area | character | 0.1 | 53 |  |  |  |  | Alabama (50); Alaska (50); Arizona (50) |
| year | character | 0.1 | 50 |  |  |  |  | 1976 (53); 1977 (53); 1978 (53) |
| civ_population | character | 0.1 | 2649 | 239,917 | 2,973,223 | 4,309,914 | 31,763,371 |  |
| labor_force | character | 0.1 | 2648 | 164,450 | 1,905,910 | 2,776,303 | 19,823,761 |  |
| participation_pct | character | 0.1 | 219 | 51.5 | 65.6 | 65.4 | 75.4 |  |
| employment | character | 0.1 | 2647 | 151,844 | 1,773,614 | 2,608,554 | 18,738,481 |  |
| employment_pct | character | 0.1 | 239 | 42.9 | 61.7 | 61.6 | 73 |  |
| unemployment_level | character | 0.1 | 2639 | 5,743 | 103,849.5 | 167,748.7 | 2,267,408 |  |
| unemployment_rate | character | 0.1 | 119 | 1.8 | 5.4 | 5.8 | 17.1 |  |

## Census poverty (1716 rows, 8 columns)

| column | stored_as | missing_pct | distinct | min | median | mean | max | most_common |
|---|---|---|---|---|---|---|---|---|
| Year | character | 0 | 33 | 1,989 | 2,009 | 2,008.8 | 2,025 |  |
| ID | character | 0 | 52 | 0 | 28,500 | 28,403.8 | 56,000 |  |
| Name | character | 0 | 52 |  |  |  |  | Alabama (33); Alaska (33); Arizona (33) |
| Poverty Universe | character | 0 | 1457 |  |  |  |  | -- (260); 1,007,029 (1); 1,007,722 (1) |
| Number in Poverty | character | 0 | 1715 | 48,149 | 543,430 | 1,528,504 | 48,810,868 |  |
| 90% Confidence Interval...6 | character | 0 | 1716 |  |  |  |  | 1,002,773 to 1,043,901 (1); 1,005,630 to 1,042,020 (1); 1,012,522 to 1,161,714 (1) |
| Percent in Poverty | character | 0 | 160 | 5.6 | 12.4 | 13 | 24.6 |  |
| 90% Confidence Interval...8 | character | 0 | 1023 |  |  |  |  | 15.5 to 16.1 (10); 13.5 to 13.9 (8); 9.9 to 10.9 (8) |

## Census median household income (1716 rows, 5 columns)

| column | stored_as | missing_pct | distinct | min | median | mean | max | most_common |
|---|---|---|---|---|---|---|---|---|
| Year | character | 0 | 33 | 1,989 | 2,009 | 2,008.8 | 2,025 |  |
| ID | character | 0 | 52 | 0 | 28,500 | 28,403.8 | 56,000 |  |
| Name | character | 0 | 52 |  |  |  |  | Alabama (33); Alaska (33); Arizona (33) |
| Median Household Income* | character | 0 | 1692 | 19,874 | 48,685 | 52,114.2 | 112,098 |  |
| 90% Confidence Interval | character | 0 | 1716 |  |  |  |  | 100,688 to 108,598 (1); 101,251 to 102,675 (1); 101,488 to 104,182 (1) |

# Part B. Problems found

## 1. State names with a footnote number or other suffix attached (Florida3 and North Dakota3 are the 2025 rows for those states) — 8 rows

| year | state_name | population | robbery | caveats |
|---|---|---|---|---|
| 2025 | Florida3 | 23462518 | 8574 |  |
| 2025 | North Dakota3 | 799358 | 148 | 3 Limited data for 2025 were available for Florida and North Dakota. |
| 2021 | United States Total | 332031554 | 217550 |  |

## 2. FBI rows that are national totals (no state name) — 38 rows

| year | state_abbr | state_name | robbery |
|---|---|---|---|
| 1979 |  |  | 480700 |
| 1980 |  |  | 565840 |
| 1981 |  |  | 592910 |

## 3. FBI rows for areas outside the 50 states — 54 rows

| year | state_name | robbery |
|---|---|---|
| 1979 | District of Columbia | 6920 |
| 1980 | District of Columbia | 8897 |
| 1981 | District of Columbia | 10399 |

## 4. FBI rows before 1995 (outside the study period) — 832 rows

| year | state_name | robbery |
|---|---|---|
| 1979 |  | 480700 |
| 1979 | Alaska | 445 |
| 1979 | Alabama | 4127 |

## 5. State-years with no exact name match in the FBI file, 1995-2025 (caused by problem 1) — 2 rows

| state_name | year |
|---|---|
| Florida | 2025 |
| North Dakota | 2025 |

## 6. Duplicated state and year: FBI — 0 rows

## 7. Duplicated state and year: BLS — 0 rows

## 8. Duplicated state and year: Census poverty — 0 rows

## 9. Duplicated state and year: Census income — 0 rows

## 10. Study rows with an FBI caveat note — 59 rows

| year | state_name | robbery | note |
|---|---|---|---|
| 1995 | Illinois | 39139 | The state UCR Program was unable to provide 1985-2013 forcible rape figures in accordance with national UCR Pr... |
| 1996 | Florida | 41643 | The state UCR Program was unable to provide complete 1996 offense figures in accordance with UCR guidelines.  ... |
| 1996 | Illinois | 33106 | The state UCR Program was unable to provide 1985-2013 forcible rape figures in accordance with national UCR Pr... |

## 11. Study rows with zero or negative robbery or population — 0 rows

## 12. Robbery rate changed by more than 40% from the year before (check, not necessarily wrong) — 16 rows

| year | state_name | previous | rate | change_pct |
|---|---|---|---|---|
| 2000 | Vermont | 10.9 | 19.2 | 75.5 |
| 2000 | New Hampshire | 21.4 | 36.7 | 71.3 |
| 2017 | Wyoming | 10.1 | 16.9 | 67.8 |

## 13. Population changed by more than 5% in one year — 8 rows

| year | state_name | population | change_pct |
|---|---|---|---|
| 2000 | Nevada | 1998257 | 10.4 |
| 2000 | Arizona | 5130632 | 7.4 |
| 2000 | Colorado | 4301261 | 6 |

## 14. Violent crime total does not equal its four parts (using the older rape count where present) — 202 rows

| year | state_name | violent_crime | parts |
|---|---|---|---|
| 1997 | Washington | 24724 | 24727 |
| 2012 | Rhode Island | 2657 | 2647 |
| 2013 | Alaska | 4709 | 4441 |

## 15. BLS rows for areas that are not one of the 50 states — 150 rows

| fips | area | year | unemployment_rate |
|---|---|---|---|
| 037 | Los Angeles County | 1976 | 8.9 |
| 11 | District of Columbia | 1976 | 8.6999999999999993 |
| 51000 | New York city | 1976 | 11.1 |

## 16. BLS footnote or blank rows below the data — 2 rows

| text |
|---|
|  |
| (1) Annual estimates for 2025 are 11-month averages that exclude October. Data for October 2025 were |

## 17. BLS numbers stored as text: year carries a footnote mark — 50 rows

| area | year | unemployment_rate |
|---|---|---|
| Alabama | 2025(1) | 2.9 |
| Alaska | 2025(1) | 4.7 |
| Arizona | 2025(1) | 4.3 |

## 18. BLS unemployment rate outside 0 to 100 — 0 rows

Interval format in the Poverty file, first value: `11.7 to 11.9`

## 19. Poverty: estimate missing or not a number — 0 rows

## 20. Poverty: estimate outside its own 90% interval — 0 rows

## 21. Poverty: national rows — 33 rows

| Year | Name | v |
|---|---|---|
| 2025 | United States | 11.8 |
| 2024 | United States | 12.1 |
| 2023 | United States | 12.5 |

## 22. Poverty: District of Columbia rows — 33 rows

| Year | Name | v |
|---|---|---|
| 2025 | District of Columbia | 15.8 |
| 2024 | District of Columbia | 16.4 |
| 2023 | District of Columbia | 15.2 |

## 23. Poverty: years before 1995 — 104 rows

| Year | Name | v |
|---|---|---|
| 1993 | United States | 15.1 |
| 1993 | Alabama | 18.8 |
| 1993 | Alaska | 11.2 |

Interval format in the Income file, first value: `84,565 to 84,995`

## 24. Income: estimate missing or not a number — 0 rows

## 25. Income: estimate outside its own 90% interval — 0 rows

## 26. Income: national rows — 33 rows

| Year | Name | v |
|---|---|---|
| 2025 | United States | 84,780 |
| 2024 | United States | 81,604 |
| 2023 | United States | 77,719 |

## 27. Income: District of Columbia rows — 33 rows

| Year | Name | v |
|---|---|---|
| 2025 | District of Columbia | 112,098 |
| 2024 | District of Columbia | 109,289 |
| 2023 | District of Columbia | 104,643 |

## 28. Income: years before 1995 — 104 rows

| Year | Name | v |
|---|---|---|
| 1993 | United States | 31,241 |
| 1993 | Alabama | 25,907 |
| 1993 | Alaska | 39,431 |

## 29. State-years with no BLS row, 1995-2025 — 0 rows

## 30. State-years with no Census poverty row, 1995-2025 — 0 rows

## 31. State-years with no Census income row, 1995-2025 — 0 rows

# Part C. Columns without a publisher definition

See documentation/data_dictionary.md for every column marked UNDOCUMENTED.

# Other cautions

- Household income is in current dollars, not adjusted for inflation.
- The Census Bureau changed its survey basis in 2005, which reduces comparability across that year.
- BLS 2025 averages cover 11 months (October missing).
