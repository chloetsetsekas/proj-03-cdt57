# Cornell-styled ggplot2 themes

Two complete ggplot2 themes with the same layout. `theme_cornell()` is
the standard Cornell look. `theme_cornell_accessible()` is the same look
made easier to read for people with low vision or color vision
deficiencies.

## Usage

``` r
theme_cornell(base_size = 12, base_family = "")

theme_cornell_accessible(base_size = 16, base_family = "")
```

## Arguments

- base_size:

  Base font size in points. Defaults to 12 for `theme_cornell()` and 16
  for `theme_cornell_accessible()`.

- base_family:

  Font family. The default uses the graphics device font. Cornell brand
  fonts are licensed and are not bundled.

## Value

A ggplot2 theme object.

## Details

Both themes are built on
[`ggplot2::theme_minimal()`](https://ggplot2.tidyverse.org/reference/ggtheme.html):
a white background, light gray major gridlines, no minor gridlines, dark
gray text, and a bold carnelian title. Geoms with no mapped color (a
one-series bar chart, histogram, scatter plot, or line) default to
carnelian (`#B31B1B`).

The accessible theme changes only size and thickness: larger text,
thicker lines, and larger points. It does not change the layout. For the
full accessible look, pair it with `scale_color_cornell("accessible")`
and map a second aesthetic, `shape`, so color is never the only cue.

Large text needs more horizontal room. If category labels collide,
stagger them with `guides(x = guide_axis(n.dodge = 2))` or flip the
chart with
[`coord_flip()`](https://ggplot2.tidyverse.org/reference/coord_flip.html).

These themes are unofficial and not affiliated with Cornell University.

## See also

[`scale_color_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/scale_color_cornell.md)
for matching color scales,
[`cornell_palettes()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_palettes.md)
for the palettes, and
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
to check a chart under color vision deficiency.

## Examples

``` r
library(ggplot2)

# Standard: one series, so the bars default to carnelian
staff_2020 <- subset(instructional_staff, year == 2020)
ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  scale_x_discrete(labels = scales::label_wrap(12)) +
  labs(title = "Instructional staff in 2020",
       x = "Employment type", y = "Percent of staff") +
  theme_cornell()


# Standard: several series, using the brand palette
ggplot(instructional_staff,
       aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff", color = "Employment type") +
  scale_color_cornell("brand") +
  theme_cornell()


# Accessible: color plus point shape
ggplot(instructional_staff,
       aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type") +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
```
