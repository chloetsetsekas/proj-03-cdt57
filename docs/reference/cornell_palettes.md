# Cornell discrete palettes

`"brand"` uses the published Cornell web colors freely, including some
that Cornell labels graphic-only. `"accessible"` uses only colors with
at least 3:1 contrast against white, ordered so they stay
distinguishable under red-green color vision deficiency and in
grayscale. It has five colors; used it with point shape for double
encoding.

## Usage

``` r
cornell_palettes(name = c("brand", "accessible"))
```

## Arguments

- name:

  `"brand"` or `"accessible"`.

## Value

A named character vector of hex colors.

## Details

`"brand"` has six colors from Cornell's published web palette, led by
carnelian. Some of them, such as the lighter orange and green, have less
than 3:1 contrast against white, which can make chart marks hard to see.

`"accessible"` has five colors: navy, orange, blue, carnelian, and a
neutral gray. The gray is not a Cornell brand color. Every color has at
least 3:1 contrast against white.

## See also

[`scale_color_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/scale_color_cornell.md)
to use a palette in a chart,
[`cornell_colors()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_colors.md)
for the full list of Cornell colors, and
[`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
to measure a color.

## Examples

``` r

cornell_palettes("accessible")
#>      navy    orange      blue carnelian      gray 
#> "#073949" "#D47500" "#006699" "#B31B1B" "#6E6E6E" 
cornell_palettes("brand")
#> carnelian      blue      navy    orange     green warm_gray 
#> "#B31B1B" "#006699" "#073949" "#F8981D" "#6EB43F" "#A2998B" 

# Use a palette directly with a manual scale
library(ggplot2)
ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  scale_color_manual(values = unname(cornell_palettes("accessible")))
```
