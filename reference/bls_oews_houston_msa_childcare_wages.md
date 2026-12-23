# Houston MSA OEWS Childcare Worker Wage Estimates

May cross-industry OEWS wage estimates for Childcare Workers in the
metropolitan area that includes Harris County, Texas. The dataset has
four annual observations for 2022-2025 and preserves both the published
nominal estimates and their May 2026 CPI-adjusted equivalents.

This is **not a Harris County-only wage series**. The estimates cover
the full Houston metropolitan area, including Harris County and other
counties.

## Format

A data frame with 4 rows and 43 variables. The same variables and
definitions as `bls_oews_texas_childcare_wages` apply here.

## Source

BLS [OEWS metropolitan and nonmetropolitan area
estimates](https://www.bls.gov/oes/tables.htm), extracted to
`data-raw/20261222_bls_oews.csv`; data processing is in
`data-raw/20261222_bls_oews.r`. CPI values are stored in
`data-raw/20261222_bls_cpi_may.csv`. See `data-raw/20261222_bls_oews.md`
for source and variable details.

## Details

BLS area code 26420 is selected for each year. Its published title is
“Houston-The Woodlands-Sugar Land, TX” in 2022 and 2023, then
“Houston-Pasadena-The Woodlands, TX” in 2024 and 2025. The 2024 estimate
adopts metropolitan delineations based on the 2020 Census and OMB
Bulletin 23-01; the area title and geographic definition therefore
change within the series. The area contains Harris County, but also
contains other counties, so do not interpret this as Harris County's
wage estimate. Earlier annual OEWS metropolitan estimates are not
present in the input CSV.

The `_nominal` fields retain BLS-published wages. The `_2026_dollars`
fields use the ratio of May 2026 CPI-U (335.123) to the estimate-year
May CPI-U, BLS series CUUR0000SA0. These CPI-adjusted values account
only for general consumer price inflation; they do not address changes
in OEWS methods, occupation classification, or metro boundaries. BLS
discourages time-series analysis of OEWS data.

## References

BLS [OEWS technical notes](https://www.bls.gov/oes/current/oes_tec.htm);
BLS [OEWS frequently asked
questions](https://www.bls.gov/oes/oes_ques.htm); [OMB Bulletin
23-01](https://www.bls.gov/bls/omb-bulletin-23-01-revised-delineations-of-metropolitan-statistical-areas.pdf);
BLS [CPI data](https://www.bls.gov/cpi/data.htm).

## Examples

``` r
bls_oews_houston_msa_childcare_wages[
  , c("year", "area_title", "hourly_mean_2026_dollars")
]
#>   year                           area_title hourly_mean_2026_dollars
#> 1 2022 Houston-The Woodlands-Sugar Land, TX                 14.15951
#> 2 2023 Houston-The Woodlands-Sugar Land, TX                 15.23953
#> 3 2024   Houston-Pasadena-The Woodlands, TX                 15.14124
#> 4 2025   Houston-Pasadena-The Woodlands, TX                 15.09521
```
