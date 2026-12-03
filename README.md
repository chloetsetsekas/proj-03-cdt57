# cornellviz

> **Unofficial.** This package is not affiliated with or endorsed by Cornell University.

cornellviz provides ggplot2 themes, color scales, and palettes based on Cornell's published web color palette. It also includes an accessible variant for color vision deficiency and low vision, plus tools for checking and describing your charts.

## Installation

```r
# install.packages("remotes")
remotes::install_github("info3312-fa26/proj-03-cdt57")
```

## Standard Cornell mode

```r
library(cornellviz)
library(ggplot2)

ggplot(mpg, aes(class)) +
  geom_bar() +
  labs(title = "Vehicles by class") +
  theme_cornell()
```

Built on `theme_minimal()`, with a white background and light gray gridlines. With no color mapped, geoms default to carnelian.

## Accessible mode

```r
ggplot(mpg, aes(displ, hwy, color = drv, shape = drv)) +
  geom_point() +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
```

Same layout as standard mode, with larger text, thicker lines, and larger points. The accessible palette (navy, orange, blue, carnelian) clears 3:1 contrast on white and stays separable in grayscale. Always map a second aesthetic such as shape, so color is never the only signal.

## Accessibility tools

| Function | What it does |
|---|---|
| `contrast_ratio()`, `wcag_level()` | Check WCAG contrast between colors |
| `preview_cvd()` | Preview a plot under simulated color vision deficiency |
| `generate_alt_text()` | Describe a plot's structure and trend as alt text |
| `add_alt_text()` | Attach alt text to a plot |

## Why two modes?

Cornell's own palette labels some accent colors "graphic elements only." Several of these fall below 3:1 contrast on white, and carnelian and blue collapse to nearly the same gray in grayscale. The accessible mode swaps in colors that pass and adds redundancy through shapes and larger sizing.

## Links

- Documentation site: *add link once published*
- Shiny app: *add link once published*

## License

MIT