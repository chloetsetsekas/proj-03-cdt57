# ---- R/colors.R ----
#' Cornell brand colors with accessibility metadata
#'
#' Returns the colors from Cornell's published web palette, along with the
#' guide's own usage tier: `"any"` text size, `"large"` text only, or
#' `"graphic"` elements only.
#'
#' @param tier Optional filter: `"primary"`, `"secondary"`, or `"accent"`.
#' @param use Optional filter: `"any"`, `"large"`, `"graphic"`, or `"background"`.
#' @return A data frame with columns `name`, `hex`, `tier`, `use`.
#' @export
#' @examples
#' cornell_colors()
#' cornell_colors(tier = "accent")
cornell_colors <- function(tier = NULL, use = NULL) {
  out <- data.frame(
    name = c(
      "carnelian",
      "dark_gray",
      "white",
      "light_gray",
      "dark_warm_gray",
      "sea_gray",
      "link_blue",
      "navy",
      "green_graphic",
      "green_large",
      "green_text",
      "orange_graphic",
      "orange_large",
      "red_graphic",
      "red_text"
    ),
    hex = c(
      "#B31B1B",
      "#222222",
      "#FFFFFF",
      "#F7F7F7",
      "#A2998B",
      "#9FAD9F",
      "#006699",
      "#073949",
      "#6EB43F",
      "#578E32",
      "#4B7B2B",
      "#F8981D",
      "#D47500",
      "#EF4035",
      "#DF1E12"
    ),
    tier = c(rep("primary", 3), rep("secondary", 3), rep("accent", 9)),
    use = c(
      "any",
      "any",
      "background",
      "background",
      "background",
      "background",
      "any",
      "any",
      "graphic",
      "large",
      "any",
      "graphic",
      "large",
      "graphic",
      "any"
    ),
    stringsAsFactors = FALSE
  )
  if (!is.null(tier)) {
    out <- out[out$tier %in% tier, , drop = FALSE]
  }
  if (!is.null(use)) {
    out <- out[out$use %in% use, , drop = FALSE]
  }
  rownames(out) <- NULL
  out
}
