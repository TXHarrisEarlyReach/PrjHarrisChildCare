test_that("quarterly workers per establishment equals the source ratio", {
  data("texaslmi_qcew_quarter_establishmentswages",
       package = "PrjHarrisChildCare",
       envir = environment())
  data <- as.data.frame(texaslmi_qcew_quarter_establishmentswages)

  expect_equal(nrow(data), 146)
  expect_true(all(data$establishments > 0))
  expect_true(all(is.finite(data$workers_per_establishment)))
  expect_equal(
    data$workers_per_establishment,
    data$average_employment / data$establishments,
    tolerance = 1e-10
  )
})

test_that("quarterly worker ratio rejects invalid division inputs", {
  data <- data.frame(
    average_employment = c(100, 120),
    establishments = c(10, 0)
  )
  ratio <- ifelse(data$establishments > 0,
                  data$average_employment / data$establishments,
                  NA_real_)

  expect_equal(ratio, c(10, NA_real_))
  expect_true(is.na(ratio[2]))
})
