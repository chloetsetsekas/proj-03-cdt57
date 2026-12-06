# WCAG contrast ratio between colors

WCAG contrast ratio between colors

## Usage

``` r
contrast_ratio(fg, bg = "#FFFFFF")
```

## Arguments

- fg:

  Foreground color(s) as hex strings.

- bg:

  Background color (single value). Default white.

## Value

Numeric vector of contrast ratios (1 to 21).

## Details

The ratio follows the Web Content Accessibility Guidelines (WCAG 2). It
runs from 1 (no difference) to 21 (black on white). WCAG asks for at
least 3:1 for graphics and large text, and at least 4.5:1 for normal
text.

The ratio compares a color with its background. It does not say whether
two chart colors can be told apart from each other, so a chart can pass
this check and still be hard to read in grayscale. Use
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
to check that.

## See also

[`wcag_level()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/wcag_level.md)
to turn a ratio into a level,
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
to preview a chart, and
[`cornell_colors()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_colors.md)
for the Cornell colors.

## Examples

``` r

# Contrast against white for the colors used to plot the five employment types
pal <- cornell_palettes("accessible")
data.frame(color = names(pal), hex = unname(pal),
           ratio = round(contrast_ratio(pal), 2))
#>       color     hex ratio
#> 1      navy #073949 12.42
#> 2    orange #D47500  3.31
#> 3      blue #006699  6.25
#> 4 carnelian #B31B1B  6.80
#> 5      gray #6E6E6E  5.10
```
