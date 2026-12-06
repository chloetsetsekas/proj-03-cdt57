# Writing alt text

Alt text is a written description of an image. Screen readers read it
aloud, so readers who can’t see a chart can still get what it says.
cornellviz can draft this description from the chart itself, which saves
you the slow part. You add the meaning.

> Unofficial: this package is not affiliated with or endorsed by Cornell
> University.

``` r

library(cornellviz)
library(ggplot2)

# Print long text wrapped, so it is easy to read here.
show <- function(x) writeLines(strwrap(x, width = 80))
```

## Generate a description

Give
[`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md)
a ggplot. It reads the chart’s data and settings and writes a
description.

``` r

p <- ggplot(instructional_staff,
            aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type")

show(generate_alt_text(p))
#> The figure is a line chart titled "Instructional staff by employment type" that
#> displays percent of staff by year, with employment type shown by color and
#> shape, with 115 marks. The x axis shows year (1975 to 2023). The y axis shows
#> percent of staff (6.3 to 41.9). The data cover five employment type groups
#> (Full-Time tenured, Full-Time tenure-track, Full-Time non-tenure-track,
#> Part-Time, and Graduate Student Employees) at 23 values of year (1975, 1989,
#> 1993, 1995, 1999, 2001, 2003, 2005, 2007, 2009, 2011, 2012, 2013, 2014, 2015,
#> 2016, 2017, 2018, 2019, 2020, 2021, 2022, and 2023). Full-Time tenured goes
#> from 29 at year 1975 to 15.3 at year 2023, with a high of 29 at year 1975 and a
#> low of 15.3 at year 2014. Full-Time tenure-track goes from 16.1 at year 1975 to
#> 6.4 at year 2023, with a high of 16.1 at year 1975 and a low of 6.3 at year
#> 2014. Full-Time non-tenure-track goes from 10.3 at year 1975 to 22.8 at year
#> 2023, with a high of 22.8 at year 2023 and a low of 10.3 at year 1975.
#> Part-Time goes from 24 at year 1975 to 34.7 at year 2023, with a high of 41.9
#> at year 2014 and a low of 24 at year 1975. Graduate Student Employees goes from
#> 20.5 at year 1975 to 20.8 at year 2023, with a high of 20.9 at year 2022 and a
#> low of 16.5 at year 1989. All numbers are approximate.
```

The description covers:

- **The chart type and title.**
- **The axes and their ranges**, or the categories on a discrete axis.
- **What each color, fill, shape, or line type stands for.**
- **The trend.** For lines and bars over time, whether each group rises,
  falls, or stays flat. For scatter plots, the overall relationship and
  the correlation. For bars, which category is highest and which is
  lowest.
- **Key values.** Every value when a group has few of them, and
  otherwise the start, end, high, and low.

## Add what the data means

Software can read the numbers, but only you know what they mean. Two
options let you supply that:

- `subject` and `group_noun` change the nouns the description uses, so
  it reads like a person wrote it.
- `takeaway` adds a sentence at the end with your main point.

``` r

show(generate_alt_text(
  p,
  subject = "percent of instructional staff",
  group_noun = "employment types",
  takeaway = "Part-time staff grew to about 42 percent by 2014, while the share of full-time tenured staff fell by nearly half."
))
#> The figure is a line chart titled "Instructional staff by employment type" that
#> displays percent of instructional staff by year, with employment type shown by
#> color and shape, with 115 marks. The x axis shows year (1975 to 2023). The y
#> axis shows percent of instructional staff (6.3 to 41.9). The data cover five
#> employment types (Full-Time tenured, Full-Time tenure-track, Full-Time
#> non-tenure-track, Part-Time, and Graduate Student Employees) at 23 values of
#> year (1975, 1989, 1993, 1995, 1999, 2001, 2003, 2005, 2007, 2009, 2011, 2012,
#> 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, and 2023).
#> Full-Time tenured goes from 29 at year 1975 to 15.3 at year 2023, with a high
#> of 29 at year 1975 and a low of 15.3 at year 2014. Full-Time tenure-track goes
#> from 16.1 at year 1975 to 6.4 at year 2023, with a high of 16.1 at year 1975
#> and a low of 6.3 at year 2014. Full-Time non-tenure-track goes from 10.3 at
#> year 1975 to 22.8 at year 2023, with a high of 22.8 at year 2023 and a low of
#> 10.3 at year 1975. Part-Time goes from 24 at year 1975 to 34.7 at year 2023,
#> with a high of 41.9 at year 2014 and a low of 24 at year 1975. Graduate Student
#> Employees goes from 20.5 at year 1975 to 20.8 at year 2023, with a high of 20.9
#> at year 2022 and a low of 16.5 at year 1989. All numbers are approximate.
#> Part-time staff grew to about 42 percent by 2014, while the share of full-time
#> tenured staff fell by nearly half.
```

## Bar charts and other chart types

For a bar chart, the description lists every bar and says which is
highest and lowest.

``` r

staff_2020 <- subset(instructional_staff, year == 2020)

bars <- ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  labs(title = "Instructional staff in 2020",
       x = "Employment type", y = "Percent of staff")

show(generate_alt_text(bars))
#> The figure is a bar chart titled "Instructional staff in 2020" that displays
#> percent of staff by employment type, with 5 bars. The x axis shows employment
#> type (categories: Full-Time tenured, Full-Time tenure-track, Full-Time
#> non-tenure-track, Part-Time, Graduate Student Employees). The y axis shows
#> percent of staff (0 to 35). The percent of staff by employment type is
#> Full-Time tenured (16.2), Full-Time tenure-track (6.9), Full-Time
#> non-tenure-track (21.7), Part-Time (35), Graduate Student Employees (20.2). The
#> highest percent of staff is Part-Time (35), and the lowest is Full-Time
#> tenure-track (6.9). All numbers are approximate.
```

The function also handles histograms, box plots, and charts with a trend
line. Plots with many points or categories get a shorter summary. To
make a description shorter, lower `max_values`. It sets how many values
a group can have before the text switches to a summary.

## Attach it to the chart

[`add_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/add_alt_text.md)
stores the description inside the plot object. By default it uses
[`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md),
or you can pass your own text.

``` r

p_alt <- add_alt_text(bars)
show(ggplot2::get_alt_text(p_alt))
#> The figure is a bar chart titled "Instructional staff in 2020" that displays
#> percent of staff by employment type, with 5 bars. The x axis shows employment
#> type (categories: Full-Time tenured, Full-Time tenure-track, Full-Time
#> non-tenure-track, Part-Time, Graduate Student Employees). The y axis shows
#> percent of staff (0 to 35). The percent of staff by employment type is
#> Full-Time tenured (16.2), Full-Time tenure-track (6.9), Full-Time
#> non-tenure-track (21.7), Part-Time (35), Graduate Student Employees (20.2). The
#> highest percent of staff is Part-Time (35), and the lowest is Full-Time
#> tenure-track (6.9). All numbers are approximate.
```

``` r

p_own <- add_alt_text(bars, "Bar chart of the percent of instructional staff in each of five employment types in 2020.")
show(ggplot2::get_alt_text(p_own))
#> Bar chart of the percent of instructional staff in each of five employment
#> types in 2020.
```

## Using alt text in a report

How the text reaches a reader depends on where the chart ends up. Some
tools pick up the alt text stored in the plot, but the most dependable
way is to set it where the figure is created.

In **R Markdown**, put the text in the chunk header, as in
`{r, fig.alt = "Your description"}`. In **Quarto**, add a chunk option
line at the top of the chunk. Either of these works:

``` text
#| fig-alt: "Bar chart of the percent of instructional staff in each employment type in 2020."
#| fig-alt: !expr generate_alt_text(bars)
```

The second line writes the description for you when the document is
rendered. Make sure the plot, here `bars`, has been created in an
earlier chunk. Check the rendered page to confirm the alt text came
through.

## Write good alt text

A generated description is a draft. Before you publish it:

1.  **Lead with the chart type and what it shows.** “Line chart of the
    share of staff in each employment type” tells a reader what to
    expect.
2.  **State the main point.** Use `takeaway` for it. A reader who only
    hears the description should still learn what you wanted them to
    learn.
3.  **Include the numbers that matter.** A few key values are better
    than all of them.
4.  **Keep it short enough to listen to.** If the chart has many values,
    give the pattern in the alt text and put the full data in a table
    next to the chart.
5.  **Read it aloud.** If it sounds awkward or confusing, rewrite it.
6.  **Leave out phrases like “image of” or “chart showing”.** Screen
    readers already say it is an image.

## What the generator can’t do

- **It doesn’t know what the data means.** It only has your axis labels
  and variable names. That is why `subject`, `group_noun`, and
  `takeaway` exist.
- **It uses simple rules.** Trends compare the first and last values,
  and scatter plots use a straight-line correlation. A line that rises,
  then falls, is described by its start, end, high, and low points, and
  it may miss a pattern you consider important.
- **It describes the first layer only.** If a chart has several layers,
  the first one that is not a smoothed trend line is described. Facets
  are not described separately.
- **Numbers are rounded** to a few digits, and the text says so.

So treat the output as a starting point, and check it against your chart
before you publish.

## Try it in the app

The Alt text tab in the Shiny app shows the description for any chart
you set up on the Compare tab. You can type your own subject and
takeaway and see how the wording changes.

See also [Accessibility
choices](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/accessibility-choices.md)
for why the accessible theme looks the way it does, and the reference
pages for
[`generate_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/generate_alt_text.md)
and
[`add_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/add_alt_text.md).
