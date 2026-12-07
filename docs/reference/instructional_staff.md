# Instructional staff by employment type

Percent of instructional staff in each employment type, by year. Each
year's percentages add up to 100. Years are not evenly spaced.

## Usage

``` r
instructional_staff
```

## Format

A data frame with one row per employment type and year:

- faculty_type:

  Employment type, a factor with five levels.

- year:

  Year.

- percent:

  Percent of instructional staff.

## Source

Course dataset for Cornell INFO 3312 (HW6), provided by the instructor.
It is based on the American Association of University Professors (2013)
report Trends in Instructional Staff Employment Status, 1975-2011 (AAUP
Research Office; underlying data from the US Department of Education
IPEDS Fall Staff Survey). Values after 2011 are an extension supplied
for the course and are not official AAUP figures.

## Details

The percentages in each year add up to 100, apart from rounding. Years
are not evenly spaced: the early years are far apart (1975, 1989, 1993,
1995, and so on), and the data are yearly from 2011.

## See also

[`vignette("worked-example")`](https://pages.github.coecis.cornell.edu/info3312-fa26/proj-03-cdt57/articles/worked-example.md)
for an example that uses this data.

## Examples

``` r
head(instructional_staff)
#>                 faculty_type year percent
#> 1          Full-Time tenured 1975    29.0
#> 2     Full-Time tenure-track 1975    16.1
#> 3 Full-Time non-tenure-track 1975    10.3
#> 4                  Part-Time 1975    24.0
#> 5 Graduate Student Employees 1975    20.5
#> 6          Full-Time tenured 1989    27.6
```
