# ---- R/contrast.R ----
#' WCAG contrast ratio between colors
#'
#' @param fg Foreground color(s) as hex strings.
#' @param bg Background color (single value). Default white.
#' @return Numeric vector of contrast ratios (1 to 21).
#' @details
#' The ratio follows the Web Content Accessibility Guidelines (WCAG 2). It runs from 1 (no difference) to 21 (black on white). WCAG asks for at least 3:1 for graphics and large text, and at least 4.5:1 for normal text.
#'
#' The ratio compares a color with its background. It does not say whether two chart colors can be told apart from each other, so a chart can pass this check and still be hard to read in grayscale. Use [preview_cvd()] to check that.
#'
#' @seealso
#' [wcag_level()] to turn a ratio into a level, [preview_cvd()] to preview a chart, and [cornell_colors()] for the Cornell colors.
#' @export
#' @examples
#'
#' # Contrast against white for the colors used to plot the five employment types
#' pal <- cornell_palettes("accessible")
#' data.frame(color = names(pal), hex = unname(pal),
#'            ratio = round(contrast_ratio(pal), 2))
contrast_ratio <- function(fg, bg = "#FFFFFF") {
  l_fg <- relative_luminance(fg)
  l_bg <- relative_luminance(bg)
  (pmax(l_fg, l_bg) + 0.05) / (pmin(l_fg, l_bg) + 0.05)
}

relative_luminance <- function(hex) {
  rgb <- grDevices::col2rgb(hex) / 255
  lin <- ifelse(rgb <= 0.03928, rgb / 12.92, ((rgb + 0.055) / 1.055)^2.4)
  as.numeric(c(0.2126, 0.7152, 0.0722) %*% lin)
}

#' Classify a contrast ratio by WCAG level
#'
#' @param ratio Numeric contrast ratio(s), e.g. from [contrast_ratio()].
#' @return A character vector: `"fails"`, `"graphics/large text"`
#'   (at least 3:1), or `"all text"` (at least 4.5:1).
#' @details
#' A ratio below 3 is `"fails"`. A ratio from 3 up to 4.5 is `"graphics/large text"`, which is enough for chart marks and large text. A ratio of 4.5 or more is `"all text"`.
#'
#' @seealso
#' [contrast_ratio()] to compute a ratio, and [cornell_colors()] for the Cornell colors.
#' @export
#' @examples
#'
#' # Which brand-palette colors are safe for chart marks on a white background?
#' pal <- cornell_palettes("brand")
#' ratio <- contrast_ratio(pal)
#' data.frame(color = names(pal), ratio = round(ratio, 2),
#'            level = wcag_level(ratio))
wcag_level <- function(ratio) {
  ifelse(ratio >= 4.5, "all text",
         ifelse(ratio >= 3, "graphics/large text", "fails"))
}
