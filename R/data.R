#' Instructional staff by employment type
#'
#' Percent of instructional staff in each employment type, by year. Each
#' year's percentages add up to 100. Years are not evenly spaced.
#'
#' @format A data frame with one row per employment type and year:
#' \describe{
#'   \item{faculty_type}{Employment type, a factor with five levels.}
#'   \item{year}{Year.}
#'   \item{percent}{Percent of instructional staff.}
#' }
#' @details
#' The percentages in each year add up to 100, apart from rounding. Years are not evenly spaced: the early years are far apart (1975, 1989, 1993, 1995, and so on), and the data are yearly from 2011.
#'
#' @seealso `vignette("worked-example")` for an example that uses this data.
#' @source American Association of University Professors (2013). Trends in Instructional Staff Employment Status, 1975-2011. AAUP Research Office, Washington, DC. Underlying data: US Department of Education, NCES, IPEDS Fall Staff Survey. Years after 2011 are from the extended HW6 dataset (INFO 3312).
#' @examples
#' head(instructional_staff)
"instructional_staff"
