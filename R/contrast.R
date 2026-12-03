# ---- R/contrast.R ----
#' WCAG contrast ratio between colors
#'
#' @param fg Foreground color(s) as hex strings.
#' @param bg Background color (single value). Default white.
#' @return Numeric vector of contrast ratios (1 to 21).
#' @export
#' @examples
#' contrast_ratio("#B31B1B")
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
#' @export
#' @examples
#' wcag_level(c(2.2, 3.3, 6.8))
wcag_level <- function(ratio) {
  ifelse(ratio >= 4.5, "all text",
         ifelse(ratio >= 3, "graphics/large text", "fails"))
}
