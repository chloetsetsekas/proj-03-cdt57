# Classify a contrast ratio by WCAG level

Classify a contrast ratio by WCAG level

## Usage

``` r
wcag_level(ratio)
```

## Arguments

- ratio:

  Numeric contrast ratio(s), e.g. from
  [`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md).

## Value

A character vector: `"fails"`, `"graphics/large text"` (at least 3:1),
or `"all text"` (at least 4.5:1).

## Details

A ratio below 3 is `"fails"`. A ratio from 3 up to 4.5 is
`"graphics/large text"`, which is enough for chart marks and large text.
A ratio of 4.5 or more is `"all text"`.

## See also

[`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
to compute a ratio, and
[`cornell_colors()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_colors.md)
for the Cornell colors.

## Examples

``` r

# Which brand-palette colors are safe for chart marks on a white background?
pal <- cornell_palettes("brand")
ratio <- contrast_ratio(pal)
data.frame(color = names(pal), ratio = round(ratio, 2),
           level = wcag_level(ratio))
#>       color ratio    level
#> 1 carnelian  6.80 all text
#> 2      blue  6.25 all text
#> 3      navy 12.42 all text
#> 4    orange  2.21    fails
#> 5     green  2.54    fails
#> 6 warm_gray  2.81    fails
```
