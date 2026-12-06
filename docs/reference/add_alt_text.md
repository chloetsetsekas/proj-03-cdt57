# Attach alt text to a ggplot

Stores alt text in the plot with `labs(alt = )`. Recent versions of
knitr and Quarto can use it as the figure's alt text; you can also read
it back with
[`ggplot2::get_alt_text()`](https://ggplot2.tidyverse.org/reference/get_alt_text.html).

## Usage

``` r
add_alt_text(plot, text = generate_alt_text(plot))
```

## Arguments

- plot:

  A ggplot object.

- text:

  Alt text. Defaults to `generate_alt_text(plot)`.

## Value

The plot, with alt text attached.

## Details

The text is stored in the plot, so it travels with the object, and the
plot draws the same as before. Read it back with
[`ggplot2::get_alt_text()`](https://ggplot2.tidyverse.org/reference/get_alt_text.html).

Whether the text reaches a reader depends on the tool that makes the
final document. The most dependable way is to also set the figure's alt
text where the figure is created, with `fig.alt` in R Markdown or
`fig-alt` in Quarto. See
[`vignette("alt-text")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/alt-text.md).

## See also

[`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md)
to draft the description.

## Examples

``` r

library(ggplot2)
staff_2020 <- subset(instructional_staff, year == 2020)
p <- ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  labs(x = "Employment type", y = "Percent of staff")

# Attach generated alt text
p1 <- add_alt_text(p)
ggplot2::get_alt_text(p1)
#> [1] "The figure is a bar chart that displays percent of staff by employment type, with 5 bars. The x axis shows employment type (categories: Full-Time tenured, Full-Time tenure-track, Full-Time non-tenure-track, Part-Time, Graduate Student Employees). The y axis shows percent of staff (0 to 35). The percent of staff by employment type is Full-Time tenured (16.2), Full-Time tenure-track (6.9), Full-Time non-tenure-track (21.7), Part-Time (35), Graduate Student Employees (20.2). The highest percent of staff is Part-Time (35), and the lowest is Full-Time tenure-track (6.9). All numbers are approximate."

# Or write your own
alt <- "Bar chart of the percent of instructional staff in each employment type in 2020."
p2 <- add_alt_text(p, alt)
ggplot2::get_alt_text(p2)
#> [1] "Bar chart of the percent of instructional staff in each employment type in 2020."
```
