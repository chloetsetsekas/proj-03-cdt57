# Generate alt text for a ggplot

Builds a detailed description of a plot from its data: chart type, axes
and their ranges or categories, what each color, fill, shape, or
linetype represents, and the trend or comparison the data shows. Trends
are computed with simple rules (first versus last value, correlation,
highest and lowest values), so review the text before publishing.
Software cannot know what the data means, so add a `takeaway` that
explains the real-world point.

## Usage

``` r
generate_alt_text(
  plot,
  takeaway = NULL,
  max_values = 12,
  subject = NULL,
  group_noun = NULL
)
```

## Arguments

- plot:

  A ggplot object.

- takeaway:

  Optional sentence appended to the description, e.g.
  `"Highway mileage falls as engine size grows."`

- max_values:

  Plots with at most this many categories or points per group have every
  value listed.

- subject:

  Optional noun phrase for what the y axis measures, e.g.
  `"registered nurses"`. Defaults to the lowercased y axis label.

- group_noun:

  Optional plural noun for the groups, e.g. `"states"`.

## Value

A single character string.

## Details

Only the first non-smooth layer is described, and facets are ignored.
Values are rounded to three significant digits.

The description gives the chart type and title, the axes and their
ranges or categories, what each color, fill, shape, or line type stands
for, the trend or comparison, and key values. Groups with few values
have every value listed. Larger groups get their start, end, high, and
low.

The nouns come from your axis labels, so the text can read as generic.
Use `subject` and `group_noun` to supply better ones, and `takeaway` to
add the point of the chart. Always read the result before you publish
it. See
[`vignette("alt-text")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/alt-text.md)
for guidance on writing good alt text.

## See also

[`add_alt_text()`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/reference/add_alt_text.md)
to attach the text to a plot,
[`vignette("alt-text")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/alt-text.md),
and
[`vignette("worked-example")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/worked-example.md).

## Examples

``` r

library(ggplot2)

# A line chart: the trend and values for each employment type
p <- ggplot(instructional_staff,
            aes(year, percent, color = faculty_type, shape = faculty_type)) +
  geom_line() +
  geom_point() +
  labs(title = "Instructional staff by employment type",
       x = "Year", y = "Percent of staff",
       color = "Employment type", shape = "Employment type")
generate_alt_text(p)
#> [1] "The figure is a line chart titled \"Instructional staff by employment type\" that displays percent of staff by year, with employment type shown by color and shape, with 115 marks. The x axis shows year (1975 to 2023). The y axis shows percent of staff (6.3 to 41.9). The data cover five employment type groups (Full-Time tenured, Full-Time tenure-track, Full-Time non-tenure-track, Part-Time, and Graduate Student Employees) at 23 values of year (1975, 1989, 1993, 1995, 1999, 2001, 2003, 2005, 2007, 2009, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, and 2023). Full-Time tenured goes from 29 at year 1975 to 15.3 at year 2023, with a high of 29 at year 1975 and a low of 15.3 at year 2014. Full-Time tenure-track goes from 16.1 at year 1975 to 6.4 at year 2023, with a high of 16.1 at year 1975 and a low of 6.3 at year 2014. Full-Time non-tenure-track goes from 10.3 at year 1975 to 22.8 at year 2023, with a high of 22.8 at year 2023 and a low of 10.3 at year 1975. Part-Time goes from 24 at year 1975 to 34.7 at year 2023, with a high of 41.9 at year 2014 and a low of 24 at year 1975. Graduate Student Employees goes from 20.5 at year 1975 to 20.8 at year 2023, with a high of 20.9 at year 2022 and a low of 16.5 at year 1989. All numbers are approximate."

# Supply your own wording for the subject and groups, and add a takeaway
generate_alt_text(p, subject = "percent of instructional staff",
                  group_noun = "employment types",
                  takeaway = "Part-time staff grew while tenured staff shrank.")
#> [1] "The figure is a line chart titled \"Instructional staff by employment type\" that displays percent of instructional staff by year, with employment type shown by color and shape, with 115 marks. The x axis shows year (1975 to 2023). The y axis shows percent of instructional staff (6.3 to 41.9). The data cover five employment types (Full-Time tenured, Full-Time tenure-track, Full-Time non-tenure-track, Part-Time, and Graduate Student Employees) at 23 values of year (1975, 1989, 1993, 1995, 1999, 2001, 2003, 2005, 2007, 2009, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, and 2023). Full-Time tenured goes from 29 at year 1975 to 15.3 at year 2023, with a high of 29 at year 1975 and a low of 15.3 at year 2014. Full-Time tenure-track goes from 16.1 at year 1975 to 6.4 at year 2023, with a high of 16.1 at year 1975 and a low of 6.3 at year 2014. Full-Time non-tenure-track goes from 10.3 at year 1975 to 22.8 at year 2023, with a high of 22.8 at year 2023 and a low of 10.3 at year 1975. Part-Time goes from 24 at year 1975 to 34.7 at year 2023, with a high of 41.9 at year 2014 and a low of 24 at year 1975. Graduate Student Employees goes from 20.5 at year 1975 to 20.8 at year 2023, with a high of 20.9 at year 2022 and a low of 16.5 at year 1989. All numbers are approximate. Part-time staff grew while tenured staff shrank."

# A bar chart for a single year
staff_2020 <- subset(instructional_staff, year == 2020)
bars <- ggplot(staff_2020, aes(faculty_type, percent)) +
  geom_col() +
  labs(x = "Employment type", y = "Percent of staff")
generate_alt_text(bars)
#> [1] "The figure is a bar chart that displays percent of staff by employment type, with 5 bars. The x axis shows employment type (categories: Full-Time tenured, Full-Time tenure-track, Full-Time non-tenure-track, Part-Time, Graduate Student Employees). The y axis shows percent of staff (0 to 35). The percent of staff by employment type is Full-Time tenured (16.2), Full-Time tenure-track (6.9), Full-Time non-tenure-track (21.7), Part-Time (35), Graduate Student Employees (20.2). The highest percent of staff is Part-Time (35), and the lowest is Full-Time tenure-track (6.9). All numbers are approximate."
```
