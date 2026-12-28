# Harris County child care workers per establishment

## Data and definitions

This analysis uses the quarterly Harris County Texas Labor Market
Information [QCEW data](https://texaslmi.com/LMIbyCategory/QCEW) for
child care services (NAICS 624410). The variable analyzed here is the
derived ratio

``` math
\text{workers per establishment} =
\frac{\text{quarterly average employment}}
{\text{quarterly employer establishments}}.
```

Both inputs come from the same quarterly all-ownership QCEW record.
`average_employment` is the quarterly average of the three monthly
employment counts, while `establishments` is the number of covered
employer worksites. The ratio is therefore an average
covered-job-to-establishment measure, not a count of unique employees, a
count of direct-care staff, or a child-to-worker ratio. It does not
describe self-employed or informal providers excluded from the QCEW
coverage. See
[`?texaslmi_qcew_quarter_establishmentswages`](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/texaslmi_qcew_quarter_establishmentswages.md)
for source and coverage details.

``` r

data("texaslmi_qcew_quarter_establishmentswages", package = "PrjHarrisChildCare")
workers <- as.data.frame(texaslmi_qcew_quarter_establishmentswages)
workers$year <- as.integer(workers$year)
if (anyNA(workers$year) || anyNA(workers$quarter_number) ||
    any(!workers$quarter_number %in% 1:4) ||
    anyNA(workers$area) || any(workers$area != "Harris") ||
    anyNA(workers$industry_code) || any(workers$industry_code != "624410") ||
    anyNA(workers$average_employment) ||
    anyNA(workers$establishments) ||
    any(workers$establishments <= 0) ||
    anyNA(workers$workers_per_establishment) ||
    any(!is.finite(workers$workers_per_establishment)) ||
    any(workers$workers_per_establishment < 0)) {
  stop("The quarterly data must contain valid workers-per-establishment values.")
}
workers$date <- as.Date(sprintf(
  "%04d-%02d-15", workers$year,
  (workers$quarter_number - 1L) * 3L + 2L
))
workers <- workers[order(workers$date), ]
workers$quarter_index <- calendar_period_index(
  workers$year, workers$quarter_number, "quarter"
)
if (anyDuplicated(workers$quarter_index) ||
    any(diff(workers$quarter_index) != 1L) ||
    any(abs(workers$workers_per_establishment -
            workers$average_employment / workers$establishments) > 1e-10)) {
  stop("The worker-per-establishment series must be complete and equal to the exact ratio.")
}

quarter_label <- function(date) calendar_period_label(date, "quarter")
recovery_summary <- pandemic_recovery_summary(
  workers,
  as.Date("2020-02-15"),
  date_col = "date",
  value_col = "workers_per_establishment"
)
baseline <- recovery_summary$baseline
trough <- recovery_summary$trough
recovery <- recovery_summary$recovery
ratio_lost <- recovery_summary$net_lost
percent_lost <- recovery_summary$percent_lost
recovery_quarters <- recovery_summary$elapsed_periods

covid_onset <- baseline
covid_immediately_next <- workers[
  workers$quarter_index == covid_onset$quarter_index + 1L, ]
if (nrow(covid_immediately_next) != 1L) {
  stop("The quarter immediately following 2020 Q1 is required.")
}
covid_immediate_change <- covid_immediately_next$workers_per_establishment -
  covid_onset$workers_per_establishment

early_reach_quarter_index <- 4L * 2023L + 2L
early_reach_onset <- workers[
  workers$quarter_index == early_reach_quarter_index, ]
if (nrow(early_reach_onset) != 1L) {
  stop("The Early Reach onset quarter is required.")
}
onset_to_er_change <- early_reach_onset$workers_per_establishment -
  covid_onset$workers_per_establishment

judges <- data.frame(
  judge = factor(
    c("Jon Lindsay", "Robert Eckels", "Ed Emmett", "Lina Hidalgo"),
    levels = c("Jon Lindsay", "Robert Eckels", "Ed Emmett", "Lina Hidalgo")
  ),
  start = as.Date(c("1975-01-01", "1995-01-01", "2007-03-06", "2019-01-01")),
  end = as.Date(c("1995-01-01", "2007-03-06", "2019-01-01", "2027-01-01"))
)
era_summary <- summarize_judge_eras(
  workers,
  judges,
  date_col = "date",
  value_col = "workers_per_establishment",
  index_col = "quarter_index"
)
era_summary$judge <- factor(era_summary$judge, levels = levels(judges$judge))
decades <- calendar_decades(workers$date)
decade_summary <- summarize_decades(
  workers, "date", "workers_per_establishment", "quarter_index"
)
```

## Key findings

1.  **The pandemic brought a sharp drop in covered workers per
    establishment.** The ratio fell from 14.95 in 2020 Q1 to 11.34 in
    2020 Q2, a decline of 3.61 workers per establishment or 24.1%.
2.  **The ratio recovered by the post-pandemic period, while remaining
    below the earliest and latest series peaks.** It first reached or
    exceeded the 2020 Q1 level in 2023 Q2, after 13 elapsed quarters.
3.  **County-judge-era changes describe endpoint averages, not causal
    effects.** The table below summarizes the first and last observed
    ratio in each judge’s available term and should be interpreted as an
    administrative QCEW trend.

## Figure 1: Workers per establishment over time

Shading identifies calendar decades. The black vertical line marks the
March 2020 “Stay Home, Work Safe” order and the red line marks the June
2023 start of Early Reach. The dashed horizontal line marks the 2020 Q1
ratio.

``` r

worker_plot(min(workers$date)) +
  labs(title = "Harris County child care workers per establishment",
       subtitle = "Full quarterly series")
```

![Quarterly Harris County covered workers per establishment from 1990
through the latest observation, shaded by decade with event
markers.](quarterly_worker_per_establishments_files/figure-html/full-history-1.png)

The first observation in the series is 19.56 workers per establishment
in 1990 Q1; the latest is 14.70 in 2026 Q2. These endpoint values and
the quarter-to-quarter movement summarize an administrative ratio, not
staffing requirements or individual provider-level caseloads.

## Figure 2: Pandemic decline and recovery

The recent-period chart annotates the ratio fall and the first return to
the 2020 Q1 level.

``` r

worker_plot(as.Date("2016-02-15")) +
  geom_label(
    data = trough,
    aes(x = date, y = workers_per_establishment,
        label = sprintf("Trough: %.2f\n-%.1f%%", workers_per_establishment,
                        percent_lost)),
    nudge_x = 500, nudge_y = -1.3,
    size = 3
  ) +
  geom_segment(
    data = trough,
    aes(x = date + 450, xend = date,
        y = workers_per_establishment - 1.1,
        yend = workers_per_establishment),
    arrow = grid::arrow(length = grid::unit(0.18, "cm")),
    colour = "#444444"
  ) +
  geom_label(
    data = recovery,
    aes(x = date, y = workers_per_establishment,
        label = sprintf("Recovery: %s\n%.2f workers/establishment",
                        quarter_label(date), workers_per_establishment)),
    nudge_x = -700, nudge_y = 1.4,
    size = 3
  ) +
  geom_segment(
    data = recovery,
    aes(x = date - 650, xend = date,
        y = workers_per_establishment + 1.2,
        yend = workers_per_establishment),
    arrow = grid::arrow(length = grid::unit(0.18, "cm")),
    colour = "#444444"
  ) +
  labs(title = "Harris County child care workers per establishment since 2016",
       subtitle = "Pandemic trough and first return to the 2020 Q1 ratio")
```

![Workers per establishment since 2016 with pandemic trough and recovery
annotations.](quarterly_worker_per_establishments_files/figure-html/recent-history-1.png)

From 14.95 in 2020 Q1, the ratio fell to 11.34 in 2020 Q2, a decrease of
3.61 or 24.1%. It first returned to at least the 2020 Q1 level in 2023
Q2, with 15.36 workers per establishment, 13 quarters after 2020 Q1. In
the immediately following quarter, the ratio changed -3.61. From 2020 Q1
to 2023 Q2, it changed +0.41.

## Table 1: Worker-per-establishment changes across county-judge eras

Each observation is assigned to the judge in office on the 15th of the
quarter’s middle month. The table uses the first and last available
ratios assigned to each judge. It reports the net change, total
percentage change, and compounded average quarterly percentage change.
The annual/term endpoint convention does not identify the effect of a
judge or policy.

``` r

era_table <- data.frame(
  Judge = paste0(
    as.character(era_summary$judge), "<br><small>",
    vapply(era_summary$start_date, quarter_label, character(1)), " to ",
    vapply(era_summary$end_date, quarter_label, character(1)), "</small>"
  ),
  `Start workers per establishment` =
    sprintf("%.2f", era_summary$start_value),
  `End workers per establishment` =
    sprintf("%.2f", era_summary$end_value),
  `Net change` = sprintf("%+.2f", era_summary$net_change),
  `Total change` = sprintf("%+.1f%%", era_summary$percent_change),
  `Average quarterly change (%)` =
    sprintf("%+.2f%%", era_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(
  era_table,
  format = "html",
  row.names = FALSE,
  col.names = c(
    "County judge and observed period",
    "Start workers per establishment",
    "End workers per establishment",
    "Net change",
    "Total change",
    "Average quarterly change (%)"
  ),
  align = c("l", "r", "r", "r", "r", "r"),
  escape = FALSE,
  caption = "Endpoint worker-per-establishment changes over the observed portion of each judge's term"
)
```

[TABLE]

Endpoint worker-per-establishment changes over the observed portion of
each judge’s term {.table}

The largest observed net endpoint change occurred during Jon Lindsay.
The table should be read as a description of QCEW employment and
establishment data, not as a measure of childcare worker quality, wages,
hours, or staffing requirements.

## Table 2: Worker-per-establishment changes by decade

The table compares the first and last available quarterly ratios within
each calendar decade. The 2020s are incomplete; changes across decade
boundaries are excluded. Average percentage changes are compounded over
elapsed quarters.

``` r

decade_table <- data.frame(
  Decade = decade_summary$decade,
  `Observed quarters` = paste(
    vapply(decade_summary$start_date, quarter_label, character(1)), "to",
    vapply(decade_summary$end_date, quarter_label, character(1))),
  `Start ratio` = sprintf("%.2f", decade_summary$start_value),
  `End ratio` = sprintf("%.2f", decade_summary$end_value),
  `Net change` = sprintf("%+.2f", decade_summary$net_change),
  `Total change` = sprintf("%+.1f%%", decade_summary$percent_change),
  `Average quarterly change (%)` =
    sprintf("%+.2f%%", decade_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(decade_table, format = "html", row.names = FALSE,
             caption = "Worker-per-establishment endpoint changes within calendar decades")
```

| Decade | Observed quarters | Start ratio | End ratio | Net change | Total change | Average quarterly change (%) |
|:---|:---|:---|:---|:---|:---|:---|
| 1990s | 1990 Q1 to 1999 Q4 | 19.56 | 13.90 | -5.66 | -28.9% | -0.87% |
| 2000s | 2000 Q1 to 2009 Q4 | 13.67 | 14.35 | +0.68 | +5.0% | +0.12% |
| 2010s | 2010 Q1 to 2019 Q4 | 14.21 | 15.24 | +1.03 | +7.3% | +0.18% |
| 2020s | 2020 Q1 to 2026 Q2 | 14.95 | 14.70 | -0.25 | -1.7% | -0.07% |

Worker-per-establishment endpoint changes within calendar decades
{.table}

In the 2020s, the ratio changed from 14.95 in 2020 Q1 to 14.70 in 2026
Q2, a -1.7% change. This aggregate ratio does not show changes at
individual establishments. The largest absolute endpoint change occurred
in the 1990s (-5.66 covered jobs per establishment).
