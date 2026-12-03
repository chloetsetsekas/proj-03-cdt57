test_that("preview_cvd runs for every type", {
  p <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(displ, hwy, color = drv)) +
    ggplot2::geom_point() +
    scale_color_cornell("accessible")
  for (t in c("deutan", "protan", "tritan", "gray")) {
    expect_no_error(preview_cvd(p, t))
  }
})
