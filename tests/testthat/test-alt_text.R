test_that("scatter alt text describes structure and trend", {
  p <- ggplot2::ggplot(
    ggplot2::mpg,
    ggplot2::aes(displ, hwy, color = drv, shape = drv)
  ) +
    ggplot2::geom_point() +
    ggplot2::labs(title = "Highway mileage by engine size")
  txt <- generate_alt_text(p)
  expect_match(txt, "scatter plot")
  expect_match(txt, "Highway mileage by engine size")
  expect_match(txt, "234 points")
  expect_match(txt, "negative relationship")
  expect_match(txt, "By drv")
})

test_that("bar chart alt text lists values and extremes", {
  p <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(class)) +
    ggplot2::geom_bar()
  txt <- generate_alt_text(p)
  expect_match(txt, "bar chart")
  expect_match(txt, "7 bars")
  expect_match(txt, "suv \\(62\\)")
  expect_match(txt, "highest")
})

test_that("grouped bars over ordered x describe each group trend", {
  df <- data.frame(
    state = rep(c("A", "B"), each = 3),
    year = rep(c(2000, 2010, 2020), 2),
    n = c(200, 240, 300, 150, 160, 170)
  )
  p <- ggplot2::ggplot(df, ggplot2::aes(factor(year), n, fill = state)) +
    ggplot2::geom_col(position = "dodge")
  txt <- generate_alt_text(p)
  expect_match(txt, "In each state")
  expect_match(txt, "increases")
  expect_match(txt, "200")
  expect_match(txt, "300")
})

test_that("takeaway is appended", {
  p <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(class)) +
    ggplot2::geom_bar()
  txt <- generate_alt_text(p, takeaway = "SUVs are the most common class.")
  expect_match(txt, "SUVs are the most common class.", fixed = TRUE)
})

test_that("add_alt_text stores text in the plot", {
  p <- ggplot2::ggplot(ggplot2::mpg, ggplot2::aes(displ, hwy)) +
    ggplot2::geom_point()
  p2 <- add_alt_text(p, "My alt text.")
  expect_equal(ggplot2::get_alt_text(p2), "My alt text.")
})

test_that("subject and group_noun shape the wording", {
  df <- data.frame(
    state = rep(c("A", "B"), each = 3),
    year = rep(c(2000, 2010, 2020), 2),
    n = c(200, 240, 300, 150, 160, 170)
  )
  p <- ggplot2::ggplot(df, ggplot2::aes(factor(year), n, fill = state)) +
    ggplot2::geom_col(position = "dodge")
  txt <- generate_alt_text(
    p,
    subject = "registered nurses",
    group_noun = "states"
  )
  expect_match(txt, "two states \\(A and B\\)")
  expect_match(txt, "registered nurses")
})
