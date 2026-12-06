#' Cornell discrete palettes
#'
#' `"brand"` uses the published Cornell web colors freely, including some
#' that Cornell labels graphic-only. `"accessible"` uses only colors with at
#' least 3:1 contrast against white, ordered so they stay distinguishable
#' under red-green color vision deficiency and in grayscale. It has five
#' colors; pair it with shape or linetype redundancy.
#'
#' @param name `"brand"` or `"accessible"`.
#' @return A named character vector of hex colors.
#' @export
#' @examples
#'
#' cornell_palettes("accessible")
#' cornell_palettes("brand")
#'
#' # Use a palette directly with a manual scale
#' library(ggplot2)
#' ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
#'   geom_line() +
#'   scale_color_manual(values = unname(cornell_palettes("accessible")))
cornell_palettes <- function(name = c("brand", "accessible")) {
  name <- match.arg(name)
  switch(
    name,
    brand = c(
      carnelian = "#B31B1B",
      blue = "#006699",
      navy = "#073949",
      orange = "#F8981D",
      green = "#6EB43F",
      warm_gray = "#A2998B"
    ),
    accessible = c(
      navy = "#073949",
      orange = "#D47500",
      blue = "#006699",
      carnelian = "#B31B1B",
      gray = "#6E6E6E"
    )
  )
}

#' Cornell discrete color and fill scales
#'
#' @param palette `"brand"` or `"accessible"`; see [cornell_palettes()].
#' @param ... Passed to [ggplot2::scale_colour_manual()] or
#'   [ggplot2::scale_fill_manual()].
#' @return A ggplot2 scale.
#' @export
#' @examples
#'
#' library(ggplot2)
#'
#' # Brand palette
#' ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
#'   geom_line() +
#'   labs(x = "Year", y = "Percent of staff", color = "Employment type") +
#'   scale_color_cornell("brand") +
#'   theme_cornell()
#'
#' # Accessible palette, with shape as a second cue
#' ggplot(instructional_staff,
#'        aes(year, percent, color = faculty_type, shape = faculty_type)) +
#'   geom_line() +
#'   geom_point() +
#'   labs(x = "Year", y = "Percent of staff",
#'        color = "Employment type", shape = "Employment type") +
#'   scale_color_cornell("accessible") +
#'   theme_cornell_accessible()
#'
#' # Fill scale: bars colored by employment type
#' staff_2020 <- subset(instructional_staff, year == 2020)
#' ggplot(staff_2020, aes(faculty_type, percent, fill = faculty_type)) +
#'   geom_col(show.legend = FALSE) +
#'   scale_x_discrete(labels = scales::label_wrap(12)) +
#'   labs(x = "Employment type", y = "Percent of staff") +
#'   scale_fill_cornell("accessible") +
#'   theme_cornell_accessible()
scale_color_cornell <- function(palette = c("brand", "accessible"), ...) {
  palette <- match.arg(palette)
  ggplot2::scale_colour_manual(values = unname(cornell_palettes(palette)), ...)
}

#' @rdname scale_color_cornell
#' @export
scale_colour_cornell <- scale_color_cornell

#' @rdname scale_color_cornell
#' @export
scale_fill_cornell <- function(palette = c("brand", "accessible"), ...) {
  palette <- match.arg(palette)
  ggplot2::scale_fill_manual(values = unname(cornell_palettes(palette)), ...)
}
