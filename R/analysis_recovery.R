#' Find a baseline, trough, and first recovery
#'
#' Identifies the lowest observation between a baseline and the first later
#' observation that reaches or exceeds the baseline. The result is descriptive
#' and does not infer a causal effect.
#'
#' @param data A data frame with a date and value column.
#' @param baseline_date Date identifying the baseline observation.
#' @param date_col Name of the date column.
#' @param value_col Name of the numeric value column.
#'
#' @return A list containing `baseline`, `trough`, `recovery`, `decline_period`,
#'   `net_lost`, `percent_lost`, and `elapsed_periods`.
#'
#' @examples
#' x <- data.frame(
#'   date = as.Date(c("2020-01-01", "2020-02-01", "2020-03-01")),
#'   employment = c(100, 90, 101)
#' )
#' pandemic_recovery_summary(x, as.Date("2020-01-01"),
#'                           "date", "employment")
#'
#' @export
pandemic_recovery_summary <- function(
    data,
    baseline_date,
    date_col = "date",
    value_col = "value") {
  if (!is.data.frame(data) ||
      !all(c(date_col, value_col) %in% names(data))) {
    stop("data must contain the requested date and value columns.")
  }
  result <- as.data.frame(data)
  result[[date_col]] <- as.Date(result[[date_col]])
  result <- result[order(result[[date_col]]), ]
  if (anyNA(result[[date_col]]) ||
      anyDuplicated(result[[date_col]]) ||
      anyNA(result[[value_col]]) ||
      any(!is.finite(result[[value_col]]))) {
    stop("Date and value columns must be complete, finite, and unique.")
  }
  baseline_date <- as.Date(baseline_date)
  baseline_rows <- which(result[[date_col]] == baseline_date)
  if (length(baseline_rows) != 1L || result[[value_col]][baseline_rows] <= 0) {
    stop("The baseline date must identify exactly one positive observation.")
  }
  baseline_value <- result[[value_col]][baseline_rows]
  candidate_rows <- which(
    result[[date_col]] > baseline_date &
      result[[value_col]] >= baseline_value
  )
  if (!length(candidate_rows)) {
    stop("No later observation reaches or exceeds the baseline.")
  }
  recovery_row <- candidate_rows[1L]
  decline_rows <- which(
    result[[date_col]] > baseline_date &
      result[[date_col]] < result[[date_col]][recovery_row]
  )
  if (!length(decline_rows)) {
    stop("No observations exist between the baseline and first recovery.")
  }
  trough_row <- decline_rows[
    which.min(result[[value_col]][decline_rows])
  ]
  net_lost <- baseline_value - result[[value_col]][trough_row]
  if (net_lost <= 0) {
    stop("The series does not fall below the baseline before recovery.")
  }
  list(
    baseline = result[baseline_rows, , drop = FALSE],
    trough = result[trough_row, , drop = FALSE],
    recovery = result[recovery_row, , drop = FALSE],
    decline_period = result[decline_rows, , drop = FALSE],
    net_lost = net_lost,
    percent_lost = 100 * net_lost / baseline_value,
    elapsed_periods = recovery_row - baseline_rows
  )
}
