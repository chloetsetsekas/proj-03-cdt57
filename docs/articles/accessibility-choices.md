# Accessibility choices

cornellviz has two versions because the brand palette and the needs of
readers don’t always line up. This article gives the reasoning and the
evidence behind the accessible version. The tables below are computed
when this site is built, and the charts are saved images made by
`data-raw/make-figures.R`.

> Unofficial: this package is not affiliated with or endorsed by Cornell
> University.

``` r

library(cornellviz)
```

## The problem

Cornell publishes a web color palette with usage notes. Some accent
colors are labeled for graphic elements only, some for large text, and
some for text of any size. Those labels were written for web design. A
chart is different: its lines, bars, and points carry information, so
readers have to be able to see them clearly.

Two questions decide whether a color works in a chart:

1.  **Is it dark or light enough against the background?** The Web
    Content Accessibility Guidelines (WCAG) measure this as a contrast
    ratio from 1:1 (no difference) to 21:1 (black on white). For chart
    marks that carry information, they ask for at least 3:1 against the
    background. For normal text, they ask for 4.5:1.
2.  **Can readers tell the colors apart from each other?** This depends
    on color vision. Some people see red and green shades as similar,
    and a chart printed in black and white loses color entirely.

## How the brand colors measure up

[`cornell_colors()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_colors.md)
lists the colors from Cornell’s published palette, with the usage label
from the brand guide. Here are the accent and primary colors, measured
against white:

``` r

brand <- subset(cornell_colors(),
                !name %in% c("white", "light_gray", "dark_warm_gray", "sea_gray"))
brand$ratio <- round(contrast_ratio(brand$hex), 2)
brand$level <- wcag_level(brand$ratio)

knitr::kable(
  brand[order(-brand$ratio), c("name", "hex", "use", "ratio", "level")],
  col.names = c("Color", "Hex", "Cornell's label", "Contrast on white",
                "WCAG level"),
  row.names = FALSE
)
```

| Color | Hex | Cornell’s label | Contrast on white | WCAG level |
|:---|:---|:---|---:|:---|
| dark_gray | \#222222 | any | 15.91 | all text |
| navy | \#073949 | any | 12.42 | all text |
| carnelian | \#B31B1B | any | 6.80 | all text |
| link_blue | \#006699 | any | 6.25 | all text |
| green_text | \#4B7B2B | any | 5.04 | all text |
| red_text | \#DF1E12 | any | 4.85 | all text |
| green_large | \#578E32 | large | 3.95 | graphics/large text |
| red_graphic | \#EF4035 | graphic | 3.85 | graphics/large text |
| orange_large | \#D47500 | large | 3.31 | graphics/large text |
| green_graphic | \#6EB43F | graphic | 2.54 | fails |
| orange_graphic | \#F8981D | graphic | 2.21 | fails |

![Horizontal bar chart of the contrast ratio against white for eleven
Cornell colors, each bar filled with its own color. Dark gray is highest
at about 15.9, then navy at about 12.4. The graphic-only orange, at
about 2.2, and the graphic-only green, at about 2.5, fall short of the
dashed 3:1 line. The large-text orange, at about 3.3, is just past the
line.](figures/access-contrast.png)

Horizontal bar chart of the contrast ratio against white for eleven
Cornell colors, each bar filled with its own color. Dark gray is highest
at about 15.9, then navy at about 12.4. The graphic-only orange, at
about 2.2, and the graphic-only green, at about 2.5, fall short of the
dashed 3:1 line. The large-text orange, at about 3.3, is just past the
line.

What stands out:

- The colors Cornell labels “any text size” all reach at least 4.5:1.
- The “large text” colors fall between 3:1 and 4.5:1. They work for
  chart marks, but not for small text.
- The orange and green labeled “graphic elements only” fall below 3:1.

Cornell’s label is not wrong. It describes decorative uses, such as line
breaks and color blocks, and WCAG does not require contrast for purely
decorative graphics. A chart mark is different, because the reader needs
it to understand the data. So a color can follow the brand guide and
still be a poor choice for a line or a bar.

## What color vision deficiency changes

Color vision deficiency is common, and the red-green forms are the most
common.
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
shows how a chart looks to someone with one of them. It simulates
deuteranopia, protanopia, and tritanopia, and also a grayscale view for
black-and-white printing.

Here is the standard version of the staff chart, as seen with
deuteranopia and in grayscale:

![The standard Cornell chart as seen with deuteranopia, a form of
red-green color blindness. The carnelian and green lines both turn olive
shades, which makes them harder to tell
apart.](figures/access-brand-deutan.png)

The standard Cornell chart as seen with deuteranopia, a form of
red-green color blindness. The carnelian and green lines both turn olive
shades, which makes them harder to tell apart.

![The standard Cornell chart in grayscale. Several of the lines become
similar shades of gray, so the groups are hard to tell
apart.](figures/access-brand-gray.png)

The standard Cornell chart in grayscale. Several of the lines become
similar shades of gray, so the groups are hard to tell apart.

The brand palette leads with carnelian and uses green and orange. These
shades are exactly what red-green color blindness merges. In grayscale,
carnelian and the blues end up almost the same lightness. A chart that
relies on color alone fails some readers.

## The accessible palette

`cornell_palettes("accessible")` follows three rules:

1.  Every color has at least 3:1 contrast against white.
2.  The colors stay distinguishable under simulated red-green and
    blue-yellow color blindness.
3.  The colors differ in lightness where possible, so they also work in
    grayscale.

``` r

pal <- cornell_palettes("accessible")
knitr::kable(data.frame(Color = names(pal), Hex = unname(pal),
                        `Contrast on white` = round(contrast_ratio(pal), 2),
                        check.names = FALSE))
```

| Color     | Hex      | Contrast on white |
|:----------|:---------|------------------:|
| navy      | \#073949 |             12.42 |
| orange    | \#D47500 |              3.31 |
| blue      | \#006699 |              6.25 |
| carnelian | \#B31B1B |              6.80 |
| gray      | \#6E6E6E |              5.10 |

Navy, link blue, and carnelian are Cornell colors. The orange is the
darker “large text” orange, which passes 3:1 where the lighter “graphic
elements only” orange does not. The fifth color, gray, is not a Cornell
brand color.

## Why the fifth color is not a brand color

The brand palette alone could not supply a fifth color. The table checks
each Cornell candidate against the four colors above, in normal vision
and in three simulated color vision deficiencies. Each number is the
smallest difference between any two colors in the set, so a larger
number means the closest pair is easier to tell apart.

``` r

others <- unname(cornell_palettes("accessible")[1:4])
cands <- c("Dark gray (brand)" = "#222222",
           "Green (brand)" = "#4B7B2B",
           "Secondary red (brand)" = "#DF1E12",
           "Neutral gray (chosen)" = "#6E6E6E")

lab <- function(cols) {
  grDevices::convertColor(t(grDevices::col2rgb(cols)) / 255,
                          from = "sRGB", to = "Lab")
}
closest <- function(cols) {
  d <- as.matrix(stats::dist(lab(cols)))
  diag(d) <- Inf
  round(min(d), 1)
}

res <- do.call(rbind, lapply(names(cands), function(n) {
  set <- c(others, cands[[n]])
  data.frame(Candidate = n, Hex = cands[[n]],
             `Contrast on white` = round(contrast_ratio(cands[[n]]), 2),
             Normal = closest(set),
             Deutan = closest(colorspace::deutan(set)),
             Protan = closest(colorspace::protan(set)),
             Tritan = closest(colorspace::tritan(set)),
             check.names = FALSE)
}))
knitr::kable(res)
```

| Candidate             | Hex      | Contrast on white | Normal | Deutan | Protan | Tritan |
|:----------------------|:---------|------------------:|-------:|-------:|-------:|-------:|
| Dark gray (brand)     | \#222222 |             15.91 |   19.2 |   18.0 |   16.0 |   20.8 |
| Green (brand)         | \#4B7B2B |              5.04 |   28.2 |   11.1 |   16.0 |   14.5 |
| Secondary red (brand) | \#DF1E12 |              4.85 |   20.8 |   11.2 |   15.4 |   19.3 |
| Neutral gray (chosen) | \#6E6E6E |              5.10 |   28.2 |   27.7 |   26.0 |   22.7 |

The dark gray sits too close to navy, and the green and the secondary
red run into carnelian when red-green vision is simulated. A neutral
gray keeps every pair of colors apart, so the accessible palette uses
it. It is the one color that leaves the Cornell palette. Using it is a
tradeoff between staying on brand and being readable, and the package
makes that choice visible in the documentation and not hidden in the
code.

## Color is never the only cue

Even a good palette can’t make five colors look different in grayscale.
This table shows the contrast between each pair of accessible colors
once color is removed. Values close to 1 mean two colors have almost the
same lightness:

``` r

gray <- colorspace::desaturate(pal, 1)
names(gray) <- names(pal)
knitr::kable(round(outer(gray, gray, Vectorize(contrast_ratio)), 2))
```

|           | navy | orange | blue | carnelian | gray |
|:----------|-----:|-------:|-----:|----------:|-----:|
| navy      | 1.00 |   3.75 | 1.98 |      1.83 | 2.44 |
| orange    | 3.75 |   1.00 | 1.89 |      2.05 | 1.54 |
| blue      | 1.98 |   1.89 | 1.00 |      1.08 | 1.23 |
| carnelian | 1.83 |   2.05 | 1.08 |      1.00 | 1.33 |
| gray      | 2.44 |   1.54 | 1.23 |      1.33 | 1.00 |

Link blue and carnelian have nearly the same lightness, which is why the
accessible version also uses **point shapes**. Every group gets its own
shape, so a reader can follow a line even if its color looks like
another’s.

``` r

ggplot(instructional_staff,
       aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
```

![The accessible Cornell chart as seen with deuteranopia. The five lines
stay distinct from each other, and each has its own point
shape.](figures/access-acc-deutan.png)

The accessible Cornell chart as seen with deuteranopia. The five lines
stay distinct from each other, and each has its own point shape.

![The accessible Cornell chart in grayscale. The lines are different
shades of gray, and each has its own point shape, so the five groups can
still be told apart.](figures/access-acc-gray.png)

The accessible Cornell chart in grayscale. The lines are different
shades of gray, and each has its own point shape, so the five groups can
still be told apart.

## What else the accessible theme changes

The accessible theme keeps the layout of the standard theme and changes
only how big things are:

- **Larger text.** The base font size is 16 points, compared with 12 in
  the standard theme.
- **Thicker lines.** Lines, gridlines, and axis ticks are heavier.
- **Larger points.** Points are bigger, so shapes are easier to
  recognize.

Large text needs room. If category labels crowd each other, stagger them
with `guides(x = guide_axis(n.dodge = 2))` or flip the chart with
[`coord_flip()`](https://ggplot2.tidyverse.org/reference/coord_flip.html).

## Tradeoffs and limits

- **Up to five groups.** The accessible palette has five colors. For
  more groups, use facets, direct labels, or fewer categories.
- **Less of the brand.** The accessible version drops two of Cornell’s
  accent colors for charts and adds one neutral gray that isn’t a brand
  color. It keeps carnelian.
- **Contrast is measured against white.** If your chart has a colored
  background, check the ratios again with
  `contrast_ratio(color, bg = "#hex")`.
- **Contrast is not the same as telling colors apart.** A 3:1 ratio is
  about a color against its background. It says nothing about two colors
  being different from each other, which is why the shapes matter.
- **The simulations are approximate.** People’s vision varies. For
  important charts, check with real readers.
- **Fonts are not bundled.** Cornell’s brand fonts are licensed. The
  themes use your graphics device’s default font.

## Check your own charts

``` r

# Is a color clear enough to use for a chart mark?
colors <- c("#B31B1B", "#F8981D")
contrast_ratio(colors)
wcag_level(contrast_ratio(colors))

# How does a chart look with color blindness, or in grayscale?
preview_cvd(my_plot, "deutan")
preview_cvd(my_plot, "gray")
```

Alt text is the other half of accessibility. See [Writing alt
text](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/alt-text.md)
for how to describe a chart for readers who can’t see it.
