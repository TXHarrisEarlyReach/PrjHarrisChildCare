test_that("judge era summary uses observation dates and elapsed periods", {
  x <- data.frame(
    date = as.Date(c("2019-01-15", "2020-01-15", "2021-01-15")),
    value = c(100, 110, 121),
    period_index = c(8077, 8081, 8085)
  )
  eras <- data.frame(
    judge = "Example",
    start = as.Date("2019-01-01"),
    end = as.Date("2022-01-01")
  )
  result <- summarize_judge_eras(
    x, eras, "date", "value", "period_index"
  )
  expect_equal(nrow(result), 1)
  expect_equal(result$start_value, 100)
  expect_equal(result$end_value, 121)
  expect_equal(result$net_change, 21)
  expect_equal(result$percent_change, 21)
  expect_equal(result$average_period_change, 21 / 8)
  expect_equal(result$average_period_percent_change,
               100 * ((121 / 100)^(1 / 8) - 1),
               tolerance = 1e-10)
})

test_that("judge era summary requires multiple observations per era", {
  x <- data.frame(
    date = as.Date("2020-01-15"),
    value = 100,
    period_index = 8081
  )
  eras <- data.frame(
    judge = "Example",
    start = as.Date("2020-01-01"),
    end = as.Date("2021-01-01")
  )
  expect_error(summarize_judge_eras(
    x, eras, "date", "value", "period_index"
  ))
})
