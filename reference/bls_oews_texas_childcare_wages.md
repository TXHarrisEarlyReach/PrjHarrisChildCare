# Texas OEWS Childcare Worker Wage Estimates

Annual Texas statewide Occupational Employment and Wage Statistics
(OEWS) cross-industry estimates for Childcare Workers. The series
contains one observation for each year from 1998 through 2025. It
retains BLS nominal wage estimates and adds separately named values
converted to May 2026 dollars using the BLS CPI-U.

## Format

A data frame with 28 rows and 43 variables:

- year:

  OEWS estimate year, integer, 1998-2025.

- release_month:

  Release month: 5 for May or 11 for November. The 1998-2002 source
  archives do not identify a month, so these values are missing.

- area_code, area_title:

  BLS area code and published title; Texas statewide area code is 48.

- area_type:

  BLS area type code; 2 denotes a state.

- prim_state, state:

  Primary state code and name as supplied by BLS.

- occupation_code, occupation_title:

  Original BLS occupation code and title. Code 68038 is the legacy 1998
  classification; later records use SOC 39-9011.

- total_employment:

  Estimated wage-and-salary employment in this occupation and geography,
  across industries.

- employment_prse_pct:

  Relative standard error of estimated employment, in percent.

- mean_wage_prse_pct:

  Relative standard error of the mean wage estimate, in percent.

- cpi_u_index_may:

  Estimate-year May CPI-U index, BLS series CUUR0000SA0.

- cpi_u_index_may_2026:

  May 2026 CPI-U index, 335.123.

- cpi_adjustment_factor:

  May 2026 CPI-U divided by estimate-year May CPI-U. Multiply nominal
  wage estimates by this factor for May 2026 dollars.

- hourly_mean_nominal, hourly_median_nominal:

  Published mean and median hourly wages, dollars per hour in the
  estimate year's dollars.

- hourly_pct10_nominal, hourly_pct25_nominal, hourly_pct75_nominal,
  hourly_pct90_nominal:

  Published hourly wage percentiles, dollars per hour in the estimate
  year's dollars.

- hourly_mean_2026_dollars, hourly_median_2026_dollars:

  Mean and median hourly wages converted to May 2026 dollars.

- hourly_pct10_2026_dollars, hourly_pct25_2026_dollars,
  hourly_pct75_2026_dollars, hourly_pct90_2026_dollars:

  Hourly wage percentiles converted to May 2026 dollars.

- annual_mean_nominal, annual_median_nominal:

  Published mean and median annual wages, dollars per year in the
  estimate year's dollars.

- annual_pct10_nominal, annual_pct25_nominal, annual_pct75_nominal,
  annual_pct90_nominal:

  Published annual wage percentiles, dollars per year in the estimate
  year's dollars.

- annual_mean_2026_dollars, annual_median_2026_dollars:

  Mean and median annual wages converted to May 2026 dollars.

- annual_pct10_2026_dollars, annual_pct25_2026_dollars,
  annual_pct75_2026_dollars, annual_pct90_2026_dollars:

  Annual wage percentiles converted to May 2026 dollars.

- source_release_year:

  Release year recorded in the source workbook.

- source_workbook:

  Name of the workbook extracted from the archive.

- source_archive:

  Name of the original BLS archive ZIP.

- source_url:

  BLS archive URL recorded by the extractor.

## Source

BLS [OEWS downloadable tables](https://www.bls.gov/oes/tables.htm),
extracted to `data-raw/20261222_bls_oews.csv` from the state archives
listed there. The source-processing script is
`data-raw/20261222_bls_oews_download.r`. CPI-U values are from BLS
series CUUR0000SA0, stored in `data-raw/20261222_bls_cpi_may.csv`; full
details and variable provenance are in `data-raw/20261222_bls_oews.md`.

## Details

These are all-industry occupational estimates, not industry-specific
childcare jobs, and are not a county-level series. The 2003 and 2004
extracts contain both May and November estimates; this dataset selects
the May record to maintain one observation per year. The 1998 source
uses legacy code 68038 and is not assumed to be directly comparable with
the SOC 39-9011 series beginning in 1999.

BLS wages are not rebased to a common 2026 price level in the original
releases. The `_nominal` variables preserve the published dollar values.
The `_2026_dollars` variables use
`nominal wage * (May 2026 CPI-U / May estimate-year CPI-U)`, where the
national, all-items CPI-U is BLS series CUUR0000SA0. The base is the May
2026 index (335.123), so adjusted amounts are in May 2026 purchasing
power. The source archives do not identify a month for 1998-2002; May
CPI is used for consistency and is an approximation for those records.
CPI adjustment does not fix OEWS classification, survey-method, or
estimation changes. BLS advises that OEWS is designed for
cross-sectional estimates and discourages time-series analysis.

Annual and hourly wage percentiles are reported by BLS. Missing or
suppressed values remain missing. OEWS estimates cover wage-and-salary
workers and exclude self-employed workers, owners and partners in
unincorporated firms, household workers, and unpaid family workers.
Wages are straight-time gross pay and exclude overtime and employer
benefits.

## References

BLS [OEWS technical notes](https://www.bls.gov/oes/current/oes_tec.htm);
BLS [OEWS frequently asked
questions](https://www.bls.gov/oes/oes_ques.htm); BLS [CPI
data](https://www.bls.gov/cpi/data.htm); BLS [Public Data
API](https://www.bls.gov/developers/).

## Examples

``` r
head(bls_oews_texas_childcare_wages)
#>   year release_month area_code area_title area_type prim_state state
#> 1 1998            NA        48      Texas         2         TX Texas
#> 2 1999            NA        48      Texas         2         TX Texas
#> 3 2000            NA        48      Texas         2         TX Texas
#> 4 2001            NA        48      Texas         2         TX Texas
#> 5 2002            NA        48      Texas         2         TX Texas
#> 6 2003             5        48      Texas         2         TX Texas
#>   occupation_code   occupation_title total_employment employment_prse_pct
#> 1           68038 Child Care Workers            27180                 3.7
#> 2         39-9011 Child Care Workers            27490                22.1
#> 3         39-9011 Child Care Workers            27930                 9.6
#> 4         39-9011 Child Care Workers            30210                 6.8
#> 5         39-9011 Child care workers            31800                 5.7
#> 6         39-9011 Child care workers            32950                 5.1
#>   mean_wage_prse_pct cpi_u_index_may cpi_u_index_may_2026 cpi_adjustment_factor
#> 1                0.9           162.8              335.123              2.058495
#> 2                0.9           166.2              335.123              2.016384
#> 3                2.9           171.5              335.123              1.954070
#> 4                2.0           177.7              335.123              1.885892
#> 5                1.7           179.8              335.123              1.863865
#> 6                1.8           183.5              335.123              1.826283
#>   source_release_year      source_workbook source_archive
#> 1                1998    state_1998_dl.xls    oes98st.zip
#> 2                1999    state_1999_dl.xls    oes99st.zip
#> 3                2000    state_2000_dl.xls    oes00st.zip
#> 4                2001    state_2001_dl.xls    oes01st.zip
#> 5                  NA    state_2002_dl.xls    oes02st.zip
#> 6                  NA state_may2003_dl.xls   oesm03st.zip
#>                                              source_url hourly_mean_nominal
#> 1  https://www.bls.gov/oes/special-requests/oes98st.zip                6.44
#> 2  https://www.bls.gov/oes/special-requests/oes99st.zip                6.64
#> 3  https://www.bls.gov/oes/special-requests/oes00st.zip                6.89
#> 4  https://www.bls.gov/oes/special-requests/oes01st.zip                7.13
#> 5  https://www.bls.gov/oes/special-requests/oes02st.zip                7.16
#> 6 https://www.bls.gov/oes/special-requests/oesm03st.zip                7.14
#>   hourly_mean_2026_dollars hourly_median_nominal hourly_median_2026_dollars
#> 1                 13.25671                  6.11                   12.57740
#> 2                 13.38879                  6.43                   12.96535
#> 3                 13.46354                  6.45                   12.60375
#> 4                 13.44641                  6.62                   12.48460
#> 5                 13.34528                  6.72                   12.52518
#> 6                 13.03966                  6.70                   12.23610
#>   hourly_pct10_nominal hourly_pct10_2026_dollars hourly_pct25_nominal
#> 1                 5.42                  11.15704                 5.67
#> 2                 5.55                  11.19093                 5.85
#> 3                 5.46                  10.66922                 5.84
#> 4                 5.58                  10.52328                 5.97
#> 5                 5.64                  10.51220                 6.05
#> 6                 5.63                  10.28198                 6.03
#>   hourly_pct25_2026_dollars hourly_pct75_nominal hourly_pct75_2026_dollars
#> 1                  11.67167                 7.14                  14.69765
#> 2                  11.79585                 7.41                  14.94140
#> 3                  11.41177                 7.65                  14.94864
#> 4                  11.25877                 8.06                  15.20029
#> 5                  11.27639                 8.05                  15.00412
#> 6                  11.01249                 8.03                  14.66506
#>   hourly_pct90_nominal hourly_pct90_2026_dollars annual_mean_nominal
#> 1                 8.43                  17.35311               13400
#> 2                 8.54                  17.21992               13820
#> 3                 9.51                  18.58321               14340
#> 4                 9.91                  18.68919               14820
#> 5                 9.83                  18.32180               14890
#> 6                 9.77                  17.84279               14860
#>   annual_mean_2026_dollars annual_median_nominal annual_median_2026_dollars
#> 1                 27583.83                 12710                   26163.47
#> 2                 27866.43                 13380                   26979.22
#> 3                 28021.36                 13420                   26223.62
#> 4                 27948.92                 13770                   25968.73
#> 5                 27752.96                 13970                   26038.20
#> 6                 27138.57                 13940                   25458.39
#>   annual_pct10_nominal annual_pct10_2026_dollars annual_pct25_nominal
#> 1                11270                  23199.24                11790
#> 2                11540                  23269.07                12170
#> 3                11360                  22198.23                12140
#> 4                11600                  21876.35                12420
#> 5                11730                  21863.14                12580
#> 6                11710                  21385.78                12550
#>   annual_pct25_2026_dollars annual_pct75_nominal annual_pct75_2026_dollars
#> 1                  24269.66                14850                  30568.65
#> 2                  24539.39                15410                  31072.48
#> 3                  23722.41                15910                  31089.25
#> 4                  23422.78                16770                  31626.41
#> 5                  23447.43                16750                  31219.75
#> 6                  22919.86                16690                  30480.67
#>   annual_pct90_nominal annual_pct90_2026_dollars
#> 1                17520                  36064.83
#> 2                17770                  35831.14
#> 3                19790                  38671.04
#> 4                20620                  38887.09
#> 5                20440                  38097.41
#> 6                20320                  37110.08
bls_oews_texas_childcare_wages[
  , c("year", "hourly_mean_nominal", "hourly_mean_2026_dollars")
]
#>    year hourly_mean_nominal hourly_mean_2026_dollars
#> 1  1998                6.44                 13.25671
#> 2  1999                6.64                 13.38879
#> 3  2000                6.89                 13.46354
#> 4  2001                7.13                 13.44641
#> 5  2002                7.16                 13.34528
#> 6  2003                7.14                 13.03966
#> 7  2004                7.25                 12.84845
#> 8  2005                7.26                 12.51540
#> 9  2006                7.55                 12.49471
#> 10 2007                7.82                 12.60243
#> 11 2008                8.27                 12.79343
#> 12 2009                8.75                 13.71169
#> 13 2010                9.05                 13.90087
#> 14 2011                9.16                 13.58503
#> 15 2012                9.17                 13.37196
#> 16 2013                9.33                 13.42247
#> 17 2014                9.49                 13.36829
#> 18 2015                9.73                 13.71185
#> 19 2016                9.95                 13.88040
#> 20 2017               10.37                 14.20007
#> 21 2018               10.65                 14.18613
#> 22 2019               11.11                 14.53859
#> 23 2020               11.24                 14.69138
#> 24 2021               11.43                 14.22930
#> 25 2022               12.46                 14.28563
#> 26 2023               14.16                 15.60316
#> 27 2024               14.03                 14.97052
#> 28 2025               13.96                 14.55311
```
