#' Summarize endpoint changes across judge eras
#'
#' Assigns observations to eras by observation date, then calculates endpoint
#' net, total, and compounded periodic changes for each era.
#'
#' @param data A data frame containing an observation date and value column.
#' @param eras A data frame with `judge`, `start`, and `end` date columns.
#' @param date_col Name of the observation date column.
#' @param value_col Name of the numeric value column.
#' @param index_col Name of an integer calendar period index column. Differences
#'   between endpoints are elapsed periods.
#'
#' @return A data frame with endpoint counts, net change, total percentage,
#'   average absolute periodic change, and compounded percentage change.
#'
#' @examples
#' x <- data.frame(
#'   date = as.Date(c("2019-01-15", "2020-01-15", "2021-01-15")),
#'   value = c(100, 110, 121),
#'   period_index = c(4 * 2019 + 1, 4 * 2020 + 1, 4 * 2021 + 1)
#' )
#' eras <- data.frame(
#'   judge = "Example",
#'   start = as.Date("2019-01-01"),
#'   end = as.Date("2022-01-01")
#' )
#' summarize_judge_eras(x, eras, "date", "value", "period_index")
#'
#' @export
summarize_judge_eras <- function(
    data,
    eras,
    date_col = "date",
    value_col = "value",
    index_col = "period_index") {
  if (!is.data.frame(data) || !is.data.frame(eras) ||
      !all(c(date_col, value_col, index_col) %in% names(data)) ||
      !all(c("judge", "start", "end") %in% names(eras))) {
    stop("data and eras must contain all requested columns.")
  }
  data <- as.data.frame(data)
  eras <- as.data.frame(eras)
  data[[date_col]] <- as.Date(data[[date_col]])
  eras$start <- as.Date(eras$start)
  eras$end <- as.Date(eras$end)
  eras <- eras[!is.na(eras$start) & !is.na(eras$end) & eras$start < eras$end, ]
  if (!nrow(eras) || anyNA(data[[date_col]]) ||
      anyNA(data[[value_col]]) || anyNA(data[[index_col]]) ||
      any(!is.finite(data[[value_col]]))) {
    stop("Era and observation values must be complete and finite.")
  }

  pieces <- lapply(seq_len(nrow(eras)), function(i) {
    era_data <- data[
      data[[date_col]] >= eras$start[i] &
        data[[date_col]] < eras$end[i], , drop = FALSE]
    if (nrow(era_data) < 2L) {
      stop(sprintf(
        "At least two observations are required for %s.",
        as.character(eras$judge[i])
      ))
    }
    era_data <- era_data[order(era_data[[date_col]]), , drop = FALSE]
    start_value <- era_data[[value_col]][1L]
    end_value <- utils::tail(era_data[[value_col]], 1L)
    elapsed <- utils::tail(era_data[[index_col]], 1L) -
      era_data[[index_col]][1L]
    change <- endpoint_change(start_value, end_value, elapsed)
    data.frame(
      judge = as.character(eras$judge[i]),
      start_date = era_data[[date_col]][1L],
      end_date = utils::tail(era_data[[date_col]], 1L),
      start_value = start_value,
      end_value = end_value,
      net_change = unname(change["net_change"]),
      percent_change = unname(change["percent_change"]),
      average_period_change = unname(change["average_period_change"]),
      average_period_percent_change =
        unname(change["average_period_percent_change"]),
      midpoint = as.Date(round(mean(as.numeric(range(
        era_data[[date_col]]
      )))), origin = "1970-01-01"),
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, pieces)
}
