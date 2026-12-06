# A worked example

This article takes one chart from raw numbers to a finished figure that
is on brand, readable with color blindness or low vision, and described
in words. It uses the `instructional_staff` data that comes with the
package, and it shows where each cornellviz tool fits.

> Unofficial: this package is not affiliated with or endorsed by Cornell
> University.

``` r

library(cornellviz)
library(ggplot2)

# Print long text wrapped, so it is easy to read here.
show <- function(x) writeLines(strwrap(x, width = 80))
```

## The question

How has the mix of instructional staff changed over time? We want a
chart that shows the answer to a general reader, whatever their vision.

## Step 1: look at the data

`instructional_staff` has one row for each employment type and year. The
`percent` column is the share of instructional staff in that group, so
each year adds up to about 100.

``` r

head(instructional_staff, 5)
#>                 faculty_type year percent
#> 1          Full-Time tenured 1975    29.0
#> 2     Full-Time tenure-track 1975    16.1
#> 3 Full-Time non-tenure-track 1975    10.3
#> 4                  Part-Time 1975    24.0
#> 5 Graduate Student Employees 1975    20.5
```

Comparing the first and last years shows the main story:

``` r

ends <- subset(instructional_staff, year %in% c(1975, 2023))
wide <- reshape(ends, idvar = "faculty_type", timevar = "year",
                direction = "wide")
names(wide) <- c("Employment type", "1975", "2023")
knitr::kable(wide, row.names = FALSE)
```

| Employment type            | 1975 | 2023 |
|:---------------------------|-----:|-----:|
| Full-Time tenured          | 29.0 | 15.3 |
| Full-Time tenure-track     | 16.1 |  6.4 |
| Full-Time non-tenure-track | 10.3 | 22.8 |
| Part-Time                  | 24.0 | 34.7 |
| Graduate Student Employees | 20.5 | 20.8 |

Full-time tenured staff make up a much smaller share in 2023 than in
1975, while part-time and full-time non-tenure-track staff make up more.
The years in the data are not evenly spaced, so it is worth noting that
on the chart.

## Step 2: a first draft

A quick line chart with ggplot2’s default look:

``` r

ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(x = "Year", y = "Percent of staff", color = "Employment type")
```

![A line chart in ggplot2’s default style, with a gray background and
default colors. Five lines show the percent of instructional staff in
each employment type from 1975 to 2023.](figures/worked-draft.png)

A line chart in ggplot2’s default style, with a gray background and
default colors. Five lines show the percent of instructional staff in
each employment type from 1975 to 2023.

It works for exploring, but it doesn’t look like Cornell, and its pink,
green, blue, and purple lines can blur together for some readers.

## Step 3: make it on brand

Add the Cornell palette and theme:

``` r

ggplot(instructional_staff, aes(year, percent, color = faculty_type)) +
  geom_line() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff", color = "Employment type") +
  scale_color_cornell("brand") +
  theme_cornell()
```

![The same line chart in the standard Cornell style, with a white
background, light gray gridlines, a carnelian title, and a palette that
leads with carnelian red.](figures/started-lines-standard.png)

The same line chart in the standard Cornell style, with a white
background, light gray gridlines, a carnelian title, and a palette that
leads with carnelian red.

## Step 4: check how it looks to others

Before sharing, preview the chart without color.
[`preview_cvd()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/preview_cvd.md)
can simulate three kinds of color blindness, and a grayscale view that
shows how it prints in black and white.

``` r

preview_cvd(brand_chart, "gray")
```

![The standard Cornell chart in grayscale. Several of the lines become
similar shades of gray, so the groups are hard to tell
apart.](figures/access-brand-gray.png)

The standard Cornell chart in grayscale. Several of the lines become
similar shades of gray, so the groups are hard to tell apart.

Several lines look alike. A reader can’t tell which line is which, and
there is nothing else to go on. The chart relies on color alone.

## Step 5: switch to the accessible version

Three changes fix it. Switch to the accessible scale and theme, map
`shape` to the same variable so each group also gets its own point
shape, and rewrite the title so it states the finding.

``` r

final <- ggplot(instructional_staff,
                aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(title = "Part-time and non-tenure-track staff grew\nas tenured staff shrank",
       x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type",
       caption = "Percent of instructional staff in each employment type. Years are not evenly spaced.") +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()
```

![The accessible Cornell line chart, titled “Part-time and
non-tenure-track staff grew as tenured staff shrank.” It has larger
text, thicker lines, five high-contrast colors, and a different point
shape for each employment type.](figures/worked-final.png)

The accessible Cornell line chart, titled “Part-time and
non-tenure-track staff grew as tenured staff shrank.” It has larger
text, thicker lines, five high-contrast colors, and a different point
shape for each employment type.

A title that states the finding helps every reader. It tells them what
to look for before they study the lines.

## Step 6: check again

``` r

preview_cvd(final, "gray")
```

![The accessible chart in grayscale. The five lines are different shades
of gray and each has its own point shape, so the groups can still be
told apart.](figures/worked-final-gray.png)

The accessible chart in grayscale. The five lines are different shades
of gray and each has its own point shape, so the groups can still be
told apart.

Some lines are still similar in shade, but the shapes now separate them.
This is what “color is never the only cue” means.

## Step 7: describe it in words

[`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md)
drafts a description from the chart. We add a takeaway built from the
data, so the numbers always match the chart.

``` r

pct_of <- function(type, yr) {
  format(subset(instructional_staff, faculty_type == type & year == yr)$percent,
         nsmall = 1)
}

takeaway <- sprintf(
  "From 1975 to 2023, full-time tenured staff fell from %s to %s percent of instructional staff, while part-time staff rose from %s to %s percent and full-time non-tenure-track staff rose from %s to %s percent.",
  pct_of("Full-Time tenured", 1975), pct_of("Full-Time tenured", 2023),
  pct_of("Part-Time", 1975), pct_of("Part-Time", 2023),
  pct_of("Full-Time non-tenure-track", 1975),
  pct_of("Full-Time non-tenure-track", 2023)
)

# The saved image wraps the title onto two lines. The alt text uses it on one.
alt_plot <- final + labs(
  title = "Part-time and non-tenure-track staff grew as tenured staff shrank"
)

alt <- generate_alt_text(alt_plot,
                         subject = "percent of instructional staff",
                         group_noun = "employment types",
                         takeaway = takeaway)
show(alt)
#> The figure is a line chart titled "Part-time and non-tenure-track staff grew as
#> tenured staff shrank" that displays percent of instructional staff by year,
#> with employment type shown by color and shape, with 115 marks. The x axis shows
#> year (1975 to 2023). The y axis shows percent of instructional staff (6.3 to
#> 41.9). The data cover five employment types (Full-Time tenured, Full-Time
#> tenure-track, Full-Time non-tenure-track, Part-Time, and Graduate Student
#> Employees) at 23 values of year (1975, 1989, 1993, 1995, 1999, 2001, 2003,
#> 2005, 2007, 2009, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020,
#> 2021, 2022, and 2023). Full-Time tenured goes from 29 at year 1975 to 15.3 at
#> year 2023, with a high of 29 at year 1975 and a low of 15.3 at year 2014.
#> Full-Time tenure-track goes from 16.1 at year 1975 to 6.4 at year 2023, with a
#> high of 16.1 at year 1975 and a low of 6.3 at year 2014. Full-Time
#> non-tenure-track goes from 10.3 at year 1975 to 22.8 at year 2023, with a high
#> of 22.8 at year 2023 and a low of 10.3 at year 1975. Part-Time goes from 24 at
#> year 1975 to 34.7 at year 2023, with a high of 41.9 at year 2014 and a low of
#> 24 at year 1975. Graduate Student Employees goes from 20.5 at year 1975 to 20.8
#> at year 2023, with a high of 20.9 at year 2022 and a low of 16.5 at year 1989.
#> All numbers are approximate. From 1975 to 2023, full-time tenured staff fell
#> from 29.0 to 15.3 percent of instructional staff, while part-time staff rose
#> from 24.0 to 34.7 percent and full-time non-tenure-track staff rose from 10.3
#> to 22.8 percent.
```

Read the result before you use it. It gives the chart type and title,
the axes, what each color and shape stands for, the trend and key values
for each group, and the takeaway. If a sentence doesn’t sound right,
edit the text. It is your description.

## Step 8: put it together

Attach the alt text to the chart, and use it where the figure is
created.

``` r

final <- add_alt_text(final, alt)
ggplot2::get_alt_text(final)
```

In a Quarto document, set the figure’s alt text in the chunk header:

``` text
#| fig-alt: !expr alt
```

Here is the whole workflow in one place:

``` r

final <- ggplot(instructional_staff,
                aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(title = "Part-time and non-tenure-track staff grew\nas tenured staff shrank",
       x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type") +
  scale_color_cornell("accessible") +
  theme_cornell_accessible()

preview_cvd(final, "gray")                    # check without color
alt <- generate_alt_text(final, takeaway = "...your main point...")
final <- add_alt_text(final, alt)             # attach the description
```

## Keep going

- Try the same steps in the Shiny app: the Compare tab shows the
  versions side by side with color vision simulation, and the Alt text
  tab writes the description.
- [Accessibility
  choices](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/accessibility-choices.md)
  explains why the accessible palette and theme look the way they do.
- [Writing alt
  text](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/alt-text.md)
  covers what makes a good description and where the generator falls
  short.
