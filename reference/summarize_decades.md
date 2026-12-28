# Summarize endpoint changes within calendar decades

Uses the first and last available observations within each decade,
rather than changes across decade boundaries. Partial decades are
retained.

## Usage

``` r
summarize_decades(data, date_col, value_col, index_col)
```

## Arguments

- data:

  A data frame with date, value, and calendar index columns.

- date_col:

  Name of the date column.

- value_col:

  Name of the positive numeric value column.

- index_col:

  Name of the calendar index column.

## Value

A data frame with observed endpoints, net and percentage changes, and
compounded periodic changes. A single-observation decade has an
undefined average periodic change.
