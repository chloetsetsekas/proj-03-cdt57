# Regenerates the static images used in the README and articles.
# Run from the project root: source("data-raw/make-figures.R")
devtools::load_all()
library(ggplot2)

dir.create("man/figures", recursive = TRUE, showWarnings = FALSE)

shapes <- c(16, 17, 15, 18, 3)
pct <- function(v) paste0(v, "%")

staff_plot <- function(mode = c("default", "standard", "accessible")) {
  mode <- match.arg(mode)
  p <- ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
    geom_line() +
    geom_point() +
    scale_y_continuous(labels = pct, limits = c(0, NA)) +
    labs(
      title = "Instructional staff\nby employment type",
      x = "Year",
      y = "Percent of staff",
      color = "Employment type"
    )

  if (mode == "standard") {
    p <- p + scale_color_cornell("brand") + theme_cornell()
  }
  if (mode == "accessible") {
    p <- p +
      aes(shape = faculty_type) +
      labs(shape = "Employment type") +
      scale_color_cornell("accessible") +
      scale_shape_manual(values = shapes) +
      theme_cornell_accessible()
  }

  # Apply the complete theme first, then the legend tweaks.
  p +
    theme(legend.position = "bottom", legend.title.position = "top") +
    guides(color = guide_legend(ncol = 2), shape = guide_legend(ncol = 2))
}

for (m in c("default", "standard", "accessible")) {
  ggsave(
    file.path("man/figures", paste0("staff-", m, ".png")),
    staff_plot(m),
    width = 8,
    height = 6.5,
    dpi = 150,
    bg = "white"
  )
}
