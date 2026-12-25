# AIS~Instruction, FWN-2026-1222:
#
# We downloaded raw file `data-raw/20261222_texaslmi_qcew.xlsx` and converted
# it into monthly and quarterly datasets in `data/`. The resulting files are:
#   * texaslmi_qcew_month_employment
#   * texaslmi_qcew_quarter_establishmentswages
#
# Instructions:
# 1. Read `data-raw/20261222_texaslmi_qcew.xlsx`.
# 2. Employment is at the monthly level in the Month 1, Month 2, and Month 3
#    columns; establishment and firm counts, average employment, average
#    weekly wage, and total wages are quarterly.
# 3. Create separate monthly and quarterly datasets. In the monthly dataset,
#    add an integer month-of-year variable and a calendar month name.
# 4. Keep the implementation and all steps in this script.
# 5. Document both files in R/data.R with Roxygen-style documentation based
#    on the sourcing and origin findings in data-raw/README.md.
# 
# AIS~Instruction, FWN-2026-1222, 2026-12-22 07:30:34:
# 
# - in the dataset description, you did not add the url where original data was found, also add in information on where each of the variable you believe comes from are they all qcew, or from other sources aggregated together by texas LMI
# - It looks like the total row is very similar to the private row, if not completely identical, in the data cleaning process, keep just ownership for "total" and do not separately track for "prviate", since it is all private anyway, add this to the data cleaning process. Clarify this in the documentations fully as well. 
# - `hierarchical_ordering` seems to contain no useful information, perhaps it should be deleted; we can also delete the ownership column since we are keeping all.
# - explain establish vs firm in documentation.
# - Get more documentation detail, how do they figure out what `month_employment` is, what is the survey or data collection procedure that allows QCEW to report monthly employment. Similar, for wages, and firm and establishment counts, provide the details on how these data were collected and aggregated.
# 
# Keep these instructions in this file.

# Texas LMI QCEW Harris County child care dataset generation
# Required packages
# Primary source: https://texaslmi.com/LMIbyCategory/QCEW
# Texas LMI homepage: https://texaslmi.com/
# NAICS 624410 reference:
# https://www.census.gov/naics/?input=624410&year=2022&details=624410
# Required packages
library(readxl)
library(dplyr)
library(tidyr)

# Locate the project root whether this script is run from the workspace root or
# directly with Rscript from another working directory.
current_dir <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)
candidate_roots <- c(
  current_dir,
  normalizePath(file.path(current_dir, ".."), winslash = "/", mustWork = FALSE)
)
project_root <- Filter(function(path) {
  file.exists(file.path(path, "data-raw", "20261222_texaslmi_qcew.xlsx"))
}, candidate_roots)[1]
if (is.na(project_root)) {
  stop("Could not locate the HCER project root containing data-raw/20261222_texaslmi_qcew.xlsx")
}

# The workbook declares an incomplete used range. Importing A1:Q293 explicitly
# ensures that all 292 data rows and 17 columns are read.
source_file <- file.path(project_root, "data-raw", "20261222_texaslmi_qcew.xlsx")
qcew_raw <- read_excel(
  source_file,
  sheet = "QCEW Report",
  range = "A1:Q293",
  col_types = "guess"
)

expected_columns <- c(
  "Year", "Period", "Area", "Area Number", "Ownership", "Industry Code",
  "Industry", "Level", "Establishments", "Firms", "Average Employment",
  "Average Weekly Wage", "Total Wages", "Month 1 Employment",
  "Month 2 Employment", "Month 3 Employment", "Hierarchical Ordering"
)

stopifnot(
  nrow(qcew_raw) == 292,
  ncol(qcew_raw) == 17,
  identical(names(qcew_raw), expected_columns)
)

# Text fields must remain text, especially Area Number and Industry Code with
# leading zeroes. Period is also kept as two-character text.
qcew_raw <- qcew_raw %>%
  mutate(
    Year = as.character(Year),
    Period = sprintf("%02d", suppressWarnings(as.integer(Period))),
    `Area Number` = as.character(`Area Number`),
    `Industry Code` = as.character(`Industry Code`)
  )

stopifnot(
  all(qcew_raw$Ownership %in% c("Private", "Total All")),
  all(table(qcew_raw$Ownership) == 146),
  all(!is.na(qcew_raw$Year)),
  all(!is.na(qcew_raw$Period)),
  all(!is.na(qcew_raw$Ownership)),
  all(qcew_raw$Period %in% c("01", "02", "03", "04"))
)

# The raw workbook includes overlapping "Private" and "Total All" rows.
# "Total All" is an all-ownership aggregate and includes private employers.
# For the child care series, keep only the "Total All" ownership rows rather
# than retaining a duplicate "Private" series that would overlap in coverage.
# Ownership and the Texas LMI hierarchical display/sort field are omitted
# from the final datasets because they add no useful information after
# this filter.
qcew_raw <- qcew_raw %>%
  filter(Ownership == "Total All")

# Derive a numeric quarter and quarter-start month for date mapping.
qcew_clean <- qcew_raw %>%
  mutate(
    quarter_number = as.integer(Period),
    quarter_start_month = 3L * quarter_number - 2L
  )

# Quarterly file: establishments, firms, wages, and average employment are
# reported at the quarterly level. The retained ownership is "Total All".
# "Ownership" and "Hierarchical Ordering" are omitted from the final dataset.
texaslmi_qcew_quarter_establishmentswages <- qcew_clean %>%
  transmute(
    year = Year,
    period = Period,
    quarter_number = quarter_number,
    area = Area,
    area_number = `Area Number`,
    industry_code = `Industry Code`,
    industry = Industry,
    level = Level,
    establishments = Establishments,
    firms = Firms,
    average_employment = `Average Employment`,
    workers_per_establishment =
      ifelse(Establishments > 0,
             `Average Employment` / Establishments,
             NA_real_),
    average_weekly_wage = `Average Weekly Wage`,
    total_wages = `Total Wages`
  )

stopifnot(
  nrow(texaslmi_qcew_quarter_establishmentswages) == 146,
  nrow(distinct(
    texaslmi_qcew_quarter_establishmentswages,
    year, period
  )) == 146,
  all(is.finite(
    texaslmi_qcew_quarter_establishmentswages$workers_per_establishment
  )),
  all(texaslmi_qcew_quarter_establishmentswages$workers_per_establishment >= 0),
  identical(
    texaslmi_qcew_quarter_establishmentswages$workers_per_establishment,
    texaslmi_qcew_quarter_establishmentswages$average_employment /
      texaslmi_qcew_quarter_establishmentswages$establishments
  )
)

# Monthly file: pivot the three month-specific employment columns to one row
# per month. Each quarter maps to the following month sequence:
# Q1 -> January-March, Q2 -> April-June, Q3 -> July-September,
# Q4 -> October-December.
texaslmi_qcew_month_employment <- qcew_clean %>%
  select(
    year = Year,
    period = Period,
    quarter_number = quarter_number,
    quarter_start_month = quarter_start_month,
    area = Area,
    area_number = `Area Number`,
    industry_code = `Industry Code`,
    industry = Industry,
    level = Level,
    `1` = `Month 1 Employment`,
    `2` = `Month 2 Employment`,
    `3` = `Month 3 Employment`
  ) %>%
  pivot_longer(
    cols = c(`1`, `2`, `3`),
    names_to = "month_in_quarter",
    values_to = "month_employment"
  ) %>%
  mutate(
    month_in_quarter = as.integer(month_in_quarter),
    month_of_year = quarter_start_month + month_in_quarter - 1L,
    calendar_month_name = month.name[month_of_year]
  ) %>%
  select(
    year, period, quarter_number, month_of_year, calendar_month_name,
    month_in_quarter, area, area_number, industry_code, industry,
    level, month_employment
  )

stopifnot(
  nrow(texaslmi_qcew_month_employment) == 438,
  nrow(distinct(
    texaslmi_qcew_month_employment,
    year, month_of_year
  )) == 438,
  all(texaslmi_qcew_month_employment$month_of_year >= 1),
  all(texaslmi_qcew_month_employment$month_of_year <= 12),
  all(!is.na(texaslmi_qcew_month_employment$calendar_month_name)),
  all(!is.na(texaslmi_qcew_month_employment$month_employment))
)

# Write the data objects with the exact requested names.
data_dir <- file.path(project_root, "data")
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE)

save(
  texaslmi_qcew_quarter_establishmentswages,
  file = file.path(data_dir, "texaslmi_qcew_quarter_establishmentswages.rda"),
  compress = "xz"
)
save(
  texaslmi_qcew_month_employment,
  file = file.path(data_dir, "texaslmi_qcew_month_employment.rda"),
  compress = "xz"
)
# 