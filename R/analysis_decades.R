#' Define calendar decades covering observations
#'
#' @param dates Dates within the period to cover.
#' @return A data frame with decade labels and inclusive start and exclusive end
#'   dates.
#' @export
calendar_decades <- function(dates) {
  dates <- as.Date(dates)
  if (!length(dates) || anyNA(dates)) {
    stop("Dates must be nonempty and complete.")
  }
  years <- as.integer(format(dates, "%Y"))
  first <- min(years) %/% 10L * 10L
  last <- max(years) %/% 10L * 10L
  starts <- seq(first, last, by = 10L)
  data.frame(
    decade = paste0(starts, "s"),
    start = as.Date(sprintf("%04d-01-01", starts)),
    end = as.Date(sprintf("%04d-01-01", starts + 10L))
  )
}

#' Summarize endpoint changes within calendar decades
#'
#' Uses the first and last available observations within each decade, rather
#' than changes across decade boundaries. Partial decades are retained.
#'
#' @param data A data frame with date, value, and calendar index columns.
#' @param date_col Name of the date column.
#' @param value_col Name of the positive numeric value column.
#' @param index_col Name of the calendar index column.
#' @return A data frame with observed endpoints, net and percentage changes,
#'   and compounded periodic changes. A single-observation decade has an
#'   undefined average periodic change.
#' @export
summarize_decades <- function(data, date_col, value_col, index_col) {
  if (!is.data.frame(data) ||
      !all(c(date_col, value_col, index_col) %in% names(data))) {
    stop("data must contain the requested date, value, and index columns.")
  }
  dates <- as.Date(data[[date_col]])
  values <- data[[value_col]]
  indices <- data[[index_col]]
  if (!length(dates) || anyNA(dates) || anyDuplicated(dates) ||
      !is.numeric(values) || any(!is.finite(values)) || any(values <= 0) ||
      !is.numeric(indices) || any(!is.finite(indices)) || anyDuplicated(indices)) {
    stop("Dates and indices must be unique and complete, and values must be positive and finite.")
  }
  ordering <- order(dates)
  dates <- dates[ordering]
  values <- values[ordering]
  indices <- indices[ordering]
  if (any(diff(indices) <= 0)) {
    stop("Calendar indices must increase with dates.")
  }
  decades <- calendar_decades(dates)
  pieces <- lapply(seq_len(nrow(decades)), function(i) {
    rows <- which(dates >= decades$start[i] & dates < decades$end[i])
    if (!length(rows)) return(NULL)
    first <- rows[1L]
    last <- utils::tail(rows, 1L)
    elapsed <- indices[last] - indices[first]
    change <- if (elapsed > 0) {
      endpoint_change(values[first], values[last], elapsed)
    } else {
      c(net_change = 0, percent_change = 0, average_period_change = NA_real_,
        average_period_percent_change = NA_real_)
    }
    data.frame(
      decade = decades$decade[i],
      start_date = dates[first], end_date = dates[last],
      start_value = values[first], end_value = values[last],
      net_change = unname(change["net_change"]),
      percent_change = unname(change["percent_change"]),
      average_period_change = unname(change["average_period_change"]),
      average_period_percent_change = unname(change["average_period_percent_change"])
    )
  })
  do.call(rbind, pieces)
}
