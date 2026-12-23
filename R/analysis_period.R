#' Calculate a calendar period index
#'
#' Converts year and month or quarter numbers into an integer index that makes
#' elapsed-period calculations explicit and avoids string-date parsing.
#'
#' @param year Integer or coercible calendar year.
#' @param period Integer or coercible month or quarter number.
#' @param frequency Character string, either `"month"` or `"quarter"`.
#'
#' @return An integer vector of calendar period indices. Months use
#'   `12 * year + month`; quarters use `4 * year + quarter`.
#'
#' @examples
#' calendar_period_index(2020, 1:3, "quarter")
#'
#' @export
calendar_period_index <- function(year, period, frequency = c("month", "quarter")) {
  frequency <- match.arg(frequency)
  year <- suppressWarnings(as.integer(year))
  period <- suppressWarnings(as.integer(period))
  period_max <- if (frequency == "month") 12L else 4L
  if (anyNA(year) || anyNA(period) ||
      any(period < 1L | period > period_max)) {
    stop("Year and period must be complete valid calendar values.")
  }
  period_base <- if (frequency == "month") 12L else 4L
  period_base * year + period
}

#' Format a date as a calendar month or quarter
#'
#' @param date A vector coercible to [base::Date].
#' @param frequency Character string, either `"month"` or `"quarter"`.
#'
#' @return A character vector in `"%B %Y"` for months or `"%Y Qq"` for quarters.
#'
#' @examples
#' calendar_period_label(as.Date("2020-02-15"), "month")
#' calendar_period_label(as.Date("2020-02-15"), "quarter")
#'
#' @export
calendar_period_label <- function(date, frequency = c("month", "quarter")) {
  frequency <- match.arg(frequency)
  date <- as.Date(date)
  if (anyNA(date)) {
    stop("All dates must be complete valid dates.")
  }
  if (frequency == "month") {
    format(date, "%B %Y")
  } else {
    sprintf(
      "%s Q%d",
      format(date, "%Y"),
      (as.integer(format(date, "%m")) - 1L) %/% 3L + 1L
    )
  }
}

#' Calculate an endpoint percentage and elapsed-period change
#'
#' Computes net, total percentage, and compounded average periodic changes
#' between two positive values.
#'
#' @param start_value Positive starting value.
#' @param end_value Positive ending value.
#' @param elapsed_periods Positive elapsed number of periods.
#'
#' @return A named numeric vector with `net_change`, `percent_change`,
#'   `average_period_change`, and `average_period_percent_change`.
#'
#' @examples
#' endpoint_change(900, 906, 2)
#'
#' @export
endpoint_change <- function(start_value, end_value, elapsed_periods) {
  if (length(start_value) != 1L || length(end_value) != 1L ||
      length(elapsed_periods) != 1L ||
      any(!is.finite(c(start_value, end_value, elapsed_periods))) ||
      start_value <= 0 || end_value <= 0 || elapsed_periods <= 0) {
    stop("Start value, end value, and elapsed periods must be positive finite values.")
  }
  net_change <- end_value - start_value
  c(
    net_change = net_change,
    percent_change = 100 * net_change / start_value,
    average_period_change = net_change / elapsed_periods,
    average_period_percent_change =
      100 * ((end_value / start_value)^(1 / elapsed_periods) - 1)
  )
}
