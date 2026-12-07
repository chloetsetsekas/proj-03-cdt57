#' Cornell discrete palettes
#'
#' `"brand"` uses the published Cornell web colors freely, including some
#' that Cornell labels graphic-only. `"accessible"` uses only colors with at
#' least 3:1 contrast against white, ordered so they stay distinguishable
#' under red-green color vision deficiency and in grayscale. It has five
#' colors; used it with point shape for double encoding.
#'
#' @param name `"brand"` or `"accessible"`.
#' @return A named character vector of hex colors.
#' @details
#' `"brand"` has six colors from Cornell's published web palette, led by carnelian. Some of them, such as the lighter orange and green, have less than 3:1 contrast against white, which can make chart marks hard to see.
#'
#' `"accessible"` has five colors: navy, orange, blue, carnelian, and a neutral gray. The gray is not a Cornell brand color. Every color has at least 3:1 contrast against white.
#'
#' @seealso
#' [scale_color_cornell()] to use a palette in a chart, [cornell_colors()] for the full list of Cornell colors, and [contrast_ratio()] to measure a color.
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
#' @details
#' Discrete scales for ggplot2 that use a Cornell palette. `"brand"` uses the published Cornell web colors and leads with carnelian. `"accessible"` uses five colors that all have at least 3:1 contrast against white and stay distinguishable under simulated color vision deficiency.
#'
#' The accessible palette has five colors, so it supports up to five groups. ggplot2 stops with an error when a variable has more levels than the palette has colors. For more groups, use facets, direct labels, or fewer categories.
#'
#' To keep each group's color the same when you show only some of the groups, set `limits` to all of the levels and `breaks` to the ones you want to show.
#'
#' Pair the accessible scale with a second aesthetic, such as `shape`, so color is never the only cue. See `vignette("accessibility-choices")` for the reasoning.
#'
#' @seealso
#' [cornell_palettes()] for the colors themselves, [theme_cornell()] for the matching themes, and [preview_cvd()] to check a chart under color vision deficiency.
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
