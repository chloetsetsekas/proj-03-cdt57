# cornellviz

> **Unofficial.** This package is not affiliated with or endorsed by
> Cornell University.

**Cornell-styled ggplot2 charts, plus an accessible version for readers
with color blindness or low vision.**

[Try it
out](https://01a24d1d-b6df-3a9c-f627-916783b9ace0.share.connect.posit.cloud)
  Compare the versions and see generated alternative text in a Shiny
app.

## Before and after

The same chart in ggplot2’s default style, standard Cornell, and
accessible Cornell.

**Default ggplot2**

![Line chart of instructional staff by employment type in the default
ggplot2 style, with a gray background and default colors. Part-time
staff rise from 24 percent in 1975 to about 42 percent in 2014, then
fall to about 35 percent. Full-time tenured staff fall from 29 percent
to about 15 percent.](reference/figures/staff-default.png)

**Standard Cornell**

![The same line chart in the standard Cornell style, with a white
background, light gray gridlines, a carnelian title, and a palette that
leads with carnelian red.](reference/figures/staff-standard.png)

**Accessible Cornell**

![The same line chart in the accessible Cornell style, with larger text,
thicker lines, a high-contrast palette, and a different point shape for
each employment type.](reference/figures/staff-accessible.png)

## Who it’s for

cornellviz is for anyone at Cornell who makes charts: students writing
reports, staff building dashboards, and researchers preparing figures.
You don’t need to know the color or accessibility rules. Pick a version
and add one line to your ggplot2 code.

## Install and use

``` r

# install.packages("remotes")
remotes::install_github("chloetsetsekas/proj-03-cdt57")
```

``` r

library(cornellviz)
library(ggplot2)

ggplot(instructional_staff,
       aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
```

Swap in `scale_color_cornell("brand")` and
[`theme_cornell()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/theme_cornell.md)
for the standard version.

## How to cite

Tsetsekas, C. (2026). *cornellviz: Cornell-styled and accessible ggplot2
themes* (R package version 0.0.0.9000).
<https://github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57>

## License

MIT. See the [license
file](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/LICENSE.md).
