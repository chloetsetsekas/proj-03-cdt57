#' Cornell-styled ggplot2 themes
#'
#' Two complete ggplot2 themes with the same layout. `theme_cornell()` is the
#' standard Cornell look. `theme_cornell_accessible()` is the same look made
#' easier to read for people with low vision or color vision deficiencies.
#'
#' @details
#' Both themes are built on [ggplot2::theme_minimal()]: a white background,
#' light gray major gridlines, no minor gridlines, dark gray text, and a bold
#' carnelian title. Geoms with no mapped color (a one-series bar chart,
#' histogram, scatter plot, or line) default to carnelian (`#B31B1B`).
#'
#' The accessible theme changes only size and thickness: larger text, thicker
#' lines, and larger points. It does not change the layout. For the full
#' accessible look, pair it with `scale_color_cornell("accessible")` and map a
#' second aesthetic, `shape`, so color is never the only cue.
#'
#' Large text needs more horizontal room. If category labels collide, stagger
#' them with `guides(x = guide_axis(n.dodge = 2))` or flip the chart with
#' `coord_flip()`.
#'
#' These themes are unofficial and not affiliated with Cornell University.
#'
#' @param base_size Base font size in points. Defaults to 12 for
#'   `theme_cornell()` and 16 for `theme_cornell_accessible()`.
#' @param base_family Font family. The default uses the graphics device font.
#'   Cornell brand fonts are licensed and are not bundled.
#' @return A ggplot2 theme object.
#' @seealso [scale_color_cornell()] for matching color scales,
#'   [cornell_palettes()] for the palettes, and [preview_cvd()] to check a
#'   chart under color vision deficiency.
#' @export
#' @examples
#' library(ggplot2)
#'
#' # Standard: one series, so the bars default to carnelian
#' staff_2020 <- subset(instructional_staff, year == 2020)
#' ggplot(staff_2020, aes(faculty_type, percent)) +
#'   geom_col() +
#'   scale_x_discrete(labels = scales::label_wrap(12)) +
#'   labs(title = "Instructional staff in 2020",
#'        x = "Employment type", y = "Percent of staff") +
#'   theme_cornell()
#'
#' # Standard: several series, using the brand palette
#' ggplot(instructional_staff,
#'        aes(year, percent, color = faculty_type)) +
#'   geom_line() +
#'   labs(title = "Instructional staff by employment type",
#'        x = "Year", y = "Percent of staff", color = "Employment type") +
#'   scale_color_cornell("brand") +
#'   theme_cornell()
#'
#' # Accessible: color plus point shape
#' ggplot(instructional_staff,
#'        aes(year, percent, color = faculty_type, shape = faculty_type)) +
#'   geom_line() +
#'   geom_point() +
#'   labs(title = "Instructional staff by employment type",
#'        x = "Year", y = "Percent of staff",
#'        color = "Employment type", shape = "Employment type") +
#'   scale_color_cornell("accessible") +
#'   theme_cornell_accessible()
theme_cornell <- function(base_size = 12, base_family = "") {
  theme_cornell_base(
    base_size = base_size,
    base_family = base_family,
    line_size = base_size / 22,
    geom_linewidth = 0.5,
    geom_pointsize = 1.5
  )
}

#' @rdname theme_cornell
#' @export
theme_cornell_accessible <- function(base_size = 16, base_family = "") {
  theme_cornell_base(
    base_size = base_size,
    base_family = base_family,
    line_size = 1.1,
    geom_linewidth = 1,
    geom_pointsize = 2.2
  )
}

# Shared construction so the two themes can only differ in size and thickness.
theme_cornell_base <- function(
  base_size,
  base_family,
  line_size,
  geom_linewidth,
  geom_pointsize
) {
  carnelian <- "#B31B1B"
  text_col <- "#222222"
  grid_col <- "#D9D9D9"

  ggplot2::theme_minimal(
    base_size = base_size,
    base_family = base_family,
    base_line_size = line_size
  ) +
    ggplot2::theme(
      text = ggplot2::element_text(colour = text_col),
      plot.background = ggplot2::element_rect(fill = "#FFFFFF", colour = NA),
      panel.background = ggplot2::element_rect(fill = "#FFFFFF", colour = NA),
      panel.grid.major = ggplot2::element_line(
        colour = grid_col,
        linewidth = line_size
      ),
      panel.grid.minor = ggplot2::element_blank(),
      axis.ticks = ggplot2::element_line(
        colour = text_col,
        linewidth = line_size
      ),
      plot.title = ggplot2::element_text(
        face = "bold",
        colour = carnelian,
        size = ggplot2::rel(1.3),
        hjust = 0
      ),
      plot.title.position = "plot",
      plot.caption = ggplot2::element_text(hjust = 0),
      plot.caption.position = "plot",
      strip.text = ggplot2::element_text(face = "bold", hjust = 0),
      legend.title = ggplot2::element_text(face = "bold"),
      geom = ggplot2::element_geom(
        colour = carnelian,
        fill = carnelian,
        linewidth = geom_linewidth,
        borderwidth = geom_linewidth,
        pointsize = geom_pointsize,
        fontsize = base_size
      )
    )
}
