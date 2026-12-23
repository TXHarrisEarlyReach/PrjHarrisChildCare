# Find a baseline, trough, and first recovery

Identifies the lowest observation between a baseline and the first later
observation that reaches or exceeds the baseline. The result is
descriptive and does not infer a causal effect.

## Usage

``` r
pandemic_recovery_summary(
  data,
  baseline_date,
  date_col = "date",
  value_col = "value"
)
```

## Arguments

- data:

  A data frame with a date and value column.

- baseline_date:

  Date identifying the baseline observation.

- date_col:

  Name of the date column.

- value_col:

  Name of the numeric value column.

## Value

A list containing `baseline`, `trough`, `recovery`, `decline_period`,
`net_lost`, `percent_lost`, and `elapsed_periods`.

## Examples

``` r
x <- data.frame(
  date = as.Date(c("2020-01-01", "2020-02-01", "2020-03-01")),
  employment = c(100, 90, 101)
)
pandemic_recovery_summary(x, as.Date("2020-01-01"),
                          "date", "employment")
#> $baseline
#>         date employment
#> 1 2020-01-01        100
#> 
#> $trough
#>         date employment
#> 2 2020-02-01         90
#> 
#> $recovery
#>         date employment
#> 3 2020-03-01        101
#> 
#> $decline_period
#>         date employment
#> 2 2020-02-01         90
#> 
#> $net_lost
#> [1] 10
#> 
#> $percent_lost
#> [1] 10
#> 
#> $elapsed_periods
#> [1] 2
#> 
```
