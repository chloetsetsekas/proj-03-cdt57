# Cornell discrete color and fill scales

Cornell discrete color and fill scales

## Usage

``` r
scale_color_cornell(palette = c("brand", "accessible"), ...)

scale_colour_cornell(palette = c("brand", "accessible"), ...)

scale_fill_cornell(palette = c("brand", "accessible"), ...)
```

## Arguments

- palette:

  `"brand"` or `"accessible"`; see
  [`cornell_palettes()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_palettes.md).

- ...:

  Passed to
  [`ggplot2::scale_colour_manual()`](https://ggplot2.tidyverse.org/reference/scale_manual.html)
  or
  [`ggplot2::scale_fill_manual()`](https://ggplot2.tidyverse.org/reference/scale_manual.html).

## Value

A ggplot2 scale.

## Details

Discrete scales for ggplot2 that use a Cornell palette. `"brand"` uses
the published Cornell web colors and leads with carnelian.
`"accessible"` uses five colors that all have at least 3:1 contrast
against white and stay distinguishable under simulated color vision
deficiency.

The accessible palette has five colors, so it supports up to five
groups. ggplot2 stops with an error when a variable has more levels than
the palette has colors. For more groups, use facets, direct labels, or
fewer categories.

To keep each group's color the same when you show only some of the
groups, set `limits` to all of the levels and `breaks` to the ones you
want to show.

Pair the accessible scale with a second aesthetic, such as `shape`, so
color is never the only cue. See
[`vignette("accessibility-choices")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/accessibility-choices.md)
for the reasoning.

## See also

[`cornell_palettes()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_palettes.md)
for the colors themselves,
[`theme_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/theme_cornell.md)
for the matching themes, and
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
to check a chart under color vision deficiency.

## Examples

``` r

library(ggplot2)

# Brand palette
ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(x = "Year", y = "Percent of staff", color = "Employment type") +
  scale_color_cornell("brand") +
  theme_cornell()


# Accessible palette, with shape as a second cue
ggplot(instructional_staff,
       aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type") +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()


# Fill scale: bars colored by employment type
staff_2020 <- subset(instructional_staff, year == 2020)
ggplot(staff_2020, aes(faculty_type, percent, fill = faculty_type)) +
  geom_col(show.legend = FALSE) +
  scale_x_discrete(labels = scales::label_wrap(12)) +
  labs(x = "Employment type", y = "Percent of staff") +
  scale_fill_cornell("accessible") +
  theme_cornell_accessible()
```
