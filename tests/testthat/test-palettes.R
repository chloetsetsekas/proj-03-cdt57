test_that("accessible palette clears 3:1 contrast on white", {
  pal <- cornell_palettes("accessible")
  expect_true(all(contrast_ratio(pal) >= 3))
})

test_that("palettes are valid hex colors", {
  for (nm in c("brand", "accessible")) {
    expect_true(all(grepl("^#[0-9A-Fa-f]{6}$", cornell_palettes(nm))))
  }
})
