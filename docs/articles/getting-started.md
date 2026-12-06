# Getting started

cornellviz adds a Cornell look to your ggplot2 charts. It comes in two
versions: a **standard** version for on-brand charts, and an
**accessible** version that is easier to read for people with color
blindness or low vision. This article walks through both, using the
`instructional_staff` data that comes with the package.

> Unofficial: this package is not affiliated with or endorsed by Cornell
> University.

## Install

``` r

# install.packages("remotes")
remotes::install_github("info3312-fa26/proj-03-cdt57")
```

``` r

library(cornellviz)
library(ggplot2)
```

## Your first chart

Add
[`theme_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/theme_cornell.md)
to any ggplot2 chart. When you don’t map a color, the bars, points, or
lines default to carnelian, Cornell’s signature red.

``` r

staff_2020 <- subset(instructional_staff, year == 2020)

ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  scale_x_discrete(labels = scales::label_wrap(12)) +
  labs(title = "Instructional staff in 2020",
       x = "Employment type", y = "Percent of staff") +
  theme_cornell()
```

![Bar chart of the percent of instructional staff in each of five
employment types in 2020, with all bars in carnelian red on a white
background with light gray gridlines.](figures/started-bar-standard.png)

Bar chart of the percent of instructional staff in each of five
employment types in 2020, with all bars in carnelian red on a white
background with light gray gridlines.

## Charts with several groups

To color by group, add a Cornell color scale.
`scale_color_cornell("brand")` uses the Cornell palette, leading with
carnelian.

``` r

ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff", color = "Employment type") +
  scale_color_cornell("brand") +
  theme_cornell()
```

![Line chart of the percent of instructional staff in five employment
types from 1975 to 2023, using the standard Cornell palette. The
part-time line rises and then falls, and the full-time tenured line
falls.](figures/started-lines-standard.png)

Line chart of the percent of instructional staff in five employment
types from 1975 to 2023, using the standard Cornell palette. The
part-time line rises and then falls, and the full-time tenured line
falls.

Use
[`scale_fill_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/scale_color_cornell.md)
for filled shapes such as bars.

## Switch to the accessible version

Change two things: the scale and the theme. Then map a second visual
cue, such as `shape`, to the same variable, so color is never the only
way to tell the groups apart.

``` r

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

![The same line chart in the accessible version, with larger text,
thicker lines, a high-contrast palette, and a different point shape for
each employment type.](figures/started-lines-accessible.png)

The same line chart in the accessible version, with larger text, thicker
lines, a high-contrast palette, and a different point shape for each
employment type.

The accessible theme has the same layout as the standard one, with
larger text, thicker lines, and larger points. Its palette has five
colors, and all of them have strong contrast against a white background.

## The palettes

[`cornell_palettes()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_palettes.md)
returns a palette as a named vector of colors:

``` r

cornell_palettes("accessible")
cornell_palettes("brand")
```

| Palette        | Colors                                          |
|----------------|-------------------------------------------------|
| `"brand"`      | carnelian, blue, navy, orange, green, warm gray |
| `"accessible"` | navy, orange, blue, carnelian, gray             |

The accessible palette has five colors, so it supports up to five
groups. With more groups, use shapes, direct labels, or facets.

## Which version should I use?

- Use the **standard** version when a chart needs to match Cornell’s
  look and your readers can see all of its colors clearly.
- Use the **accessible** version when you can’t be sure how your readers
  see color, for example in reports, public pages, or anything shared
  widely. It also holds up better in black and white print.
- Either way, check your chart with
  [`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md),
  and write alt text with
  [`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md).

## Tips

- **Crowded labels.** Larger text needs more horizontal room. Stagger
  category labels with `guides(x = guide_axis(n.dodge = 2))`, or flip
  the chart with
  [`coord_flip()`](https://ggplot2.tidyverse.org/reference/coord_flip.html).
- **Fonts.** The themes use your graphics device’s default font.
  Cornell’s brand fonts are licensed, so they aren’t bundled.
- **Contrast.** To check a color yourself, use
  [`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
  and
  [`wcag_level()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/wcag_level.md).
