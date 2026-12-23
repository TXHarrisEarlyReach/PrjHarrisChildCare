# Calculate an endpoint percentage and elapsed-period change

Computes net, total percentage, and compounded average periodic changes
between two positive values.

## Usage

``` r
endpoint_change(start_value, end_value, elapsed_periods)
```

## Arguments

- start_value:

  Positive starting value.

- end_value:

  Positive ending value.

- elapsed_periods:

  Positive elapsed number of periods.

## Value

A named numeric vector with `net_change`, `percent_change`,
`average_period_change`, and `average_period_percent_change`.

## Examples

``` r
endpoint_change(900, 906, 2)
#>                    net_change                percent_change 
#>                     6.0000000                     0.6666667 
#>         average_period_change average_period_percent_change 
#>                     3.0000000                     0.3327796 
```
