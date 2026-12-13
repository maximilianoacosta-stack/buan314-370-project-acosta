# Data dictionary for the raw files

Covers every column as downloaded. The codebook for the cleaned data is a separate file, written after cleaning. UNDOCUMENTED means I have not found a publisher definition. [1] to [5] point to the sources at the bottom.

## estimated_crimes_1979_2025.csv (FBI; an Excel workbook despite its name)
| Column | Meaning | Source | Used |
|---|---|---|---|
| year | Calendar year | UNDOCUMENTED (read from column name) | Yes |
| state_abbr | State abbreviation; blank on national rows | UNDOCUMENTED (observed in file) | No |
| state_name | State name; blank on national rows | UNDOCUMENTED (observed in file) | Yes |
| population | Population used with the crime counts | FBI Crime in the United States tables describe population as Census Bureau estimates as of July 1 (2000 is the census count; 2006-2009 adjusted); the download has no column note, so applying this to it is an assumption (https://ucr.fbi.gov/crime-in-the-u.s/2011/crime-in-the-u.s.-2011/data-decs/table-1-data-declaration) | Yes |
| violent_crime | Murder and nonnegligent manslaughter, rape, robbery and aggravated assault | [2] | No |
| homicide | Murder: "the willful (nonnegligent) killing of one human being by another" | [1] | No |
| rape_legacy | Rape under the older definition; the difference between the two is UNDOCUMENTED here | [2] | No |
| rape_revised | Rape under the revised definition; filled only for 2013-2016 among rows with a legacy value | UNDOCUMENTED (observed in file) | No |
| robbery | Offenses of "taking or attempting to take anything of value" by force, threat or fear | [1] | Yes |
| aggravated_assault | "Unlawful attack by one person upon another", usually with a weapon or likely to cause serious harm | [1] | No |
| property_crime | Group total of property offenses | UNDOCUMENTED (components not defined in sources checked) | No |
| burglary | "The unlawful entry of a structure to commit a felony or a theft" | [1] | No |
| larceny | "The unlawful taking, carrying, leading, or riding away of property" | [1] | No |
| motor_vehicle_theft | "The theft or attempted theft of a motor vehicle" | [1] | No |
| caveats | Publisher's note on how a state-year was estimated or is incomplete | Text inside the file | Yes |

## staadata (BLS annual averages, inside staadata.zip)
| Column | Meaning | Source | Used |
|---|---|---|---|
| FIPS Code | Area code | UNDOCUMENTED (read from column name) | No |
| State and area | State or selected sub-state area | File title | Yes |
| Year | Calendar year; "(1)" marks 2025, an 11-month average without October | File footnote | Yes |
| Civilian non-institutional population | People 16 and older not on active military duty or in institutions | [3] | No |
| Labor force total | Employed plus unemployed | [3] | No |
| Labor force, percent of population | Labor force participation rate | [3] | No |
| Employment total | People employed | [3] | No |
| Employment, percent of population | Employment-population ratio | [3] | No |
| Unemployment level | People without a job, available and actively looking, or on temporary layoff | [3] | No |
| Unemployment rate | Unemployed as a percent of the labor force | [3] | Yes |

## saipe_poverty.csv (Census)
| Column | Meaning | Source | Used |
|---|---|---|---|
| Year | Estimate year | UNDOCUMENTED (read from column name) | Yes |
| ID | Area identifier (00000 is the United States) | UNDOCUMENTED (observed in file) | No |
| Name | Area name | UNDOCUMENTED (observed in file) | Yes |
| Poverty Universe | All ages in the group for which poverty is determined | [4] | No |
| Number in Poverty | "All ages in Poverty, Count Estimate" | [4] | No |
| 90% Confidence Interval (after the count) | Lower and upper bounds for the count | [4] | No |
| Percent in Poverty | "All ages in Poverty, Rate Estimate" | [4] | Yes |
| 90% Confidence Interval (after the percent) | Lower and upper bounds for the rate | [4] | No |

## SAIPE_12-12-2026.csv (Census)
| Column | Meaning | Source | Used |
|---|---|---|---|
| Year, ID, Name | Same as above | Same as above | Year and Name |
| Median Household Income* | "Median Household Income Estimate", in dollars not adjusted for inflation | [4] | Yes |
| 90% Confidence Interval | Lower and upper bounds for median income | [4] | No |

SAIPE figures are model-based estimates; estimates before 2005 rest on a different survey [5].

## Sources
1. FBI offense definitions: https://ucr.fbi.gov/crime-in-the-u.s/2014/crime-in-the-u.s.-2014/resource-pages/offense-definitions.pdf
2. FBI violent crime: https://ucr.fbi.gov/crime-in-the-u.s/2019/crime-in-the-u.s.-2019/topic-pages/violent-crime.pdf/at_download/file
3. BLS labor force definitions: https://www.bls.gov/cps/definitions.htm
4. Census SAIPE variable list: https://api.census.gov/data/timeseries/poverty/saipe/variables.html
5. Census 2005 method change: https://www.census.gov/programs-surveys/saipe/technical-documentation/methodology/estimation-changes/2005-change.html
