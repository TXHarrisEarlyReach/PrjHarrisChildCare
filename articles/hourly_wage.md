# Childcare worker hourly wages in Texas

## Four key findings

1.  **National context in 2022.** The national childcare-worker median
    reported by [CSCCE using the
    ACS](https://cscce.berkeley.edu/workforce-index-2024/the-early-childhood-educator-workforce/early-educator-pay-economic-insecurity-across-the-states/)
    was \$11.81 per hour, compared with OEWS nominal medians of \$11.31
    in Texas and \$11.11 in the Houston MSA. These are similar, with
    Texas and then Houston numerically lower, but the ACS and OEWS use
    different definitions and methods. Houston refers to a metropolitan
    area including Harris County and other counties, **not Harris County
    alone**.
2.  **Longer-term real wages.** Texas’s median rose from \$13.28 in 2019
    to \$14.31 in 2025, an increase of 7.8% after inflation, despite a
    much larger nominal increase. The 1998 real median was \$12.58; its
    older occupation classification limits direct comparison. Real wages
    throughout use **May 2026 dollars**.
3.  **A 2022 dip in Texas.** The Texas real median fell from 2021 to
    \$12.97 in 2022, then rose in 2023. The Houston MSA median was
    \$12.74 in 2022 and \$14.80 in 2025, remaining near that level in
    2023-2025. Because Houston data in this extract begin in 2022, they
    cannot establish a pre-2022 dip.
4.  **The \$15 nominal benchmark became closer.** It exceeded the Texas
    nominal median by 47.8% in 2019 and 9.2% in 2025. In the Houston MSA
    the gap narrowed from 35.0% in 2022 to 5.6% in 2025. This does not
    establish whether \$15 is adequate for living costs or prove a
    policy effect.

OEWS cautions against interpreting its estimates as a consistent time
series; changes in methods, classifications, and geography may affect
these comparisons. The Houston metropolitan definition changed in 2024.

## What and whose wages are measured?

The U.S. Bureau of Labor Statistics (BLS) Occupational Employment and
Wage Statistics (OEWS) program estimates employment and wages by
occupation and area from employer-reported survey data. Recent OEWS
estimates combine multiple survey panels, rather than following the same
individuals over time. The estimates shown here are for **Childcare
Workers**, Standard Occupational Classification (SOC) `39-9011`, across
all industries. They are not the average wage for every employee of a
childcare business (industry NAICS `624410`).

[O\*NET’s description of Childcare
Workers](https://www.onetonline.org/link/summary/39-9011.00) includes
looking after children, feeding, supervising play and assisting
development. Its example job titles include daycare, infant and toddler
teacher. Thus, some people called teachers are included, but this
category is **not a teacher-only measure**. People classified separately
as [Preschool Teachers, Except Special
Education](https://www.onetonline.org/link/summary/25-2011.00) (SOC
`25-2011`) are not included. Occupation codes reflect job duties, not
just job titles, and similar titles can occur in more than one category.

Likewise, workers classified as [preschool and daycare
administrators](https://www.onetonline.org/link/summary/11-9031.00) (SOC
`11-9031`), or in other separate managerial or administrative
occupations, are not pooled into the Childcare Workers estimate merely
because they work at a childcare center. A childcare worker can
nevertheless perform some administrative or supervisory tasks. The
source does not identify individual job titles or provide a teacher-only
breakdown, so it cannot tell us exactly which teachers or mixed-duty
workers are included.

OEWS covers wage-and-salary jobs in surveyed nonfarm establishments; it
excludes self-employed workers, owners and partners in unincorporated
firms, private household workers, and unpaid family workers. Thus, for
example, the general O\*NET occupation description includes
private-household settings, but the OEWS estimates shown here do not
cover private household workers. The hourly wage is gross straight-time
pay, excluding overtime and employer benefits. See the [OEWS technical
notes](https://www.bls.gov/oes/current/oes_tec.htm) and
[FAQ](https://www.bls.gov/oes/oes_ques.htm) for coverage and methods.

### Comparing wages across occupations

The mean is an average across jobs, and higher-paid jobs can pull it
above the median. Neither measure establishes the wage of a particular
teacher, center, or Harris County. Separately classified manager or
administrator occupations are not pooled into the childcare-worker
estimate.

For comparison, UC Berkeley’s Center for the Study of Child Care
Employment (CSCCE), in its [2024 Early Childhood Workforce
Index](https://cscce.berkeley.edu/workforce-index-2024/the-early-childhood-educator-workforce/early-educator-pay-economic-insecurity-across-the-states/),
reports national **2022 American Community Survey** median hourly wages
of \$11.81 for childcare workers, \$13.74 for preschool teachers,
\$11.88 for teaching assistants, and \$20.38 for directors or
administrators. Those are national estimates from the 2022 ACS, not
Texas estimates, and we have not converted them to May 2026 dollars.
CSCCE uses a different survey and ECE workforce definition from the OEWS
cross-industry occupation shown here; the figures are illustrative of
differences among roles, not directly comparable wage trends. CSCCE also
notes that OEWS excludes self-employed providers, while its ACS-based
approach can include them.

## Sources, inflation adjustment, and comparability

The Texas statewide and Houston metropolitan estimates come from the BLS
[OEWS downloadable tables](https://www.bls.gov/oes/tables.htm). The
package’s combined extract and the original archive and field details
are documented in `data-raw/20261222_bls_oews.md`. The Texas series has
one statewide estimate per year from 1998 through 2025; the current
extract contains Houston MSA estimates for 2022 through 2025.

OEWS wages are published in nominal dollars, not at a common price
level. We multiply each nominal wage by **May 2026 CPI-U divided by the
estimate year’s May CPI-U**. The CPI is the BLS national, all-items,
not-seasonally- adjusted Consumer Price Index for All Urban Consumers,
series `CUUR0000SA0`. The May 2026 index is 335.123, recorded with the
other May values in `data-raw/20261222_bls_cpi_may.csv`. The real-wage
charts and tables are in **May 2026 dollars**, not nominal dollars or
2026 annual-average dollars. Nominal-wage charts and tables retain each
estimate year’s published dollars. The 1998-2002 source archives do not
identify a release month; May CPI is used for those years as a
consistent approximation.

The Houston estimate is for the metropolitan area containing Harris
County, not Harris County alone. BLS area code 26420 is titled
“Houston-The Woodlands-Sugar Land, TX” in 2022-2023 and
“Houston-Pasadena-The Woodlands, TX” in 2024-2025. The 2024 release
adopted updated metropolitan delineations, changing the region’s
definition. Earlier Houston estimates are not available in the current
extract.

BLS cautions against using OEWS estimates as a time series because
occupational and geographic definitions, methods, and survey procedures
change. The 1998 Texas observation uses legacy occupation code `68038`,
not `39-9011`, and is not assumed to be directly comparable with later
years. For 2003 and 2004, when both May and November estimates were
published, we use May. CPI adjustment accounts only for general price
changes, not these comparability limitations. See the [OEWS
FAQ](https://www.bls.gov/oes/oes_ques.htm), [technical
notes](https://www.bls.gov/oes/current/oes_tec.htm), and package
documentation at
[`?bls_oews_texas_childcare_wages`](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/bls_oews_texas_childcare_wages.md)
and
[`?bls_oews_houston_msa_childcare_wages`](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/bls_oews_houston_msa_childcare_wages.md).

## Figures 1 and 2: Median and percentile hourly wages

The left panel shows Texas and the narrower right panel shows the
shorter Houston MSA series. Both use the same vertical wage scale; their
horizontal year scales differ. The lines show the 10th, 50th (median),
and 90th percentiles. For example, the median is the estimated wage at
or below which half of the covered jobs fall. These percentiles describe
the distribution of wages, not confidence intervals. Background colors
indicate calendar decades, not judge tenures or evidence of a policy
effect. Figure 1 shows nominal wages and a fixed \$15 nominal benchmark.
Figure 2 converts both wages and that same \$15 in each estimate year’s
nominal dollars to May 2026 dollars, using the same year’s CPI factor.
Its benchmark therefore changes over time. This is different from a
constant \$15 in May 2026 dollars; \$15 nominal in 2022 and \$15 nominal
in 2025 do not buy the same amount. The black vertical line marks the
March 2020 “Stay Home, Work Safe” order; the red vertical line marks the
June 2023 start of Early Reach. March 2020 falls before the Houston
series and is therefore shown only for Texas. The markers give context,
not evidence of causation. Wage points are plotted at integer estimate
years, not at their actual release months; the markers use fractional
years for the event months and do not turn these annual estimates into
monthly observations.

``` r

wage_fields <- c(
  "Mean" = "hourly_mean_2026_dollars",
  "10th percentile" = "hourly_pct10_2026_dollars",
  "25th percentile" = "hourly_pct25_2026_dollars",
  "Median" = "hourly_median_2026_dollars",
  "75th percentile" = "hourly_pct75_2026_dollars",
  "90th percentile" = "hourly_pct90_2026_dollars"
)
plot_fields <- c("10th percentile" = "hourly_pct10",
                 "Median" = "hourly_median",
                 "90th percentile" = "hourly_pct90")

if (nrow(texas_wages) != 28L ||
    anyDuplicated(texas_wages$year) ||
    !identical(texas_wages$year, 1998:2025) ||
    nrow(houston_wages) != 4L ||
    anyDuplicated(houston_wages$year) ||
    !identical(houston_wages$year, 2022:2025) ||
    anyNA(texas_wages[unname(wage_fields)]) ||
    anyNA(houston_wages[unname(wage_fields)]) ||
    any(texas_wages$cpi_u_index_may_2026 != 335.123) ||
    any(houston_wages$cpi_u_index_may_2026 != 335.123)) {
  stop("The OEWS datasets must contain the documented annual wage estimates.")
}

make_plot_data <- function(wages, region, suffix) {
  do.call(rbind, lapply(names(plot_fields), function(statistic) {
    data.frame(
      year = wages$year,
      wage = wages[[paste0(plot_fields[[statistic]], suffix)]],
      statistic = statistic,
      region = region
    )
  }))
}
region_levels <- c("Texas statewide", "Houston MSA")

decades <- calendar_decades(as.Date(sprintf("%d-01-01", texas_wages$year)))
decade_colors <- setNames(
  rep(c("#B7D7A8", "#AFC7E8"), length.out = nrow(decades)), decades$decade
)
region_decades <- do.call(rbind, lapply(seq_along(region_levels), function(i) {
  wages <- list(texas_wages, houston_wages)[[i]]
  start_year <- as.integer(format(decades$start, "%Y"))
  end_year <- as.integer(format(decades$end, "%Y"))
  keep <- start_year <= max(wages$year) & end_year > min(wages$year)
  data.frame(
    region = region_levels[i], decade = decades$decade[keep],
    start = pmax(start_year[keep], min(wages$year) - 0.5),
    end = pmin(end_year[keep], max(wages$year) + 0.5)
  )
}))
region_decades$region <- factor(region_decades$region, levels = region_levels)
```

### Figure 1: Nominal wages and \$15 nominal benchmark

``` r

nominal_figure <- make_wage_plot()
#> Warning: The `label.size` argument of `geom_label()` is deprecated as of ggplot2 3.5.0.
#> ℹ Please use the `linewidth` argument instead.
#> This warning is displayed once per session.
#> Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
#> generated.
grid::grid.draw(nominal_figure$figure)
```

![Texas and Houston childcare wage percentiles in nominal dollars with a
horizontal 15-dollar reference
line.](hourly_wage_files/figure-html/nominal-wage-figure-1.png)

### Figure 2: Real wages and CPI-adjusted \$15 nominal benchmark

``` r

real_figure <- make_wage_plot(real = TRUE)
grid::grid.draw(real_figure$figure)
```

![Texas and Houston childcare wage percentiles in May 2026 dollars with
a varying reference line converting 15 nominal dollars each year into
May 2026 dollars.](hourly_wage_files/figure-html/real-wage-figure-1.png)

## National, Texas and Houston comparisons

For 2022, CSCCE reports a national childcare-worker median of
**\$11.81** per hour from the ACS, compared with OEWS nominal medians of
\$11.31 in Texas and \$11.11 in the Houston MSA containing Harris
County. Numerically, both OEWS values are lower than the national ACS
value, and Houston is lower than Texas. However, the ACS and OEWS use
different surveys, occupational and industry definitions, and
self-employment coverage: this is national context, not a like-for-like
geographic comparison. The Houston MSA includes Harris and surrounding
counties, is not a county-only estimate, and changed boundaries in 2024.
Table 5 shows the regional gap is mixed across years and percentiles,
rather than consistently positive.

Using 2022 as the pre-implementation comparison year, a nominal \$15 was
35.0% above the Houston MSA median and 32.6% above the Texas median.
Both regions’ mean and median rose from 2022 to 2025 in nominal and May
2026 dollars, with a notable increase in the real median from 2022 to
2023. In 2025 the Houston median was \$14.20 and the mean \$14.48; the
Texas figures were \$13.73 and \$13.96, respectively. Thus, \$15 nominal
was closer to, but still 5.6% above, the Houston median. It was above
the 2025 Houston 10th and 25th percentile wages of \$10.81 and \$11.24.
A fixed nominal \$15 buys less as prices rise; the adjusted benchmark
and wages in Figure 2 preserve the same within-year comparisons as
Figure 1. These descriptive estimates do not establish causation,
statistical significance, living-wage adequacy, or wages for Harris
County alone.

## Figures 3 and 4: Changes in real median wages

Each area’s own 2025 median is its benchmark. Figure 3 shows
`100 * (year's real median / 2025 real median - 1)`: a negative value
means that year’s median was below the area’s 2025 level. Figure 4 shows
the year-over-year real median change,
`100 * (current year / previous year - 1)`. A preceding observation is
required, so the first year of each area has no annual change; in
particular, the Houston series cannot show a change into 2022. Both
figures use May 2026 dollars and share a vertical scale across their two
panels, but the panels have different year ranges.

### Figure 3: Deviation from each area’s 2025 median

``` r

grid::grid.draw(make_change_figure(
  "versus_2025", "Real median wage relative to 2025",
  "Deviation from 2025 median"
))
```

![Texas and Houston real median wages expressed as percentage deviations
from each area's own 2025
median.](hourly_wage_files/figure-html/median-versus-2025-1.png)

### Figure 4: Year-over-year change in real median wages

``` r

grid::grid.draw(make_change_figure(
  "annual_change", "Annual change in real median wages",
  "Change from previous year"
))
```

![Year-over-year percentage changes in real median wages for Texas and
the Houston metropolitan
area.](hourly_wage_files/figure-html/median-annual-change-1.png)

## Tables 1-4: Annual hourly wage estimates

The four tables report the mean and five percentiles separately by
geography and price basis. Houston is the MSA proxy, not Harris County
alone. The extra nominal column measures how much \$15 exceeds the
**median**, as a percentage of the median: `100 * (15 / median - 1)`. It
is negative if the median exceeds \$15. The median is used because the
instruction does not specify a wage statistic; all other wage statistics
are shown alongside it.

### Table 1: Texas statewide, nominal wages

``` r

render_annual_table(texas_wages, FALSE, "Texas statewide nominal hourly wages")
```

| Year | Mean    | 10th    | 25th    | Median  | 75th    | 90th    | \$15 vs median (%) |
|-----:|:--------|:--------|:--------|:--------|:--------|:--------|:-------------------|
| 1998 | \$6.44  | \$5.42  | \$5.67  | \$6.11  | \$7.14  | \$8.43  | +145.50%           |
| 1999 | \$6.64  | \$5.55  | \$5.85  | \$6.43  | \$7.41  | \$8.54  | +133.28%           |
| 2000 | \$6.89  | \$5.46  | \$5.84  | \$6.45  | \$7.65  | \$9.51  | +132.56%           |
| 2001 | \$7.13  | \$5.58  | \$5.97  | \$6.62  | \$8.06  | \$9.91  | +126.59%           |
| 2002 | \$7.16  | \$5.64  | \$6.05  | \$6.72  | \$8.05  | \$9.83  | +123.21%           |
| 2003 | \$7.14  | \$5.63  | \$6.03  | \$6.70  | \$8.03  | \$9.77  | +123.88%           |
| 2004 | \$7.25  | \$5.61  | \$6.03  | \$6.74  | \$8.28  | \$10.12 | +122.55%           |
| 2005 | \$7.26  | \$5.58  | \$6.03  | \$6.79  | \$8.27  | \$10.00 | +120.91%           |
| 2006 | \$7.55  | \$5.64  | \$6.14  | \$6.99  | \$8.62  | \$10.49 | +114.59%           |
| 2007 | \$7.82  | \$5.79  | \$6.39  | \$7.44  | \$8.88  | \$10.52 | +101.61%           |
| 2008 | \$8.27  | \$6.30  | \$6.86  | \$7.82  | \$9.28  | \$11.14 | +91.82%            |
| 2009 | \$8.75  | \$6.91  | \$7.35  | \$8.23  | \$9.44  | \$11.44 | +82.26%            |
| 2010 | \$9.05  | \$7.47  | \$7.77  | \$8.54  | \$9.42  | \$11.56 | +75.64%            |
| 2011 | \$9.16  | \$7.61  | \$8.03  | \$8.72  | \$9.51  | \$11.52 | +72.02%            |
| 2012 | \$9.17  | \$7.66  | \$8.10  | \$8.84  | \$9.98  | \$11.55 | +69.68%            |
| 2013 | \$9.33  | \$7.70  | \$8.17  | \$8.95  | \$10.30 | \$11.69 | +67.60%            |
| 2014 | \$9.49  | \$7.70  | \$8.19  | \$9.01  | \$10.58 | \$12.39 | +66.48%            |
| 2015 | \$9.73  | \$7.76  | \$8.27  | \$9.12  | \$10.87 | \$13.08 | +64.47%            |
| 2016 | \$9.95  | \$7.86  | \$8.38  | \$9.25  | \$11.10 | \$13.48 | +62.16%            |
| 2017 | \$10.37 | \$7.94  | \$8.50  | \$9.46  | \$11.43 | \$14.17 | +58.56%            |
| 2018 | \$10.65 | \$7.99  | \$8.59  | \$9.65  | \$11.82 | \$14.43 | +55.44%            |
| 2019 | \$11.11 | \$8.10  | \$8.80  | \$10.15 | \$12.55 | \$15.36 | +47.78%            |
| 2020 | \$11.24 | \$8.14  | \$8.86  | \$10.36 | \$13.08 | \$15.50 | +44.79%            |
| 2021 | \$11.43 | \$8.51  | \$9.18  | \$10.87 | \$13.27 | \$14.26 | +37.99%            |
| 2022 | \$12.46 | \$9.50  | \$10.56 | \$11.31 | \$13.51 | \$17.19 | +32.63%            |
| 2023 | \$14.16 | \$10.18 | \$10.99 | \$13.40 | \$16.46 | \$20.50 | +11.94%            |
| 2024 | \$14.03 | \$10.27 | \$11.11 | \$13.71 | \$16.20 | \$18.37 | +9.41%             |
| 2025 | \$13.96 | \$10.46 | \$11.23 | \$13.73 | \$15.35 | \$17.93 | +9.25%             |

Texas statewide nominal hourly wages {.table}

### Table 2: Houston MSA, nominal wages

``` r

render_annual_table(houston_wages, FALSE, "Houston MSA nominal hourly wages")
```

| Year | Mean    | 10th    | 25th    | Median  | 75th    | 90th    | \$15 vs median (%) |
|-----:|:--------|:--------|:--------|:--------|:--------|:--------|:-------------------|
| 2022 | \$12.35 | \$10.43 | \$10.61 | \$11.11 | \$13.26 | \$15.29 | +35.01%            |
| 2023 | \$13.83 | \$10.66 | \$11.38 | \$13.41 | \$14.26 | \$17.80 | +11.86%            |
| 2024 | \$14.19 | \$10.66 | \$11.32 | \$13.70 | \$16.44 | \$18.11 | +9.49%             |
| 2025 | \$14.48 | \$10.81 | \$11.24 | \$14.20 | \$17.00 | \$18.73 | +5.63%             |

Houston MSA nominal hourly wages {.table}

### Table 3: Texas statewide, real wages

``` r

render_annual_table(texas_wages, TRUE, "Texas statewide hourly wages in May 2026 dollars")
```

| Year | Mean    | 10th    | 25th    | Median  | 75th    | 90th    |
|-----:|:--------|:--------|:--------|:--------|:--------|:--------|
| 1998 | \$13.26 | \$11.16 | \$11.67 | \$12.58 | \$14.70 | \$17.35 |
| 1999 | \$13.39 | \$11.19 | \$11.80 | \$12.97 | \$14.94 | \$17.22 |
| 2000 | \$13.46 | \$10.67 | \$11.41 | \$12.60 | \$14.95 | \$18.58 |
| 2001 | \$13.45 | \$10.52 | \$11.26 | \$12.48 | \$15.20 | \$18.69 |
| 2002 | \$13.35 | \$10.51 | \$11.28 | \$12.53 | \$15.00 | \$18.32 |
| 2003 | \$13.04 | \$10.28 | \$11.01 | \$12.24 | \$14.67 | \$17.84 |
| 2004 | \$12.85 | \$9.94  | \$10.69 | \$11.94 | \$14.67 | \$17.93 |
| 2005 | \$12.52 | \$9.62  | \$10.40 | \$11.71 | \$14.26 | \$17.24 |
| 2006 | \$12.49 | \$9.33  | \$10.16 | \$11.57 | \$14.27 | \$17.36 |
| 2007 | \$12.60 | \$9.33  | \$10.30 | \$11.99 | \$14.31 | \$16.95 |
| 2008 | \$12.79 | \$9.75  | \$10.61 | \$12.10 | \$14.36 | \$17.23 |
| 2009 | \$13.71 | \$10.83 | \$11.52 | \$12.90 | \$14.79 | \$17.93 |
| 2010 | \$13.90 | \$11.47 | \$11.93 | \$13.12 | \$14.47 | \$17.76 |
| 2011 | \$13.59 | \$11.29 | \$11.91 | \$12.93 | \$14.10 | \$17.09 |
| 2012 | \$13.37 | \$11.17 | \$11.81 | \$12.89 | \$14.55 | \$16.84 |
| 2013 | \$13.42 | \$11.08 | \$11.75 | \$12.88 | \$14.82 | \$16.82 |
| 2014 | \$13.37 | \$10.85 | \$11.54 | \$12.69 | \$14.90 | \$17.45 |
| 2015 | \$13.71 | \$10.94 | \$11.65 | \$12.85 | \$15.32 | \$18.43 |
| 2016 | \$13.88 | \$10.96 | \$11.69 | \$12.90 | \$15.48 | \$18.80 |
| 2017 | \$14.20 | \$10.87 | \$11.64 | \$12.95 | \$15.65 | \$19.40 |
| 2018 | \$14.19 | \$10.64 | \$11.44 | \$12.85 | \$15.74 | \$19.22 |
| 2019 | \$14.54 | \$10.60 | \$11.52 | \$13.28 | \$16.42 | \$20.10 |
| 2020 | \$14.69 | \$10.64 | \$11.58 | \$13.54 | \$17.10 | \$20.26 |
| 2021 | \$14.23 | \$10.59 | \$11.43 | \$13.53 | \$16.52 | \$17.75 |
| 2022 | \$14.29 | \$10.89 | \$12.11 | \$12.97 | \$15.49 | \$19.71 |
| 2023 | \$15.60 | \$11.22 | \$12.11 | \$14.77 | \$18.14 | \$22.59 |
| 2024 | \$14.97 | \$10.96 | \$11.85 | \$14.63 | \$17.29 | \$19.60 |
| 2025 | \$14.55 | \$10.90 | \$11.71 | \$14.31 | \$16.00 | \$18.69 |

Texas statewide hourly wages in May 2026 dollars {.table}

### Table 4: Houston MSA, real wages

``` r

render_annual_table(houston_wages, TRUE, "Houston MSA hourly wages in May 2026 dollars")
```

| Year | Mean    | 10th    | 25th    | Median  | 75th    | 90th    |
|-----:|:--------|:--------|:--------|:--------|:--------|:--------|
| 2022 | \$14.16 | \$11.96 | \$12.16 | \$12.74 | \$15.20 | \$17.53 |
| 2023 | \$15.24 | \$11.75 | \$12.54 | \$14.78 | \$15.71 | \$19.61 |
| 2024 | \$15.14 | \$11.37 | \$12.08 | \$14.62 | \$17.54 | \$19.32 |
| 2025 | \$15.10 | \$11.27 | \$11.72 | \$14.80 | \$17.72 | \$19.53 |

Houston MSA hourly wages in May 2026 dollars {.table}

## Table 5: Houston MSA versus Texas statewide

For each year and statistic, the gap is
`100 * (Houston MSA wage / Texas statewide wage - 1)`. Positive values
indicate a higher Houston estimate, negative values a lower one. Both
estimates are converted by the same national CPI factor, so nominal and
real percentage gaps are the same. Estimates are descriptive, not tests
of statistical significance.

``` r

matching_texas <- texas_wages[match(houston_wages$year, texas_wages$year), ]
if (anyNA(matching_texas$year) ||
    !identical(matching_texas$year, houston_wages$year)) {
  stop("Each Houston estimate must have a matching Texas estimate.")
}
regional_gap <- data.frame(Year = houston_wages$year)
for (label in names(wage_statistics)) {
  field <- paste0(wage_statistics[[label]], "_nominal")
  if (any(!is.finite(matching_texas[[field]])) ||
      any(matching_texas[[field]] <= 0) || any(!is.finite(houston_wages[[field]]))) {
    stop(sprintf("Valid wage estimates are required for the regional gap: %s", label))
  }
  regional_gap[[label]] <- sprintf("%+.2f%%",
    100 * (houston_wages[[field]] / matching_texas[[field]] - 1))
}
knitr::kable(regional_gap, format = "html", row.names = FALSE,
             caption = "Houston MSA versus Texas statewide: percentage wage gap")
```

| Year | Mean   | 10th   | 25th   | Median | 75th    | 90th    |
|-----:|:-------|:-------|:-------|:-------|:--------|:--------|
| 2022 | -0.88% | +9.79% | +0.47% | -1.77% | -1.85%  | -11.05% |
| 2023 | -2.33% | +4.72% | +3.55% | +0.07% | -13.37% | -13.17% |
| 2024 | +1.14% | +3.80% | +1.89% | -0.07% | +1.48%  | -1.42%  |
| 2025 | +3.72% | +3.35% | +0.09% | +3.42% | +10.75% | +4.46%  |

Houston MSA versus Texas statewide: percentage wage gap {.table}

## Tables 6-7: Wage changes across county-judge eras

These tables use the **Texas statewide median hourly wage**, not the
Houston MSA wage or a Harris County-only wage. Texas provides the longer
series for comparing judge eras. Each row uses the first and last
available estimates within the judge’s term, not necessarily the start
and end of the term itself. May 2007 is assigned to Ed Emmett, whose
term began on March 6, 2007. The source does not identify a month for
the 1998-2002 estimates; those years fall entirely within Robert
Eckels’s term, but the 1998 endpoint’s month remains unknown. There are
no wage observations for Jon Lindsay’s term in this dataset. The 1998
estimate also uses a legacy occupation classification and is not
necessarily comparable to later years.

Total change is `100 * (end wage / start wage - 1)`. The average annual
percentage change is the compounded endpoint rate,
`100 * ((end wage / start wage)^(1 / elapsed years) - 1)`, using the
difference in estimate years. Because the first endpoint’s month is
unknown, the elapsed years for the Eckels row are approximate. These
rates are descriptive endpoint comparisons, not evidence that a county
judge caused statewide wage changes. The overall row compares the first
and last available years and is not a judge tenure. Nominal changes
include price inflation; real changes use May 2026 purchasing power.
OEWS time-series comparability limitations discussed above apply.

### Table 6: Nominal wage changes

``` r

render_era_table(FALSE, "Texas statewide median hourly wages: nominal endpoint changes")
```

[TABLE]

Texas statewide median hourly wages: nominal endpoint changes {.table}

### Table 7: Real wage changes

``` r

render_era_table(TRUE, "Texas statewide median hourly wages: endpoint changes in May 2026 dollars")
```

[TABLE]

Texas statewide median hourly wages: endpoint changes in May 2026
dollars {.table}

## Tables 8-9: Wage changes by decade

These tables compare the first and last available Texas statewide median
estimates within each calendar decade, in nominal and May 2026 dollars.
The 1990s and 2020s are partial in this extract. The 1998 observation
uses a legacy occupational classification, and 1998-2002 reference
months are unknown. Rates are compounded over elapsed estimate years, so
rates involving unknown months are approximate. OEWS is not designed as
a consistent time series; see the comparability cautions above.

``` r

texas_wages$date <- as.Date(sprintf("%d-01-01", texas_wages$year))
wage_decade_summary <- function(real) {
  field <- if (real) "hourly_median_2026_dollars" else "hourly_median_nominal"
  summarize_decades(texas_wages, "date", field, "year")
}
nominal_decades <- wage_decade_summary(FALSE)
real_decades <- wage_decade_summary(TRUE)
render_wage_decades <- function(summary, caption) {
  result <- data.frame(
    Decade = summary$decade,
    `Observed years` = paste(format(summary$start_date, "%Y"), "to",
                             format(summary$end_date, "%Y")),
    `Start wage` = sprintf("$%.2f", summary$start_value),
    `End wage` = sprintf("$%.2f", summary$end_value),
    `Net change` = sprintf("%+.2f", summary$net_change),
    `Total change` = sprintf("%+.2f%%", summary$percent_change),
    `Average annual change` =
      sprintf("%+.2f%%", summary$average_period_percent_change),
    check.names = FALSE
  )
  knitr::kable(result, format = "html", row.names = FALSE, caption = caption)
}
render_wage_decades(nominal_decades, "Table 8: Texas nominal median wage changes by decade")
```

| Decade | Observed years | Start wage | End wage | Net change | Total change | Average annual change |
|:---|:---|:---|:---|:---|:---|:---|
| 1990s | 1998 to 1999 | \$6.11 | \$6.43 | +0.32 | +5.24% | +5.24% |
| 2000s | 2000 to 2009 | \$6.45 | \$8.23 | +1.78 | +27.60% | +2.74% |
| 2010s | 2010 to 2019 | \$8.54 | \$10.15 | +1.61 | +18.85% | +1.94% |
| 2020s | 2020 to 2025 | \$10.36 | \$13.73 | +3.37 | +32.53% | +5.79% |

Table 8: Texas nominal median wage changes by decade {.table}

``` r

render_wage_decades(real_decades, "Table 9: Texas real median wage changes by decade")
```

| Decade | Observed years | Start wage | End wage | Net change | Total change | Average annual change |
|:---|:---|:---|:---|:---|:---|:---|
| 1990s | 1998 to 1999 | \$12.58 | \$12.97 | +0.39 | +3.08% | +3.08% |
| 2000s | 2000 to 2009 | \$12.60 | \$12.90 | +0.29 | +2.33% | +0.26% |
| 2010s | 2010 to 2019 | \$13.12 | \$13.28 | +0.16 | +1.26% | +0.14% |
| 2020s | 2020 to 2025 | \$13.54 | \$14.31 | +0.77 | +5.70% | +1.12% |

Table 9: Texas real median wage changes by decade {.table}

In the 2020s, the Texas real median changed from \$13.54 in 2020 to
\$14.31 in 2025, a +5.7% change. These are descriptive endpoint
comparisons, not evidence of a policy effect. The largest observed real
percentage increase within a decade was in the 2020s (+5.7%); the
largest nominal percentage increase was in the 2020s (+32.5%). The
Houston extract contains only 2022-2025, not a full decade.

## Table 10: Real median wage changes

The table gives both measures plotted in Figures 3 and 4. It also gives
the increase from each year’s median **to** the 2025 median, calculated
as `100 * (2025 real median / year's real median - 1)`. This is not
simply the opposite of the deviation from 2025 because its denominator
is different. An em dash means there is no previous-year observation in
the extract.

``` r

format_change <- function(x) ifelse(is.na(x), "\u2014", sprintf("%+.2f%%", x))
median_change_table <- data.frame(
  Year = median_changes$year,
  Area = as.character(median_changes$region),
  `Real median` = sprintf("$%.2f", median_changes$median),
  `Change from prior year` = format_change(median_changes$annual_change),
  `Deviation from 2025` = format_change(median_changes$versus_2025),
  `Change to 2025` = format_change(median_changes$rise_to_2025),
  check.names = FALSE
)
knitr::kable(median_change_table, format = "html", row.names = FALSE,
             caption = "Real median hourly wages and changes, May 2026 dollars")
```

| Year | Area | Real median | Change from prior year | Deviation from 2025 | Change to 2025 |
|---:|:---|:---|:---|:---|:---|
| 1998 | Texas statewide | \$12.58 | — | -12.13% | +13.80% |
| 1999 | Texas statewide | \$12.97 | +3.08% | -9.42% | +10.40% |
| 2000 | Texas statewide | \$12.60 | -2.79% | -11.94% | +13.56% |
| 2001 | Texas statewide | \$12.48 | -0.95% | -12.78% | +14.65% |
| 2002 | Texas statewide | \$12.53 | +0.32% | -12.49% | +14.28% |
| 2003 | Texas statewide | \$12.24 | -2.31% | -14.51% | +16.98% |
| 2004 | Texas statewide | \$11.94 | -2.38% | -16.55% | +19.83% |
| 2005 | Texas statewide | \$11.71 | -2.00% | -18.22% | +22.28% |
| 2006 | Texas statewide | \$11.57 | -1.17% | -19.18% | +23.73% |
| 2007 | Texas statewide | \$11.99 | +3.65% | -16.23% | +19.38% |
| 2008 | Texas statewide | \$12.10 | +0.89% | -15.48% | +18.32% |
| 2009 | Texas statewide | \$12.90 | +6.61% | -9.90% | +10.98% |
| 2010 | Texas statewide | \$13.12 | +1.71% | -8.35% | +9.12% |
| 2011 | Texas statewide | \$12.93 | -1.41% | -9.65% | +10.68% |
| 2012 | Texas statewide | \$12.89 | -0.32% | -9.94% | +11.04% |
| 2013 | Texas statewide | \$12.88 | -0.12% | -10.04% | +11.16% |
| 2014 | Texas statewide | \$12.69 | -1.43% | -11.33% | +12.77% |
| 2015 | Texas statewide | \$12.85 | +1.26% | -10.21% | +11.37% |
| 2016 | Texas statewide | \$12.90 | +0.40% | -9.85% | +10.92% |
| 2017 | Texas statewide | \$12.95 | +0.39% | -9.50% | +10.49% |
| 2018 | Texas statewide | \$12.85 | -0.77% | -10.19% | +11.35% |
| 2019 | Texas statewide | \$13.28 | +3.33% | -7.20% | +7.76% |
| 2020 | Texas statewide | \$13.54 | +1.95% | -5.39% | +5.70% |
| 2021 | Texas statewide | \$13.53 | -0.07% | -5.46% | +5.77% |
| 2022 | Texas statewide | \$12.97 | -4.18% | -9.41% | +10.38% |
| 2023 | Texas statewide | \$14.77 | +13.87% | +3.16% | -3.06% |
| 2024 | Texas statewide | \$14.63 | -0.93% | +2.21% | -2.16% |
| 2025 | Texas statewide | \$14.31 | -2.16% | +0.00% | +0.00% |
| 2022 | Houston MSA | \$12.74 | — | -13.95% | +16.22% |
| 2023 | Houston MSA | \$14.78 | +16.01% | -0.18% | +0.18% |
| 2024 | Houston MSA | \$14.62 | -1.07% | -1.25% | +1.26% |
| 2025 | Houston MSA | \$14.80 | +1.26% | +0.00% | +0.00% |

Real median hourly wages and changes, May 2026 dollars {.table}
