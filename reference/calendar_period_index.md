# Calculate a calendar period index

Converts year and month or quarter numbers into an integer index that
makes elapsed-period calculations explicit and avoids string-date
parsing.

## Usage

``` r
calendar_period_index(year, period, frequency = c("month", "quarter"))
```

## Arguments

- year:

  Integer or coercible calendar year.

- period:

  Integer or coercible month or quarter number.

- frequency:

  Character string, either `"month"` or `"quarter"`.

## Value

An integer vector of calendar period indices. Months use
`12 * year + month`; quarters use `4 * year + quarter`.

## Examples

``` r
calendar_period_index(2020, 1:3, "quarter")
#> [1] 8081 8082 8083
```
