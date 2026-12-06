# Cornell brand colors with accessibility metadata

Returns the colors from Cornell's published web palette, along with the
guide's own usage tier: `"any"` text size, `"large"` text only, or
`"graphic"` elements only.

## Usage

``` r
cornell_colors(tier = NULL, use = NULL)
```

## Arguments

- tier:

  Optional filter: `"primary"`, `"secondary"`, or `"accent"`.

- use:

  Optional filter: `"any"`, `"large"`, `"graphic"`, or `"background"`.

## Value

A data frame with columns `name`, `hex`, `tier`, `use`.

## Details

The `tier` column says whether a color is primary, secondary, or an
accent in Cornell's brand guide. The `use` column is the guide's own
label: `"any"` means any text size, `"large"` means large text only,
`"graphic"` means graphic elements only, and `"background"` means
background areas.

These labels describe web design, not charts, and they are not a measure
of contrast. Measure a color with
[`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
before using it for chart marks.

## See also

[`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
and
[`wcag_level()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/wcag_level.md)
to measure these colors, and
[`cornell_palettes()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/cornell_palettes.md)
for the palettes used in charts.

## Examples

``` r
cornell_colors()
#>              name     hex      tier        use
#> 1       carnelian #B31B1B   primary        any
#> 2       dark_gray #222222   primary        any
#> 3           white #FFFFFF   primary background
#> 4      light_gray #F7F7F7 secondary background
#> 5  dark_warm_gray #A2998B secondary background
#> 6        sea_gray #9FAD9F secondary background
#> 7       link_blue #006699    accent        any
#> 8            navy #073949    accent        any
#> 9   green_graphic #6EB43F    accent    graphic
#> 10    green_large #578E32    accent      large
#> 11     green_text #4B7B2B    accent        any
#> 12 orange_graphic #F8981D    accent    graphic
#> 13   orange_large #D47500    accent      large
#> 14    red_graphic #EF4035    accent    graphic
#> 15       red_text #DF1E12    accent        any
cornell_colors(tier = "accent")
#>             name     hex   tier     use
#> 1      link_blue #006699 accent     any
#> 2           navy #073949 accent     any
#> 3  green_graphic #6EB43F accent graphic
#> 4    green_large #578E32 accent   large
#> 5     green_text #4B7B2B accent     any
#> 6 orange_graphic #F8981D accent graphic
#> 7   orange_large #D47500 accent   large
#> 8    red_graphic #EF4035 accent graphic
#> 9       red_text #DF1E12 accent     any
```
