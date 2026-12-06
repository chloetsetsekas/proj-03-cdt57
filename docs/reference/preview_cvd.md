# Preview a plot under simulated color vision deficiency

Renders a ggplot to a temporary PNG, transforms every pixel with
[`colorspace::deutan()`](https://zeileis.codeberg.page/colorspace/reference/simulate_cvd.html),
[`colorspace::protan()`](https://zeileis.codeberg.page/colorspace/reference/simulate_cvd.html),
[`colorspace::tritan()`](https://zeileis.codeberg.page/colorspace/reference/simulate_cvd.html),
or a grayscale conversion, and draws the result.

## Usage

``` r
preview_cvd(
  plot,
  type = c("deutan", "protan", "tritan", "gray"),
  width = 7,
  height = 4.5
)
```

## Arguments

- plot:

  A ggplot object.

- type:

  One of `"deutan"`, `"protan"`, `"tritan"`, or `"gray"`.

- width, height:

  Size in inches used for the preview render.

## Value

Invisibly, the transformed image array.

## Details

The plot is drawn to a temporary PNG, every pixel is transformed with
the simulations in the colorspace package, and the result is drawn to
the current graphics device. The legend, axes, and title change too, not
just the data colors.

The types are `"deutan"`, `"protan"`, and `"tritan"`, three kinds of
color vision deficiency, and `"gray"`, which shows how the chart prints
in black and white. The simulations are approximate, and people's vision
varies.

To save a preview, open a graphics device first, such as
`png("preview.png")`, call `preview_cvd()`, and close it with
[`dev.off()`](https://rdrr.io/r/grDevices/dev.html).

## See also

[`contrast_ratio()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/contrast_ratio.md)
to measure a color,
[`scale_color_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/scale_color_cornell.md)
for the palettes, and
[`vignette("accessibility-choices")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/accessibility-choices.md)
for a full example.

## Examples

``` r

library(ggplot2)

# Standard Cornell: do the lines stay distinct under deuteranopia and in grayscale?
p <- ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(x = "Year", y = "Percent of staff", color = "Employment type") +
  scale_color_cornell("brand") +
  theme_cornell()
preview_cvd(p, "deutan")

preview_cvd(p, "gray")


# Accessible Cornell: shapes keep the groups apart even in grayscale
p_acc <- ggplot(instructional_staff,
                aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type") +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
preview_cvd(p_acc, "gray")
```
