# Format a date as a calendar month or quarter

Format a date as a calendar month or quarter

## Usage

``` r
calendar_period_label(date, frequency = c("month", "quarter"))
```

## Arguments

- date:

  A vector coercible to [base::Date](https://rdrr.io/r/base/Dates.html).

- frequency:

  Character string, either `"month"` or `"quarter"`.

## Value

A character vector in `"%B %Y"` for months or `"%Y Qq"` for quarters.

## Examples

``` r
calendar_period_label(as.Date("2020-02-15"), "month")
#> [1] "February 2020"
calendar_period_label(as.Date("2020-02-15"), "quarter")
#> [1] "2020 Q1"
```
