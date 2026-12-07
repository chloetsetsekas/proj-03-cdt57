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
      title = "The Number of Part Time and Non-Tenure Track Faculty Has Increased",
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
    theme(legend.position = "right", legend.title.position = "top") +
    guides(color = guide_legend(ncol = 1), shape = guide_legend(ncol = 1))
}

for (m in c("default", "standard", "accessible")) {
  ggsave(
    file.path("man/figures", paste0("staff-", m, ".png")),
    staff_plot(m),
    width = 10,
    height = 5.5,
    dpi = 150,
    bg = "white"
  )
}


# ---- Figures for the "Getting started" article ----
dir.create("vignettes/figures", recursive = TRUE, showWarnings = FALSE)
save_fig <- function(name, p, w = 9, h = 5) {
  ggsave(
    file.path("vignettes/figures", name),
    p,
    width = w,
    height = h,
    dpi = 150,
    bg = "white"
  )
}

staff_2020 <- subset(instructional_staff, year == 2020)

bar_standard <- ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  scale_x_discrete(labels = scales::label_wrap(12)) +
  labs(
    title = "Part Time Staff Leads in 2020",
    x = "Employment type",
    y = "Percent of staff"
  ) +
  theme_cornell()
save_fig("started-bar-standard.png", bar_standard)

lines_standard <- ggplot(
  instructional_staff,
  aes(year, percent, color = faculty_type)
) +
  geom_line() +
  labs(
    title = "The Number of Part Time and Non-Tenure Track Faculty Has Increased",
    x = "Year",
    y = "Percent of staff",
    color = "Employment type"
  ) +
  scale_color_cornell("brand") +
  theme_cornell()
save_fig("started-lines-standard.png", lines_standard)

lines_accessible <- ggplot(
  instructional_staff,
  aes(year, percent, color = faculty_type, shape = faculty_type)
) +
  geom_line() +
  geom_point() +
  labs(
    title = "The Number of Part Time and Non-Tenure Track Faculty Has Increased",
    x = "Year",
    y = "Percent of staff",
    color = "Employment type",
    shape = "Employment type"
  ) +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
save_fig("started-lines-accessible.png", lines_accessible, w = 10, h = 5.5)


# ---- Figures for the "Accessibility choices" article ----
bg_names <- c("white", "light_gray", "dark_warm_gray", "sea_gray")
cc <- subset(cornell_colors(), !name %in% bg_names)
cc$ratio <- contrast_ratio(cc$hex)

contrast_fig <- ggplot(cc, aes(ratio, reorder(name, ratio), fill = hex)) +
  geom_col(color = "#444444", linewidth = 0.3) +
  geom_vline(xintercept = 3, linetype = "dashed") +
  geom_vline(xintercept = 4.5, linetype = "dotted") +
  scale_fill_identity() +
  labs(
    title = "Contrast of Cornell colors against white",
    x = "Contrast ratio",
    y = NULL,
    caption = "Dashed line: 3:1, the minimum for chart marks. Dotted line: 4.5:1, the minimum for normal text."
  ) +
  theme_cornell()
save_fig("access-contrast.png", contrast_fig, w = 9, h = 5.5)

# Simulated color vision: render the preview onto a PNG device.
save_cvd <- function(name, p, type, w = 10, h = 5.5) {
  png(
    file.path("vignettes/figures", name),
    width = w,
    height = h,
    units = "in",
    res = 100
  )
  preview_cvd(p, type, width = w, height = h)
  invisible(dev.off())
}
save_cvd("access-brand-deutan.png", lines_standard, "deutan")
save_cvd("access-brand-gray.png", lines_standard, "gray")
save_cvd("access-acc-deutan.png", lines_accessible, "deutan")
save_cvd("access-acc-gray.png", lines_accessible, "gray")


# ---- Figures for the "worked example" article ----
draft <- ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(x = "Year", y = "Percent of staff", color = "Employment type")
save_fig("worked-draft.png", draft, w = 10, h = 5)

final <- ggplot(
  instructional_staff,
  aes(year, percent, color = faculty_type, shape = faculty_type)
) +
  geom_line() +
  geom_point() +
  labs(
    title = "Part-time and non-tenure-track staff grew\nas tenured staff shrank",
    x = "Year",
    y = "Percent of staff",
    color = "Employment type",
    shape = "Employment type",
    caption = "Percent of instructional staff in each employment type. Years are not evenly spaced."
  ) +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
save_fig("worked-final.png", final, w = 10, h = 6)
save_cvd("worked-final-gray.png", final, "gray", w = 10, h = 6)
