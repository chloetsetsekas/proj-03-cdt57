#' Preview a plot under simulated color vision deficiency
#'
#' Renders a ggplot to a temporary PNG, transforms every pixel with
#' [colorspace::deutan()], [colorspace::protan()], [colorspace::tritan()],
#' or a grayscale conversion, and draws the result.
#'
#' @param plot A ggplot object.
#' @param type One of `"deutan"`, `"protan"`, `"tritan"`, or `"gray"`.
#' @param width,height Size in inches used for the preview render.
#' @return Invisibly, the transformed image array.
#' @details
#' The plot is drawn to a temporary PNG, every pixel is transformed with the simulations in the colorspace package, and the result is drawn to the current graphics device. The legend, axes, and title change too, not just the data colors.
#'
#' The types are `"deutan"`, `"protan"`, and `"tritan"`, three kinds of color vision deficiency, and `"gray"`, which shows how the chart prints in black and white. The simulations are approximate, and people's vision varies.
#'
#' To save a preview, open a graphics device first, such as `png("preview.png")`, call `preview_cvd()`, and close it with `dev.off()`.
#'
#' @seealso
#' [contrast_ratio()] to measure a color, [scale_color_cornell()] for the palettes, and `vignette("accessibility-choices")` for a full example.
#' @export
#' @examples
#'
#' library(ggplot2)
#'
#' # Standard Cornell: do the lines stay distinct under deuteranopia and in grayscale?
#' p <- ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
#'   geom_line() +
#'   labs(x = "Year", y = "Percent of staff", color = "Employment type") +
#'   scale_color_cornell("brand") +
#'   theme_cornell()
#' preview_cvd(p, "deutan")
#' preview_cvd(p, "gray")
#'
#' # Accessible Cornell: shapes keep the groups apart even in grayscale
#' p_acc <- ggplot(instructional_staff,
#'                 aes(year, percent, color = faculty_type, shape = faculty_type)) +
#'   geom_line() +
#'   geom_point() +
#'   labs(x = "Year", y = "Percent of staff",
#'        color = "Employment type", shape = "Employment type") +
#'   scale_color_cornell("accessible") +
#'   theme_cornell_accessible()
#' preview_cvd(p_acc, "gray")
preview_cvd <- function(
  plot,
  type = c("deutan", "protan", "tritan", "gray"),
  width = 7,
  height = 4.5
) {
  type <- match.arg(type)
  f <- tempfile(fileext = ".png")
  on.exit(unlink(f))
  ggplot2::ggsave(f, plot, width = width, height = height, dpi = 100)

  img <- png::readPNG(f)
  d <- dim(img)
  px <- matrix(img[,, 1:3], ncol = 3)
  hex <- grDevices::rgb(px[, 1], px[, 2], px[, 3])

  u <- unique(hex)
  sim <- switch(
    type,
    deutan = colorspace::deutan(u),
    protan = colorspace::protan(u),
    tritan = colorspace::tritan(u),
    gray = colorspace::desaturate(u, 1)
  )
  out <- grDevices::col2rgb(sim[match(hex, u)]) / 255
  for (i in 1:3) {
    img[,, i] <- matrix(out[i, ], d[1], d[2])
  }

  grid::grid.newpage()
  grid::grid.raster(img)
  invisible(img)
}
