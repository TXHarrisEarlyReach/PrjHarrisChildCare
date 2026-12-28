# Harris County child care establishments before and after COVID-19

## Data and definitions

This analysis uses the quarterly Texas Labor Market Information [QCEW
data](https://texaslmi.com/LMIbyCategory/QCEW) for Harris County child
care services (NAICS 624410). The package dataset retains the
all-ownership aggregate from the snapshot downloaded on December 22,
2026; the source values may be revised. An establishment is an employer
worksite, not necessarily a separate firm: a firm can operate multiple
establishments. These counts do not measure child care slots,
enrollment, quality, temporary closures, or every informal or
self-employed provider. They are counts of covered establishments
classified in the child care industry, not counts of jobs. See
[`?texaslmi_qcew_quarter_establishmentswages`](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/texaslmi_qcew_quarter_establishmentswages.md)
for the dataset and sources.

The observations are sorted by calendar quarter. Each quarterly count is
plotted on the **15th of its middle month**, a display convention that
does not imply the count was measured on that day. For the pandemic-era
comparison, 2020 Q1 is the quarter immediately before the observed Q2
decline. It is **not a fully pre-pandemic baseline**: Q1 includes the
March 2020 order. The last complete quarter before that order is 2019
Q4. We measure the trough after 2020 Q1 and before the first later
quarter at or above the Q1 level; recovery time is the number of elapsed
quarters.

``` r

data("texaslmi_qcew_quarter_establishmentswages", package = "PrjHarrisChildCare")
establishments <- as.data.frame(texaslmi_qcew_quarter_establishmentswages)
establishments$year <- as.integer(establishments$year)
if (anyNA(establishments$year) || anyNA(establishments$quarter_number) ||
    any(!establishments$quarter_number %in% 1:4) ||
    anyNA(establishments$area) || any(establishments$area != "Harris") ||
    anyNA(establishments$industry_code) ||
    any(establishments$industry_code != "624410") ||
    anyNA(establishments$establishments) ||
    any(!is.finite(establishments$establishments)) ||
    any(establishments$establishments < 0)) {
  stop("The quarterly data must contain valid years, quarters, and establishment counts.")
}
establishments$date <- as.Date(sprintf(
  "%04d-%02d-15", establishments$year,
  (establishments$quarter_number - 1L) * 3L + 2L
))
establishments <- establishments[order(establishments$date), ]
establishments$quarter_index <- calendar_period_index(
  establishments$year, establishments$quarter_number, "quarter"
)
if (anyDuplicated(establishments$quarter_index) ||
    any(diff(establishments$quarter_index) != 1L)) {
  stop("The establishment series must contain one observation per consecutive quarter.")
}

quarter_label <- function(date) calendar_period_label(date, "quarter")
pre_pandemic <- establishments[
  establishments$year == 2019L & establishments$quarter_number == 4L, ]
recovery_summary <- pandemic_recovery_summary(
  establishments,
  as.Date("2020-02-15"),
  date_col = "date",
  value_col = "establishments"
)
baseline <- recovery_summary$baseline
trough <- recovery_summary$trough
recovery <- recovery_summary$recovery
decline_period <- recovery_summary$decline_period
establishments_lost <- recovery_summary$net_lost
percent_lost <- recovery_summary$percent_lost
recovery_quarters <- recovery_summary$elapsed_periods

covid_onset <- baseline
covid_immediately_next <- establishments[
  establishments$quarter_index == covid_onset$quarter_index + 1L, ]
if (nrow(covid_immediately_next) != 1L) {
  stop("The quarter immediately following 2020 Q1 is required.")
}
covid_immediate_change <- covid_immediately_next$establishments -
  covid_onset$establishments

quarter_interval <- 13L
same_length_before_index <- covid_onset$quarter_index - quarter_interval
same_length_before <- establishments[
  establishments$quarter_index == same_length_before_index, ]
early_reach_quarter_index <- 4L * 2023L + 2L
early_reach_onset <- establishments[
  establishments$quarter_index == early_reach_quarter_index, ]
if (nrow(same_length_before) != 1L || nrow(early_reach_onset) != 1L) {
  stop("The comparable pre-COVID and Early Reach interval quarters are required.")
}
pre_onset_change <- covid_onset$establishments -
  same_length_before$establishments
onset_to_er_change <- early_reach_onset$establishments -
  covid_onset$establishments

first_post_er <- establishments[
  establishments$quarter_index == early_reach_quarter_index + 1L, ]
post_er_period <- establishments[
  establishments$quarter_index >= early_reach_quarter_index + 1L &
    establishments$year <= 2026L, ]
if (nrow(first_post_er) != 1L || nrow(post_er_period) == 0L) {
  stop("Post-Early-Reach quarterly observations are required.")
}
post_er_peak <- post_er_period[
  which.max(post_er_period$establishments), ]
post_er_increase <- post_er_peak$establishments -
  first_post_er$establishments
pre_er_quarter <- establishments[
  establishments$quarter_index == early_reach_quarter_index - 1L, ]
if (nrow(pre_er_quarter) != 1L) {
  stop("The quarter before Early Reach implementation is required.")
}
pre_to_peak_increase <- post_er_peak$establishments -
  pre_er_quarter$establishments

lina_start <- establishments[
  establishments$year == 2019L & establishments$quarter_number == 1L, ]
lina_latest <- tail(establishments, 1)
if (nrow(lina_start) != 1L) {
  stop("The first Lina Hidalgo-era 2019 quarter is required.")
}
lina_first_half <- baseline$establishments - lina_start$establishments
lina_net_change <- lina_latest$establishments - lina_start$establishments
lina_total_change <- 100 * lina_net_change / lina_start$establishments
```

## Key findings

1.  **Unlike employment, the establishment series showed no sharp
    pandemic fall.** It recorded only a small, net four-establishment
    decline from 2020 Q1 to the immediately following quarter, and it
    reached 900 or more again in 2020 Q3.
2.  **The COVID-onset quarter to the start of Early Reach was a flat
    period after a long rising trend.** Establishments rose by 47 from
    2016 Q4 to 2020 Q1, the matching 13-quarter interval. From 2020 Q1
    to 2023 Q2, the change was only -4 establishments.
3.  **The post-Early-Reach period produced a temporary rise before a
    stable range.** From the first complete quarter after ER
    implementation, 2023 Q3, to the series peak in 2024 Q3,
    establishments increased +15 to
4.  From the immediately preceding quarter, 2023 Q1, to that peak was
    +28 establishments, approximately 25-30.

These findings describe the observed count in the child care services
industry. They do not establish that COVID-19 or Early Reach caused a
change, because quarterly establishment counts are endpoint observations
and no counterfactual is available.

## Figure 1: Quarterly establishments over time

Shading identifies calendar decades. The black vertical line marks the
March 2020 “Stay Home, Work Safe” order, and the red line marks the June
2023 start of Early Reach. The dashed horizontal line starts at the 2020
Q1 pre-decline level and extends to the last observation. These lines
and events provide context, not evidence that a policy or judge caused
changes in establishments. Quarterly observations cannot pinpoint
changes within a quarter.

``` r

establishment_plot(min(establishments$date)) +
  labs(title = "Harris County child care establishments",
       subtitle = "Full quarterly series")
```

![Quarterly Harris County child care establishment counts from 1990
through the latest observation, shaded by decade with event
markers.](quarterly_establishments_files/figure-html/full-history-1.png)

The series increased from 368 establishments in 1990 Q1 to 926 in 2026
Q2. These are covered worksite counts, not the number of children served
or available child care places.

## Figure 2: The pandemic-era decline and recovery

``` r

establishment_plot(as.Date("2016-02-15")) +
  geom_point(
    data = rbind(trough, recovery), aes(x = date, y = establishments),
    colour = "#22577A", size = 2
  ) +
  annotate(
    "label", x = as.Date("2017-01-01"), y = trough$establishments * 0.91,
    label = sprintf("Fall: %.1f%%\n(%s establishments)",
                    percent_lost, format(establishments_lost, big.mark = ",")),
    hjust = 0, size = 3.3
  ) +
  annotate(
    "segment", x = as.Date("2018-06-01"), y = trough$establishments * 0.91,
    xend = trough$date, yend = trough$establishments,
    arrow = grid::arrow(length = grid::unit(0.12, "inches")), colour = "#444444"
  ) +
  annotate(
    "label", x = as.Date("2021-05-01"), y = baseline$establishments * 1.06,
    label = sprintf("First return: %s\n%d quarters from 2020 Q1",
                    quarter_label(recovery$date), recovery_quarters),
    hjust = 0, size = 3.3
  ) +
  annotate(
    "segment", x = as.Date("2021-05-01"), y = baseline$establishments * 1.06,
    xend = recovery$date, yend = recovery$establishments,
    arrow = grid::arrow(length = grid::unit(0.12, "inches")), colour = "#444444"
  ) +
  labs(title = "Harris County child care establishments since 2016",
       subtitle = "Pandemic-era decline and first return to the 2020 Q1 level")
```

![Quarterly Harris County child care establishment counts since 2016,
annotated with the 2020 decline and first return to the 2020 Q1
level.](quarterly_establishments_files/figure-html/recent-history-1.png)

The last fully pre-pandemic quarter, 2019 Q4, recorded 886
establishments. The count was 900 in 2020 Q1, then fell to 896 in 2020
Q2: a net decline of 4 establishments, or 0.4%. It first reached or
exceeded the Q1 level in 2020 Q3, with 906 establishments, 2 quarters
after 2020 Q1. The count did not fall below the 2019 Q4 level during
this decline. A net change in counts is not a count of individual
closures, and first return does not imply the series stayed above the
baseline: the latest observation is at or above the 2020 Q1 level.

The exact change in the quarter after 2020 Q1 was -4 establishments.
Thus the pandemic onset quarter cannot be described as a sharp drop in
the same way as monthly employment. In contrast, the preceding
13-quarter period from 2016 Q4 to 2020 Q1 added 47 establishments, while
the same-length interval from the onset quarter to 2023 Q2 was nearly
flat, changing -4. That pause broke the prior upward trend.

Early Reach began during 2023 Q2. The first complete later quarter was
2023 Q3, with 916 establishments. The series then rose to 931 in 2024
Q3, an increase of +15 establishments from 2023 Q3. Relative to 2023 Q1,
immediately before the implementation period, the peak was +28
establishments higher. It remained at a relatively high level afterward
rather than continuing to increase steadily: the latest 2026 Q2 count
was 926.

## Table 1: Establishment changes across county-judge eras

Each quarterly observation is assigned to the judge in office on the
15th of the quarter’s middle month, solely as a consistent assignment
convention. For example, 2007 Q1 is assigned to Robert Eckels because
February 15 precedes the March 6 transition; the quarter itself spans
both tenures. The table compares the first and last available counts
assigned to each judge. Total percentage change is relative to the first
observed quarter. The average quarterly percentage change is the
compounded endpoint rate:
`100 * ((end count / start count)^(1 / elapsed quarters) - 1)`. It is
not an arithmetic average of quarter-to-quarter percentage changes or a
regression estimate.

The series begins in 1990 Q1, partway through Jon Lindsay’s term; the
latest snapshot may not extend through the end of Lina Hidalgo’s term.
Observations spanning different term lengths should not be interpreted
as evidence of a judge’s or policy’s causal effect.

Across Lina Hidalgo’s observed period, covered establishments increased
from 876 in 2019 Q1 to 926 in 2026 Q2, a net gain of 50 establishments
or 5.7%. Of that total, roughly the first half occurred by the 2020 Q1
onset, with a gain of 24; the remainder accumulated later. The post-ER
rise brought the series from 916 in 2023 Q3 to the 931 peak in 2024 Q3.
This is a slower observed pace than Ed Emmett’s era, during which the
establishment count rose from 770 to 870, at 2.17 establishments per
quarter on the endpoint convention used by the table.

``` r

era_table <- data.frame(
  Judge = paste0(
    as.character(era_summary$judge), "<br><small>",
    vapply(era_summary$start_date, quarter_label, character(1)), " to ",
    vapply(era_summary$end_date, quarter_label, character(1)), "</small>"
  ),
  `Start establishments` = format(era_summary$start_value, big.mark = ",",
                                   trim = TRUE),
  `End establishments` = format(era_summary$end_value, big.mark = ",",
                                 trim = TRUE),
  `Net change` = paste0(
    ifelse(era_summary$net_change >= 0, "+", "-"),
    format(abs(era_summary$net_change), big.mark = ",", trim = TRUE)
  ),
  `Total change` = sprintf("%+.1f%%", era_summary$percent_change),
  `Average quarterly change (%)` =
    sprintf("%+.2f%%", era_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(
  era_table,
  format = "html",
  row.names = FALSE,
  col.names = c("County judge and observed period", "Start establishments",
                "End establishments", "Net change", "Total change",
                "Average quarterly change (%)"),
  align = c("l", "r", "r", "r", "r", "r"),
  escape = FALSE,
  caption = "Endpoint establishment changes over the observed portion of each judge's term"
)
```

[TABLE]

Endpoint establishment changes over the observed portion of each judge’s
term {.table}

The largest net gain occurred during Robert Eckels (216 establishments),
and the largest total percentage increase during Jon Lindsay (50.3%).
The largest average quarterly increase in count occurred during Jon
Lindsay (9.7 establishments per quarter). These describe endpoints and
do not attribute changes to a judge or policy.

## Table 2: Establishment changes by decade

Each row uses the first and last observed quarters within a calendar
decade; the 2020s are incomplete. Changes across decade boundaries are
not included. The compounded rate uses the number of elapsed quarters.

``` r

decade_table <- data.frame(
  Decade = decade_summary$decade,
  `Observed quarters` = paste(
    vapply(decade_summary$start_date, quarter_label, character(1)), "to",
    vapply(decade_summary$end_date, quarter_label, character(1))),
  `Start establishments` = format(decade_summary$start_value, big.mark = ",", trim = TRUE),
  `End establishments` = format(decade_summary$end_value, big.mark = ",", trim = TRUE),
  `Net change` = sprintf("%+d", decade_summary$net_change),
  `Total change` = sprintf("%+.1f%%", decade_summary$percent_change),
  `Average quarterly change (%)` =
    sprintf("%+.2f%%", decade_summary$average_period_percent_change),
  check.names = FALSE
)
knitr::kable(decade_table, format = "html", row.names = FALSE,
             caption = "Establishment endpoint changes within calendar decades")
```

| Decade | Observed quarters | Start establishments | End establishments | Net change | Total change | Average quarterly change (%) |
|:---|:---|:---|:---|:---|:---|:---|
| 1990s | 1990 Q1 to 1999 Q4 | 368 | 665 | +297 | +80.7% | +1.53% |
| 2000s | 2000 Q1 to 2009 Q4 | 673 | 784 | +111 | +16.5% | +0.39% |
| 2010s | 2010 Q1 to 2019 Q4 | 789 | 886 | +97 | +12.3% | +0.30% |
| 2020s | 2020 Q1 to 2026 Q2 | 900 | 926 | +26 | +2.9% | +0.11% |

Establishment endpoint changes within calendar decades {.table}

In the 2020s, the count changed from 900 in 2020 Q1 to 926 in 2026 Q2, a
+2.9% change. These are net endpoint changes, not openings, closures, or
causal effects. The largest net increase within an observed decade was
in the 1990s (+297 establishments); the largest percentage increase was
in the 1990s (+80.7%).

## Table 3: Quarterly establishments and employment during Lina Hidalgo’s tenure

This table lists each available quarter from 2019 Q1, the first quarter
of Lina Hidalgo’s tenure, through the latest observation. QCEW’s
quarterly average employment is the average of the three monthly
covered-employment counts; it is a count of covered jobs, not
necessarily unique workers.

``` r

lina_quarters <- establishments[
  establishments$date >= as.Date("2019-01-01") &
    establishments$date < as.Date("2027-01-01"),
  c("date", "establishments", "average_employment")
]
if (nrow(lina_quarters) == 0L || anyNA(lina_quarters$average_employment)) {
  stop("Lina Hidalgo-era quarterly establishment and employment data are required.")
}
lina_quarter_table <- data.frame(
  Quarter = vapply(lina_quarters$date, quarter_label, character(1)),
  Establishments = format(lina_quarters$establishments, big.mark = ",",
                          trim = TRUE),
  `Employed workers (quarterly average)` =
    format(lina_quarters$average_employment, big.mark = ",", trim = TRUE),
  check.names = FALSE
)
knitr::kable(
  lina_quarter_table,
  format = "html",
  row.names = FALSE,
  align = c("l", "r", "r"),
  caption = "Quarterly child care establishments and average covered employment during Lina Hidalgo's tenure"
)
```

| Quarter | Establishments | Employed workers (quarterly average) |
|:--------|---------------:|-------------------------------------:|
| 2019 Q1 |            876 |                               13,324 |
| 2019 Q2 |            879 |                               13,599 |
| 2019 Q3 |            899 |                               13,580 |
| 2019 Q4 |            886 |                               13,505 |
| 2020 Q1 |            900 |                               13,457 |
| 2020 Q2 |            896 |                               10,163 |
| 2020 Q3 |            906 |                               10,481 |
| 2020 Q4 |            911 |                               10,768 |
| 2021 Q1 |            903 |                               10,684 |
| 2021 Q2 |            894 |                               11,188 |
| 2021 Q3 |            897 |                               11,615 |
| 2021 Q4 |            894 |                               11,769 |
| 2022 Q1 |            904 |                               11,839 |
| 2022 Q2 |            901 |                               12,780 |
| 2022 Q3 |            906 |                               13,261 |
| 2022 Q4 |            904 |                               13,203 |
| 2023 Q1 |            903 |                               13,356 |
| 2023 Q2 |            896 |                               13,766 |
| 2023 Q3 |            916 |                               13,678 |
| 2023 Q4 |            922 |                               13,631 |
| 2024 Q1 |            923 |                               13,616 |
| 2024 Q2 |            929 |                               13,951 |
| 2024 Q3 |            931 |                               13,753 |
| 2024 Q4 |            919 |                               13,647 |
| 2025 Q1 |            926 |                               13,524 |
| 2025 Q2 |            923 |                               13,703 |
| 2025 Q3 |            918 |                               13,421 |
| 2025 Q4 |            917 |                               13,308 |
| 2026 Q1 |            930 |                               13,487 |
| 2026 Q2 |            926 |                               13,616 |

Quarterly child care establishments and average covered employment
during Lina Hidalgo’s tenure {.table}

## Table 4: Quarterly establishments and employment in the 2020s

This table uses the same measures as Table 3, beginning in 2020 Q1
rather than at the start of a judge’s term. The decade is incomplete.

``` r

decade_quarters <- establishments[
  establishments$date >= as.Date("2020-01-01") &
    establishments$date < as.Date("2030-01-01"),
  c("date", "establishments", "average_employment")
]
if (!nrow(decade_quarters) || anyNA(decade_quarters$average_employment)) {
  stop("2020s quarterly establishment and employment data are required.")
}
decade_quarter_table <- data.frame(
  Quarter = vapply(decade_quarters$date, quarter_label, character(1)),
  Establishments = format(decade_quarters$establishments, big.mark = ",",
                          trim = TRUE),
  `Employed workers (quarterly average)` =
    format(decade_quarters$average_employment, big.mark = ",", trim = TRUE),
  check.names = FALSE
)
knitr::kable(
  decade_quarter_table, format = "html", row.names = FALSE,
  align = c("l", "r", "r"),
  caption = "Quarterly child care establishments and average covered employment in the 2020s"
)
```

| Quarter | Establishments | Employed workers (quarterly average) |
|:--------|---------------:|-------------------------------------:|
| 2020 Q1 |            900 |                               13,457 |
| 2020 Q2 |            896 |                               10,163 |
| 2020 Q3 |            906 |                               10,481 |
| 2020 Q4 |            911 |                               10,768 |
| 2021 Q1 |            903 |                               10,684 |
| 2021 Q2 |            894 |                               11,188 |
| 2021 Q3 |            897 |                               11,615 |
| 2021 Q4 |            894 |                               11,769 |
| 2022 Q1 |            904 |                               11,839 |
| 2022 Q2 |            901 |                               12,780 |
| 2022 Q3 |            906 |                               13,261 |
| 2022 Q4 |            904 |                               13,203 |
| 2023 Q1 |            903 |                               13,356 |
| 2023 Q2 |            896 |                               13,766 |
| 2023 Q3 |            916 |                               13,678 |
| 2023 Q4 |            922 |                               13,631 |
| 2024 Q1 |            923 |                               13,616 |
| 2024 Q2 |            929 |                               13,951 |
| 2024 Q3 |            931 |                               13,753 |
| 2024 Q4 |            919 |                               13,647 |
| 2025 Q1 |            926 |                               13,524 |
| 2025 Q2 |            923 |                               13,703 |
| 2025 Q3 |            918 |                               13,421 |
| 2025 Q4 |            917 |                               13,308 |
| 2026 Q1 |            930 |                               13,487 |
| 2026 Q2 |            926 |                               13,616 |

Quarterly child care establishments and average covered employment in
the 2020s {.table}
