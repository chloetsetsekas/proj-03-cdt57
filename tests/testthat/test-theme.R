test_that("themes are complete ggplot2 themes", {
  expect_s3_class(theme_cornell(), "theme")
  expect_s3_class(theme_cornell_accessible(), "theme")
})

test_that("both themes have white backgrounds and no minor gridlines", {
  for (th in list(theme_cornell(), theme_cornell_accessible())) {
    expect_equal(th$plot.background$fill, "#FFFFFF")
    expect_equal(th$panel.background$fill, "#FFFFFF")
    expect_s3_class(th$panel.grid.minor, "element_blank")
  }
})

test_that("accessible theme has larger text and thicker lines", {
  std <- theme_cornell()
  acc <- theme_cornell_accessible()
  expect_gt(acc$text$size, std$text$size)
  expect_gt(acc$panel.grid.major$linewidth, std$panel.grid.major$linewidth)
  expect_gt(acc$geom$linewidth, std$geom$linewidth)
  expect_gt(acc$geom$pointsize, std$geom$pointsize)
})

test_that("unmapped geoms default to carnelian in both themes", {
  for (th in list(theme_cornell(), theme_cornell_accessible())) {
    bar <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(class)) +
      ggplot2::geom_bar() +
      th
    expect_equal(
      toupper(ggplot2::ggplot_build(bar)$data[[1]]$fill[1]),
      "#B31B1B"
    )

    pt <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(displ, hwy)) +
      ggplot2::geom_point() +
      th
    expect_equal(
      toupper(ggplot2::ggplot_build(pt)$data[[1]]$colour[1]),
      "#B31B1B"
    )
  }
})

test_that("themes render without error", {
  p <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(displ, hwy)) +
    ggplot2::geom_point()
  expect_no_error(ggplot2::ggplotGrob(p + theme_cornell()))
  expect_no_error(ggplot2::ggplotGrob(p + theme_cornell_accessible()))
})

test_that("theme text color clears 4.5:1 on white", {
  expect_gte(contrast_ratio("#222222"), 4.5)
  expect_gte(contrast_ratio("#B31B1B"), 4.5)
})
