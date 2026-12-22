# Monthly Texas LMI QCEW Employment Panel for Harris County Child Care

Monthly Harris County QCEW employment observations for NAICS 624410,
"Child Care Services," derived from the Texas LMI quarterly export. Each
source quarter is expanded to the three months represented by the
quarter, producing 438 rows: 146 retained "Total All" quarterly rows
multiplied by three months.

The employment values are covered-employer monthly employment
observations. They do not measure child-care capacity, enrollment,
utilization, prices, quality, or the number of children served, and they
do not capture every informal or self-employed provider or worker.

## Format

A data frame with 438 rows and 12 variables:

- year:

  Calendar year, stored as text.

- period:

  Quarter code, stored as text: "01" through "04".

- quarter_number:

  Integer quarter number, 1 through 4.

- month_of_year:

  Integer calendar month number, 1 through 12.

- calendar_month_name:

  Calendar month name, for example "January".

- month_in_quarter:

  Month position within the quarter, 1 through 3.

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

- month_employment:

  Employment for the represented calendar month.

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

- month_of_year, calendar_month_name, month_in_quarter:

  Derived locally from Period and the source Month 1, Month 2, and Month
  3 columns: Q1 maps to January-March, Q2 to April-June, Q3 to
  July-September, and Q4 to October-December.

- area, area_number:

  Directly from the QCEW workbook's Harris County area fields.

- industry_code, industry, level:

  Directly from the QCEW workbook's NAICS 624410 selection metadata. The
  NAICS definition is documented at
  <https://www.census.gov/naics/?input=624410&year=2022&details=624410>.

- month_employment:

  Directly reshaped from the QCEW workbook's Month 1 Employment, Month 2
  Employment, and Month 3 Employment fields. These values are not
  imported from a separate monthly Texas LMI product.

## Details

Month 1, Month 2, and Month 3 employment are matched to the calendar
months within each retained source quarter. The cleaned panel contains
438 monthly observations for "Total All" only. The source's overlapping
"Private" series is omitted rather than duplicated or summed. The final
monthly panel has no ownership variable, and `hierarchical_ordering` is
excluded as a non-analytic Texas LMI display/sort field.

QCEW monthly employment collection: Covered employers report employment
information through state unemployment-insurance reports for the pay
period that includes the 12th of each month. Texas/state records are
submitted to the BLS QCEW program, assigned to county and NAICS
industry, screened for consistency, and aggregated. The source's Month
1, Month 2, and Month 3 employment fields correspond to the first,
second, and third calendar month of the quarter. For example, Q2 Month 1
is April, Month 2 is May, and Month 3 is June. These are monthly
employment counts from covered establishments, not annual averages,
worker-years, or counts of unique people.

## References

Texas LMI QCEW: <https://texaslmi.com/LMIbyCategory/QCEW>. Texas LMI
homepage: <https://texaslmi.com/>. U.S. Bureau of Labor Statistics QCEW
overview: <https://www.bls.gov/cew/overview.htm>. 2022 NAICS 624410:
<https://www.census.gov/naics/?input=624410&year=2022&details=624410>.
2022 NAICS Manual:
<https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf>.

## Examples

``` r
head(texaslmi_qcew_panel_month_employment)
#> # A tibble: 6 × 12
#>   year  period quarter_number month_of_year calendar_month_name month_in_quarter
#>   <chr> <chr>           <int>         <int> <chr>                          <int>
#> 1 1990  02                  2             4 April                              1
#> 2 1990  02                  2             5 May                                2
#> 3 1990  02                  2             6 June                               3
#> 4 1991  01                  1             1 January                            1
#> 5 1991  01                  1             2 February                           2
#> 6 1991  01                  1             3 March                              3
#> # ℹ 6 more variables: area <chr>, area_number <chr>, industry_code <chr>,
#> #   industry <chr>, level <chr>, month_employment <dbl>
```
