#' Cornell-styled ggplot2 themes
#'
#' Both themes are built on [ggplot2::theme_minimal()]: white background,
#' light gray major gridlines, no minor gridlines, dark gray text, and a
#' bold carnelian title. Geoms with no mapped color (a one-series bar chart,
#' histogram, scatter plot, or line) default to carnelian.
#'
#' `theme_cornell_accessible()` differs only in scale: larger text, thicker
#' lines, and larger points. Pair it with
#' `scale_color_cornell("accessible")`, and map a second aesthetic (shape or
#' linetype) so color is never the only signal.
#'
#' These themes are unofficial and not affiliated with Cornell University.
#'
#' @param base_size Base font size in points.
#' @param base_family Font family. The default uses the device default font.
#' @return A ggplot2 theme.
#' @export
#' @examples
#' library(ggplot2)
#' ggplot(mpg, aes(class)) + geom_bar() + theme_cornell()
#'
#' ggplot(mpg, aes(displ, hwy, color = drv, shape = drv)) +
#'   geom_point() +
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
