# Harris County child care employment before and after COVID-19

## Data and definitions

This analysis uses the package’s monthly Texas Labor Market Information
[QCEW data](https://texaslmi.com/LMIbyCategory/QCEW) for Harris County
child care services (NAICS 624410). The all-ownership series counts
covered jobs in the pay period including the 12th of each month. It does
not count all informal or self-employed workers and does not measure
child care capacity or enrollment. The underlying data are a downloaded
snapshot and may be revised. See
[`?texaslmi_qcew_month_employment`](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/texaslmi_qcew_month_employment.md)
for details.

The source rows are sorted by calendar month before plotting. February
2020 is the last month before the initial decline in this series. We
define recovery as the first later month with employment at least as
high as in February 2020, and the pandemic trough as the lowest monthly
employment between that baseline and recovery. Recovery time is the
number of elapsed calendar months from February 2020.

``` r

data("texaslmi_qcew_month_employment", package = "PrjHarrisChildCare")
employment <- as.data.frame(texaslmi_qcew_month_employment)
employment$date <- as.Date(sprintf(
  "%s-%02d-01", employment$year, employment$month_of_year
))
employment <- employment[order(employment$date), ]
employment$period_index <- calendar_period_index(
  employment$year, employment$month_of_year, "month"
)

if (anyNA(employment$date) || anyNA(employment$month_employment) ||
    anyDuplicated(employment$date) ||
    !identical(employment$date, seq(min(employment$date),
                                    max(employment$date), by = "month"))) {
  stop("The monthly employment series must contain one nonmissing observation per month.")
}

baseline_date <- as.Date("2020-02-01")
recovery_summary <- pandemic_recovery_summary(
  employment,
  baseline_date,
  date_col = "date",
  value_col = "month_employment"
)
baseline <- recovery_summary$baseline
trough <- recovery_summary$trough
recovery <- recovery_summary$recovery
jobs_lost <- recovery_summary$net_lost
percent_lost <- recovery_summary$percent_lost
recovery_months <- recovery_summary$elapsed_periods
```

## Figure 1: Monthly employment over time

The shaded intervals identify calendar decades, beginning in January of
years ending in zero. The black line marks the March 2020 “Stay Home,
Work Safe” order, and the red line marks the June 2023 start of Early
Reach (ER). These markers provide context and do not establish that
either the program or a judge caused a change in employment. The dashed
horizontal line starts at the February 2020 baseline and extends to the
last available observation.

``` r

employment_plot(min(employment$date)) +
  labs(title = "Harris County child care employment",
       subtitle = "Full monthly series")
```

![Monthly Harris County child care employment from 1990 through the
latest observation, shaded by decade with event
markers.](monthly_employment_files/figure-html/full-history-1.png)

The series increased from 7,125 jobs in January 1990 to 13,692 in June
2026, despite substantial month-to-month fluctuations and the sharp
pandemic-era decline.

## Figure 2: The pandemic decline and recovery

``` r

employment_plot(as.Date("2016-01-01")) +
  geom_point(
    data = rbind(trough, recovery), aes(x = date, y = month_employment),
    colour = "#22577A", size = 2
  ) +
  annotate(
    "label", x = as.Date("2017-08-01"), y = trough$month_employment * 0.95,
    label = sprintf("Fall: %.1f%%\n(%.2f thousand jobs)",
                    percent_lost, jobs_lost / 1000),
    hjust = 0, size = 3.3
  ) +
  annotate(
    "segment", x = as.Date("2019-08-01"), y = trough$month_employment * 0.95,
    xend = trough$date, yend = trough$month_employment,
    arrow = grid::arrow(length = grid::unit(0.12, "inches")), colour = "#444444"
  ) +
  annotate(
    "label", x = as.Date("2020-01-01"), y = baseline$month_employment * 1.12,
    label = sprintf("First recovery: %s\n%d months from baseline",
                    format(recovery$date, "%b %Y"), recovery_months),
    hjust = 0, size = 3.3
  ) +
  annotate(
    "segment", x = as.Date("2022-10-01"), y = baseline$month_employment * 1.12,
    xend = recovery$date, yend = recovery$month_employment,
    arrow = grid::arrow(length = grid::unit(0.12, "inches")), colour = "#444444"
  ) +
  labs(title = "Harris County child care employment since 2016",
       subtitle = "Pandemic decline and first return to the pre-fall level")
```

![Monthly Harris County child care employment since 2016, annotated with
the pandemic decline and the first recovery to the February 2020
level.](monthly_employment_files/figure-html/recent-history-1.png)

Employment declined from 13,719 in February 2020 to 9,343 in April 2020,
a fall of 4,376 jobs (4.38 thousand), or 31.9%. Employment first reached
or exceeded the pre-fall level in May 2023, at 13,768 jobs, 39 months
after February 2020. A first return to the baseline does not imply that
employment remained above it thereafter: the latest observation is below
the February 2020 level.

## Table 1: Employment changes across county-judge eras

The table compares the first and last available monthly employment
observations assigned to each judge’s term. Monthly QCEW employment
refers to the pay period including the 12th, so each observation is
assigned to the judge in office on the 12th. In particular, March 2007
is assigned to Ed Emmett because his term began on March 6. Total
percentage change is relative to the first observed month in that era.
The average monthly percentage change is the compounded endpoint rate:
`100 * ((end employment / start employment)^(1 / elapsed months) - 1)`.
It is not a regression estimate or an arithmetic average of
month-to-month percentage changes.

The QCEW series starts in January 1990, so the Jon Lindsay row covers
only the available portion of his term. The latest data may not extend
through the end of Lina Hidalgo’s term; the table uses the latest month
in the current data snapshot.

``` r

era_table <- data.frame(
  Judge = paste0(
    as.character(era_summary$judge), "<br><small>",
    format(era_summary$start_date, "%b %Y"), " to ",
    format(era_summary$end_date, "%b %Y"), "</small>"
  ),
  `Start employment` = format(era_summary$start_value, big.mark = ",",
                              trim = TRUE),
  `End employment` = format(era_summary$end_value, big.mark = ",",
                            trim = TRUE),
  `Net change (jobs)` = paste0(
    ifelse(era_summary$net_change >= 0, "+", "-"),
    format(abs(era_summary$net_change), big.mark = ",", trim = TRUE)
  ),
  `Total change` = sprintf("%+.1f%%", era_summary$percent_change),
  `Average monthly change (%)` =
    sprintf("%+.2f%%", era_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(
  era_table,
  format = "html",
  col.names = c("County judge and observed period", "Start employment",
                "End employment", "Net change (jobs)", "Total change",
                "Average monthly change (%)"),
  align = c("l", "r", "r", "r", "r", "r"),
  escape = FALSE,
  caption = "Endpoint employment changes over the observed portion of each judge's term"
)
```

[TABLE]

Endpoint employment changes over the observed portion of each judge’s
term {.table}

Across the observed eras, employment ranged from 7,125 to 13,692 jobs at
the term endpoints. The largest net gain occurred during Ed Emmett
(2,531 jobs), while the largest percentage increase was during Ed Emmett
(24.0%). The fastest average monthly change was during Jon Lindsay (22.4
jobs per month). These descriptive endpoint comparisons span different
lengths of time and do not attribute employment changes to a judge or
policy.

## Table 2: Employment changes by decade

Each row compares the first and last available months within a calendar
decade. The 2020s are incomplete; changes across decade boundaries are
not included. The compounded monthly rate uses elapsed months between
endpoints.

``` r

decade_table <- data.frame(
  Decade = decade_summary$decade,
  `Observed months` = paste(format(decade_summary$start_date, "%b %Y"), "to",
                            format(decade_summary$end_date, "%b %Y")),
  `Start employment` = format(decade_summary$start_value, big.mark = ",", trim = TRUE),
  `End employment` = format(decade_summary$end_value, big.mark = ",", trim = TRUE),
  `Net change (jobs)` = sprintf("%+d", decade_summary$net_change),
  `Total change` = sprintf("%+.1f%%", decade_summary$percent_change),
  `Average monthly change (%)` =
    sprintf("%+.2f%%", decade_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(decade_table, format = "html", row.names = FALSE,
             caption = "Employment endpoint changes within calendar decades")
```

| Decade | Observed months | Start employment | End employment | Net change (jobs) | Total change | Average monthly change (%) |
|:---|:---|:---|:---|:---|:---|:---|
| 1990s | Jan 1990 to Dec 1999 | 7,125 | 9,125 | +2000 | +28.1% | +0.21% |
| 2000s | Jan 2000 to Dec 2009 | 9,079 | 11,132 | +2053 | +22.6% | +0.17% |
| 2010s | Jan 2010 to Dec 2019 | 11,089 | 13,424 | +2335 | +21.1% | +0.16% |
| 2020s | Jan 2020 to Jun 2026 | 13,479 | 13,692 | +213 | +1.6% | +0.02% |

Employment endpoint changes within calendar decades {.table}

In the 2020s, employment changed from 13,479 in January 2020 to 13,692
in June 2026, a +1.6% change. These are descriptive endpoints, not
decade-wide averages or causal effects. The largest net increase within
an observed decade was in the 2010s (+2335 jobs); the largest percentage
increase was in the 1990s (+28.1%).
