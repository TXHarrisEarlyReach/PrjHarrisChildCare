test_that("decade summaries use within-decade endpoints and elapsed indices", {
  x <- data.frame(
    date = as.Date(c("2020-01-01", "2010-01-01", "2019-12-01",
                     "2026-06-01", "2009-12-01")),
    value = c(200, 100, 150, 220, 90),
    index = c(24241, 24121, 24240, 24318, 24120)
  )
  result <- summarize_decades(x, "date", "value", "index")
  expect_equal(result$decade, c("2000s", "2010s", "2020s"))
  expect_equal(result$start_value, c(90, 100, 200))
  expect_equal(result$end_value, c(90, 150, 220))
  expect_equal(result$percent_change, c(0, 50, 10))
  expect_true(is.na(result$average_period_percent_change[1]))
  expect_equal(result$average_period_percent_change[2],
               100 * (1.5^(1 / 119) - 1))
  expect_equal(result$average_period_percent_change[3],
               100 * (1.1^(1 / 77) - 1))
})

test_that("decade boundaries are calendar years and invalid indices fail", {
  periods <- calendar_decades(as.Date(c("1999-12-31", "2020-01-01")))
  expect_equal(periods$decade, c("1990s", "2000s", "2010s", "2020s"))
  expect_equal(periods$end[1], as.Date("2000-01-01"))
  x <- data.frame(date = as.Date(c("2019-12-01", "2020-01-01")),
                  value = c(10, 11), index = c(2, 1))
  expect_error(summarize_decades(x, "date", "value", "index"), "increase")
})

test_that("monthly QCEW decades use December and January endpoints", {
  data("texaslmi_qcew_month_employment", package = "PrjHarrisChildCare",
       envir = environment())
  x <- as.data.frame(texaslmi_qcew_month_employment)
  x$date <- as.Date(sprintf("%s-%02d-01", x$year, x$month_of_year))
  x$index <- calendar_period_index(x$year, x$month_of_year, "month")
  result <- summarize_decades(x, "date", "month_employment", "index")
  expect_equal(result$decade, c("1990s", "2000s", "2010s", "2020s"))
  expect_equal(result$start_date[3:4],
               as.Date(c("2010-01-01", "2020-01-01")))
  expect_equal(result$end_date[3:4],
               as.Date(c("2019-12-01", "2026-06-01")))
  expect_equal(result$start_value[4], 13479)
  expect_equal(result$end_value[4], 13692)
})
