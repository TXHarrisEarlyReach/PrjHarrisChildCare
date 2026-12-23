# Summarize endpoint changes across judge eras

Assigns observations to eras by observation date, then calculates
endpoint net, total, and compounded periodic changes for each era.

## Usage

``` r
summarize_judge_eras(
  data,
  eras,
  date_col = "date",
  value_col = "value",
  index_col = "period_index"
)
```

## Arguments

- data:

  A data frame containing an observation date and value column.

- eras:

  A data frame with `judge`, `start`, and `end` date columns.

- date_col:

  Name of the observation date column.

- value_col:

  Name of the numeric value column.

- index_col:

  Name of an integer calendar period index column. Differences between
  endpoints are elapsed periods.

## Value

A data frame with endpoint counts, net change, total percentage, average
absolute periodic change, and compounded percentage change.

## Examples

``` r
x <- data.frame(
  date = as.Date(c("2019-01-15", "2020-01-15", "2021-01-15")),
  value = c(100, 110, 121),
  period_index = c(4 * 2019 + 1, 4 * 2020 + 1, 4 * 2021 + 1)
)
eras <- data.frame(
  judge = "Example",
  start = as.Date("2019-01-01"),
  end = as.Date("2022-01-01")
)
summarize_judge_eras(x, eras, "date", "value", "period_index")
#>     judge start_date   end_date start_value end_value net_change percent_change
#> 1 Example 2019-01-15 2021-01-15         100       121         21             21
#>   average_period_change average_period_percent_change   midpoint
#> 1                 2.625                      2.411369 2020-01-15
```
