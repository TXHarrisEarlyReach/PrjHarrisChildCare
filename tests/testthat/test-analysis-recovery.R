test_that("pandemic recovery finds the baseline trough and first recovery", {
  x <- data.frame(
    date = as.Date(c("2020-01-01", "2020-02-01", "2020-03-01", "2020-04-01")),
    employment = c(100, 90, 95, 101)
  )
  result <- pandemic_recovery_summary(
    x,
    as.Date("2020-01-01"),
    "date",
    "employment"
  )
  expect_equal(result$baseline$employment, 100)
  expect_equal(result$trough$employment, 90)
  expect_equal(result$recovery$employment, 101)
  expect_equal(result$net_lost, 10)
  expect_equal(result$percent_lost, 10)
  expect_equal(result$elapsed_periods, 3)
})

test_that("pandemic recovery rejects no-fall and no-recovery series", {
  no_fall <- data.frame(
    date = as.Date(c("2020-01-01", "2020-02-01", "2020-03-01")),
    value = c(100, 101, 102)
  )
  expect_error(pandemic_recovery_summary(
    no_fall, as.Date("2020-01-01"), "date", "value"
  ))

  no_recovery <- data.frame(
    date = as.Date(c("2020-01-01", "2020-02-01")),
    value = c(100, 99)
  )
  expect_error(pandemic_recovery_summary(
    no_recovery, as.Date("2020-01-01"), "date", "value"
  ))
})
