raw <- read.csv(
  "data-raw/instructional-staff-extended.csv",
  check.names = FALSE,
  stringsAsFactors = FALSE
)
years <- setdiff(names(raw), "faculty_type")

short <- c(
  "Full-Time Tenured Faculty" = "Full-Time tenured",
  "Full-Time Tenure-Track Faculty" = "Full-Time tenure-track",
  "Full-Time Non-Tenure-Track Faculty" = "Full-Time non-tenure-track",
  "Part-Time Faculty" = "Part-Time",
  "Graduate Student Employees" = "Graduate Student Employees"
)
labels <- unname(short[raw$faculty_type])

instructional_staff <- data.frame(
  faculty_type = factor(rep(labels, times = length(years)), levels = labels),
  year = rep(as.numeric(years), each = nrow(raw)),
  percent = unlist(raw[years], use.names = FALSE)
)

usethis::use_data(instructional_staff, overwrite = TRUE)
