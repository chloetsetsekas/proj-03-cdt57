test_that("contrast_ratio matches known WCAG values", {
  expect_equal(contrast_ratio("#000000", "#FFFFFF"), 21)
  expect_equal(contrast_ratio("#FFFFFF", "#FFFFFF"), 1)
})

test_that("wcag_level classifies ratios", {
  expect_equal(
    wcag_level(c(2.2, 3.3, 6.8)),
    c("fails", "graphics/large text", "all text")
  )
})
