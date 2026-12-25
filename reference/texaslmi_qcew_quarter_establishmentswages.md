# Quarterly Texas LMI QCEW Data for Harris County Child Care

Quarterly Harris County QCEW observations for NAICS 624410, "Child Care
Services," from the Texas Labor Market Information (Texas LMI) QCEW
report. Each row is one quarter. The source workbook contains 292 rows
covering 1990 Q1 through 2026 Q2 across two overlapping ownership
selections; this cleaned dataset retains only the 146 "Total All" rows.

Establishments and firms are employer counts; average employment and
monthly employment measures describe covered jobs, average weekly wage
is a wage measure, and total wages is the quarterly wage total. These
measures do not measure child-care capacity, enrollment, utilization,
prices, quality, or the number of children served. QCEW does not capture
every informal or self-employed provider or worker.

## Format

A data frame with 146 rows and 14 variables:

- year:

  Calendar year, stored as text.

- period:

  Quarter code, stored as text: "01" through "04".

- quarter_number:

  Integer quarter number, 1 through 4.

- area:

  Texas LMI area name; Harris in all rows.

- area_number:

  Texas LMI area identifier, stored as text.

- industry_code:

  NAICS code, stored as text: "624410".

- industry:

  Industry title: "Child Care Services".

- level:

  NAICS detail level, stored as text.

- establishments:

  Quarterly number of employer establishments.

- firms:

  Quarterly number of firms.

- average_employment:

  Average employment across the quarter.

- workers_per_establishment:

  Derived average covered jobs per employer establishment, calculated as
  `average_employment / establishments`. This is a ratio of quarterly
  administrative averages, not a count of unique workers at a specific
  worksite, a child-to-worker ratio, or a measure of direct-care
  staffing.

- average_weekly_wage:

  Average weekly wage per average covered job, in dollars per week. QCEW
  computes this as quarterly total wages divided by average employment
  and 13 weeks. This is not an hourly wage; QCEW does not provide hours
  worked for this series. The workbook reports this measure in whole
  dollars.

- total_wages:

  Employer-reported wages paid to covered workers during the quarter,
  aggregated across the selected area and industry, in dollars.

## Source

Texas Labor Market Information (Texas LMI) QCEW report:
<https://texaslmi.com/LMIbyCategory/QCEW>. Downloaded as
`data-raw/20261222_texaslmi_qcew.xlsx` on 2026-12-22. The workbook is a
Harris County, NAICS 624410, child care services report. Its values are
snapshot observations and may be revised by Texas LMI.

Variable provenance:

- year, period:

  Directly from the QCEW workbook's Year and Period fields.

- quarter_number:

  Derived from Period; 01-04 becomes 1-4.

- area, area_number:

  Directly from the QCEW workbook's Harris County area fields.

- industry_code, industry, level:

  Directly from the QCEW workbook's NAICS 624410 selection metadata. The
  NAICS definition is documented at
  <https://www.census.gov/naics/?input=624410&year=2022&details=624410>.

- establishments, firms, average_employment, average_weekly_wage,
  total_wages:

  Directly from the corresponding QCEW workbook fields. They are not
  combined with OEWS, LAUS, CES, projections, staffing patterns, or any
  other Texas LMI product. QCEW does not report hours worked in this
  table; hourly wages cannot be inferred without an hours measure for
  the same covered jobs.

- workers_per_establishment:

  Derived locally from `average_employment / establishments`. It is
  calculated only for positive establishment counts; no separate source
  measure is used.

## Details

The source workbook also reports a "Private" series. "Private" and
"Total All" overlap in coverage because "Total All" is an all-ownership
aggregate that includes private employers. The cleaned dataset keeps
only "Total All" and omits "Private" so the same child care industry
coverage is not duplicated. "Private" and "Total All" may have different
values in individual observations, but they are not retained as two
additive groups. The final datasets therefore have no ownership
variable, and `hierarchical_ordering` is excluded because it is a Texas
LMI display/sort field with no employment or wage interpretation.

QCEW collection and aggregation:

- establishments:

  An establishment is a single physical worksite or economic unit at a
  particular location. State unemployment-insurance programs collect
  employer reports showing establishment units, and BLS/Texas compile
  those records for county and industry tabulations. This variable is
  not the same as the number of firms.

- firms:

  A firm is the legal or business entity that can own or operate one or
  more establishments. One firm may therefore contribute several
  establishments to the establishment count.

- month_employment:

  For each month, covered employers report employment for the pay period
  that includes the 12th of the month. The state unemployment-insurance
  system provides the establishment reports to QCEW, which assigns
  establishments to county and NAICS industry and sums qualifying
  employer reports. This is a point-in-time employment count, not an
  annual total or person-count across the whole quarter.

- average_employment:

  The quarterly average of the three reported monthly employment counts:
  (Month 1 + Month 2 + Month 3) / 3.

- average_weekly_wage:

  The QCEW weekly wage measure is calculated as
  `total_wages / average_employment / 13`. It describes weekly wages per
  average covered job, not hourly pay or a worker's exact weekly
  earnings. The 13-week divisor is the QCEW quarterly convention. No
  average weekly hours variable is present, so an hourly wage cannot be
  calculated from this dataset alone. The Texas LMI workbook displays
  the weekly wage in whole dollars; recomputing total wages from that
  rounded value will not necessarily reproduce the reported total.

- total_wages:

  Employer-reported wages paid to covered workers during the quarter,
  summed for the area and industry from unemployment- insurance records.
  This is a quarterly aggregate, not an average employee's wage or a
  payroll-cost measure.

## References

Texas LMI QCEW: <https://texaslmi.com/LMIbyCategory/QCEW>. Texas LMI
homepage: <https://texaslmi.com/>. U.S. Bureau of Labor Statistics QCEW
overview: <https://www.bls.gov/cew/overview.htm>. 2022 NAICS 624410:
<https://www.census.gov/naics/?input=624410&year=2022&details=624410>.
2022 NAICS Manual:
<https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf>.

## Examples

``` r
head(texaslmi_qcew_quarter_establishmentswages)
#> # A tibble: 6 × 14
#>   year  period quarter_number area   area_number industry_code industry    level
#>   <chr> <chr>           <int> <chr>  <chr>       <chr>         <chr>       <chr>
#> 1 1990  02                  2 Harris 000201      624410        Child Care… 6    
#> 2 1991  01                  1 Harris 000201      624410        Child Care… 6    
#> 3 1992  01                  1 Harris 000201      624410        Child Care… 6    
#> 4 1992  02                  2 Harris 000201      624410        Child Care… 6    
#> 5 1993  03                  3 Harris 000201      624410        Child Care… 6    
#> 6 1994  01                  1 Harris 000201      624410        Child Care… 6    
#> # ℹ 6 more variables: establishments <dbl>, firms <dbl>,
#> #   average_employment <dbl>, workers_per_establishment <dbl>,
#> #   average_weekly_wage <dbl>, total_wages <dbl>
```
