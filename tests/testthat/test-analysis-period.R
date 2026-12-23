test_that("calendar period indices distinguish months and quarters", {
  expect_equal(calendar_period_index(2020, c(1, 2, 3), "quarter"),
               c(8081, 8082, 8083))
  expect_equal(calendar_period_index(2020, c(1, 12), "month"),
               c(24241, 24252))
  expect_error(calendar_period_index(2020, 13, "month"))
})

test_that("calendar period labels format months and quarters", {
  expect_equal(calendar_period_label(as.Date("2020-02-15"), "month"),
               "February 2020")
  expect_equal(calendar_period_label(as.Date("2020-02-15"), "quarter"),
               "2020 Q1")
})

test_that("endpoint change returns net and compounded values", {
  change <- endpoint_change(900, 906, 2)
  expect_equal(unname(change["net_change"]), 6)
  expect_equal(unname(change["percent_change"]), 100 * (906 / 900 - 1),
               tolerance = 1e-10)
  expect_equal(unname(change["average_period_change"]), 3)
  expect_equal(unname(change["average_period_percent_change"]),
               100 * ((906 / 900)^(1 / 2) - 1),
               tolerance = 1e-10)
  expect_error(endpoint_change(0, 100, 1))
})
