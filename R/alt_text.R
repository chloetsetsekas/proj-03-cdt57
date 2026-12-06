#' Generate alt text for a ggplot
#'
#' Builds a detailed description of a plot from its data: chart type, axes
#' and their ranges or categories, what each color, fill, shape, or linetype
#' represents, and the trend or comparison the data shows. Trends are
#' computed with simple rules (first versus last value, correlation,
#' highest and lowest values), so review the text before publishing.
#' Software cannot know what the data means, so add a `takeaway` that
#' explains the real-world point.
#'
#' Only the first non-smooth layer is described, and facets are ignored.
#' Values are rounded to three significant digits.
#'
#' @param plot A ggplot object.
#' @param takeaway Optional sentence appended to the description, e.g.
#'   `"Highway mileage falls as engine size grows."`
#' @param max_values Plots with at most this many categories or points per
#'   group have every value listed.
#' @param subject Optional noun phrase for what the y axis measures, e.g.
#'   `"registered nurses"`. Defaults to the lowercased y axis label.
#' @param group_noun Optional plural noun for the groups, e.g. `"states"`.
#' @return A single character string.
#' @details
#' The description gives the chart type and title, the axes and their ranges or categories, what each color, fill, shape, or line type stands for, the trend or comparison, and key values. Groups with few values have every value listed. Larger groups get their start, end, high, and low.
#'
#' The nouns come from your axis labels, so the text can read as generic. Use `subject` and `group_noun` to supply better ones, and `takeaway` to add the point of the chart. Always read the result before you publish it. See `vignette("alt-text")` for guidance on writing good alt text.
#'
#' @seealso
#' [add_alt_text()] to attach the text to a plot, `vignette("alt-text")`, and `vignette("worked-example")`.
#' @export
#' @examples
#'
#' library(ggplot2)
#'
#' # A line chart: the trend and values for each employment type
#' p <- ggplot(instructional_staff,
#'             aes(year, percent, color = faculty_type, shape = faculty_type)) +
#'   geom_line() +
#'   geom_point() +
#'   labs(title = "Instructional staff by employment type",
#'        x = "Year", y = "Percent of staff",
#'        color = "Employment type", shape = "Employment type")
#' generate_alt_text(p)
#'
#' # Supply your own wording for the subject and groups, and add a takeaway
#' generate_alt_text(p, subject = "percent of instructional staff",
#'                   group_noun = "employment types",
#'                   takeaway = "Part-time staff grew while tenured staff shrank.")
#'
#' # A bar chart for a single year
#' staff_2020 <- subset(instructional_staff, year == 2020)
#' bars <- ggplot(staff_2020, aes(faculty_type, percent)) +
#'   geom_col() +
#'   labs(x = "Employment type", y = "Percent of staff")
#' generate_alt_text(bars)
generate_alt_text <- function(
  plot,
  takeaway = NULL,
  max_values = 12,
  subject = NULL,
  group_noun = NULL
) {
  stopifnot(inherits(plot, "ggplot"))
  b <- ggplot2::ggplot_build(plot)
  labs <- ggplot2::get_labs(plot)
  kind <- alt_chart_kind(plot$layers)
  d <- alt_extract(plot, b, labs)

  d$x_lab <- alt_lower(d$x_lab)
  d$y_lab <- if (is.null(subject)) alt_lower(d$y_lab) else subject
  if (!is.null(d$grp)) {
    d$grp_lab <- alt_lower(d$grp_lab)
    d$grp_noun <- group_noun
  }

  title <- if (!is.null(labs$title)) {
    paste0(' titled "', labs$title, '"')
  } else {
    ""
  }

  if (grepl("scatter", kind)) {
    unit <- "points"
  } else if (grepl("bar", kind)) {
    unit <- "bars"
  } else if (kind == "histogram") {
    unit <- "bins"
  } else {
    unit <- "marks"
  }

  grouping <- ""
  if (!is.null(d$grp)) {
    grouping <- paste0(
      ", with ",
      d$grp_lab,
      " shown by ",
      paste(sub("colour", "color", d$grp_aes), collapse = " and ")
    )
  }

  intro <- paste0(
    "The figure is a ",
    kind,
    title,
    " that displays ",
    d$y_lab,
    " by ",
    d$x_lab,
    grouping,
    ", with ",
    length(d$y),
    " ",
    unit,
    ". "
  )

  axes <- paste0(
    "The x axis shows ",
    alt_describe_axis(b$layout$panel_scales_x[[1]], d$x_lab, max_values),
    ". The y axis shows ",
    alt_describe_axis(b$layout$panel_scales_y[[1]], d$y_lab, max_values),
    "."
  )

  trend <- alt_trend(kind, d, max_values)
  rounded <- if (grepl("scatter|histogram", kind)) {
    ""
  } else {
    " All numbers are approximate."
  }
  extra <- if (!is.null(takeaway)) paste0(" ", takeaway) else ""

  trimws(paste0(intro, axes, " ", trend, rounded, extra))
}

#' Attach alt text to a ggplot
#'
#' Stores alt text in the plot with `labs(alt = )`. Recent versions of knitr
#' and Quarto can use it as the figure's alt text; you can also read it back
#' with [ggplot2::get_alt_text()].
#'
#' @param plot A ggplot object.
#' @param text Alt text. Defaults to `generate_alt_text(plot)`.
#' @return The plot, with alt text attached.
#' @details
#' The text is stored in the plot, so it travels with the object, and the plot draws the same as before. Read it back with `ggplot2::get_alt_text()`.
#'
#' Whether the text reaches a reader depends on the tool that makes the final document. The most dependable way is to also set the figure's alt text where the figure is created, with `fig.alt` in R Markdown or `fig-alt` in Quarto. See `vignette("alt-text")`.
#'
#' @seealso
#' [generate_alt_text()] to draft the description.
#' @export
#' @examples
#'
#' library(ggplot2)
#' staff_2020 <- subset(instructional_staff, year == 2020)
#' p <- ggplot(staff_2020, aes(faculty_type, percent)) +
#'   geom_col() +
#'   labs(x = "Employment type", y = "Percent of staff")
#'
#' # Attach generated alt text
#' p1 <- add_alt_text(p)
#' ggplot2::get_alt_text(p1)
#'
#' # Or write your own
#' alt <- "Bar chart of the percent of instructional staff in each employment type in 2020."
#' p2 <- add_alt_text(p, alt)
#' ggplot2::get_alt_text(p2)
add_alt_text <- function(plot, text = generate_alt_text(plot)) {
  stopifnot(inherits(plot, "ggplot"), is.character(text), length(text) == 1)
  plot + ggplot2::labs(alt = text)
}

# ---- internal helpers ------------------------------------------------------

alt_chart_kind <- function(layers) {
  kinds <- vapply(
    layers,
    function(l) {
      geom <- class(l$geom)[1]
      if (geom == "GeomBar" && inherits(l$stat, "StatBin")) {
        return("histogram")
      }
      switch(
        geom,
        GeomPoint = "scatter plot",
        GeomJitter = "scatter plot",
        GeomBar = "bar chart",
        GeomCol = "bar chart",
        GeomLine = "line chart",
        GeomPath = "line chart",
        GeomBoxplot = "box plot",
        GeomViolin = "violin plot",
        GeomTile = "heat map",
        GeomArea = "area chart",
        GeomSmooth = "trend line",
        "chart"
      )
    },
    character(1)
  )
  main <- kinds[kinds != "trend line"]
  main <- if (length(main)) main[1] else kinds[1]
  if ("trend line" %in% kinds && main != "trend line") {
    paste(main, "with a trend line")
  } else {
    main
  }
}

# Pull the plotted values out of the built plot as plain vectors.
alt_extract <- function(plot, b, labs) {
  is_smooth <- vapply(
    plot$layers,
    function(l) inherits(l$geom, "GeomSmooth"),
    logical(1)
  )
  idx <- if (all(is_smooth)) 1 else which(!is_smooth)[1]
  ld <- b$data[[idx]]
  geom <- class(plot$layers[[idx]]$geom)[1]

  xs <- b$layout$panel_scales_x[[1]]
  x_discrete <- xs$is_discrete()
  if (x_discrete) {
    lv <- xs$get_limits()
    x_chr <- lv[round(as.numeric(ld$x))]
    numeric_levels <- !anyNA(suppressWarnings(as.numeric(lv)))
    x <- if (numeric_levels) {
      suppressWarnings(as.numeric(x_chr))
    } else {
      rep(NA_real_, length(x_chr))
    }
  } else {
    numeric_levels <- FALSE
    x <- as.numeric(ld$x)
    x_chr <- alt_num(x, 6, FALSE)
  }

  y <- if (geom == "GeomBoxplot") {
    ld$middle
  } else if (
    geom %in%
      c("GeomBar", "GeomCol", "GeomArea") &&
      all(c("ymin", "ymax") %in% names(ld))
  ) {
    ld$ymax - ld$ymin
  } else {
    ld$y
  }

  grp <- NULL
  grp_lab <- NULL
  grp_aes <- character(0)
  for (aes in c("colour", "fill", "shape", "linetype")) {
    sc <- tryCatch(b$plot$scales$get_scales(aes), error = function(e) NULL)
    if (
      is.null(sc) ||
        !sc$is_discrete() ||
        is.null(labs[[aes]]) ||
        !(aes %in% names(ld))
    ) {
      next
    }
    if (is.null(grp)) {
      lv <- sc$get_limits()
      mapped <- toupper(as.character(sc$map(lv)))
      g <- lv[match(toupper(as.character(ld[[aes]])), mapped)]
      if (all(is.na(g))) {
        next
      }
      grp <- g
      grp_lab <- labs[[aes]]
      grp_aes <- aes
    } else if (identical(labs[[aes]], grp_lab)) {
      grp_aes <- c(grp_aes, aes)
    }
  }

  list(
    x = x,
    x_chr = x_chr,
    x_discrete = x_discrete,
    x_ordered = !x_discrete || numeric_levels,
    y = y,
    grp = grp,
    grp_lab = grp_lab,
    grp_aes = grp_aes,
    x_lab = if (is.null(labs$x)) "the horizontal variable" else labs$x,
    y_lab = if (is.null(labs$y)) "the vertical variable" else labs$y
  )
}

alt_num <- function(v, digits = 3, big = TRUE) {
  vapply(
    v,
    function(z) {
      if (is.na(z)) {
        return("NA")
      }
      format(
        signif(z, digits),
        big.mark = if (big) "," else "",
        scientific = FALSE,
        trim = TRUE
      )
    },
    character(1),
    USE.NAMES = FALSE
  )
}

alt_cap <- function(s) paste0(toupper(substring(s, 1, 1)), substring(s, 2))

alt_describe_axis <- function(scale, label, max_levels = 12) {
  if (is.null(scale)) {
    return(label)
  }
  if (scale$is_discrete()) {
    lv <- scale$get_limits()
    shown <- utils::head(lv, max_levels)
    extra <- if (length(lv) > max_levels) {
      paste0(", and ", length(lv) - max_levels, " more")
    } else {
      ""
    }
    paste0(label, " (categories: ", paste(shown, collapse = ", "), extra, ")")
  } else {
    r <- alt_num(scale$range$range, 4, FALSE)
    paste0(label, " (", r[1], " to ", r[2], ")")
  }
}

alt_direction <- function(ys) {
  ch <- ys[length(ys)] - ys[1]
  sc <- max(abs(ys), na.rm = TRUE)
  if (!is.finite(sc) || sc == 0 || abs(ch) <= 0.05 * sc) {
    "stays roughly flat"
  } else if (ch > 0) {
    "increases"
  } else {
    "decreases"
  }
}

alt_trend <- function(kind, d, max_values) {
  if (grepl("box plot", kind)) {
    return(alt_categories(d, max_values, TRUE))
  }
  if (kind == "histogram") {
    return(alt_histogram(d))
  }
  if (grepl("scatter", kind) && !d$x_discrete) {
    return(alt_scatter(d))
  }
  if (d$x_ordered && grepl("line|area|bar", kind)) {
    return(alt_series(d, max_values))
  }
  alt_categories(d, max_values)
}

# Ordered x (a line, or bars over years): describe each group's trajectory.
alt_series <- function(d, max_values) {
  gl <- if (is.null(d$grp)) NA_character_ else unique(d$grp)
  dirs <- character(0)
  parts <- character(0)
  for (gv in gl) {
    idx <- if (is.na(gv)) seq_along(d$y) else which(d$grp == gv)
    o <- idx[order(d$x[idx])]
    xs <- d$x[o]
    ys <- d$y[o]
    n <- length(ys)
    pts <- paste0(alt_num(ys), " at ", d$x_lab, " ", alt_num(xs, 6, FALSE))
    if (n >= 2) {
      dirs <- c(dirs, alt_direction(ys))
    }
    small <- n <= max_values
    if (small) {
      body <- paste0(alt_and(pts), ".")
    } else {
      body <- paste0(
        "goes from ",
        pts[1],
        " to ",
        pts[n],
        ", with a high of ",
        pts[which.max(ys)],
        " and a low of ",
        pts[which.min(ys)],
        "."
      )
    }
    if (is.na(gv)) {
      s <- if (small) {
        paste0("The values for ", d$y_lab, " are ", body)
      } else {
        paste0("The value for ", d$y_lab, " ", body)
      }
    } else {
      s <- if (small) paste0(gv, ": ", body) else paste0(gv, " ", body)
    }
    parts <- c(parts, s)
  }

  lead <- ""
  if (!is.null(d$grp) && length(gl) > 1) {
    xl <- sort(unique(d$x[!is.na(d$x)]))
    noun <- if (is.null(d$grp_noun)) paste(d$grp_lab, "groups") else d$grp_noun
    lead <- paste0(
      "The data cover ",
      alt_n(length(gl)),
      " ",
      noun,
      " (",
      alt_and(gl),
      ") at ",
      alt_n(length(xl)),
      " values of ",
      d$x_lab,
      " (",
      alt_and(alt_num(xl, 6, FALSE)),
      "). "
    )
  }
  trend <- ""
  if (
    length(dirs) > 1 &&
      length(unique(dirs)) == 1 &&
      dirs[1] != "stays roughly flat"
  ) {
    trend <- paste0(
      "In each ",
      d$grp_lab,
      ", the value for ",
      d$y_lab,
      " ",
      dirs[1],
      " as ",
      d$x_lab,
      " increases. "
    )
  }
  paste0(lead, trend, paste(parts, collapse = " "))
}

# Continuous x and y: overall relationship, then each group.
alt_scatter <- function(d) {
  ok <- stats::complete.cases(d$x, d$y)
  x <- d$x[ok]
  y <- d$y[ok]
  if (length(x) < 3 || stats::sd(x) == 0 || stats::sd(y) == 0) {
    return("")
  }
  r <- stats::cor(x, y)
  slope <- unname(stats::coef(stats::lm(y ~ x))[2])
  strength <- as.character(cut(
    abs(r),
    c(0, 0.2, 0.4, 0.7, 1),
    c("no clear", "a weak", "a moderate", "a strong"),
    include.lowest = TRUE
  ))
  if (strength == "no clear") {
    out <- paste0(
      "There is no clear linear relationship between ",
      d$x_lab,
      " and ",
      d$y_lab,
      " (correlation r = ",
      round(r, 2),
      ")."
    )
  } else {
    out <- paste0(
      "Overall, ",
      d$y_lab,
      " tends to ",
      if (r > 0) "increase" else "decrease",
      " as ",
      d$x_lab,
      " increases, ",
      strength,
      " ",
      if (r > 0) "positive" else "negative",
      " relationship (correlation r = ",
      round(r, 2),
      "). ",
      "For each 1-unit increase in ",
      d$x_lab,
      ", ",
      d$y_lab,
      if (slope > 0) " increases" else " decreases",
      " by about ",
      alt_num(abs(slope)),
      " on average."
    )
  }
  if (!is.null(d$grp)) {
    gp <- vapply(
      unique(d$grp),
      function(gv) {
        i <- which(d$grp == gv & ok)
        if (length(i) < 3 || stats::sd(d$x[i]) == 0 || stats::sd(d$y[i]) == 0) {
          return(paste0(gv, " (", length(i), " points)"))
        }
        paste0(
          gv,
          " (",
          length(i),
          " points, r = ",
          round(stats::cor(d$x[i], d$y[i]), 2),
          ", mean ",
          d$y_lab,
          " ",
          alt_num(mean(d$y[i])),
          ")"
        )
      },
      character(1)
    )
    out <- paste0(out, " By ", d$grp_lab, ": ", paste(gp, collapse = "; "), ".")
  }
  out
}

# Unordered categories: list values, then highest and lowest.
alt_categories <- function(d, max_values, median = FALSE) {
  df <- data.frame(
    x = d$x_chr,
    y = d$y,
    g = if (is.null(d$grp)) "" else d$grp,
    stringsAsFactors = FALSE
  )
  df <- df[stats::complete.cases(df), , drop = FALSE]
  if (!nrow(df)) {
    return("")
  }
  lv <- unique(df$x)
  avg <- anyDuplicated(df[c("x", "g")]) > 0
  if (avg) {
    df <- stats::aggregate(y ~ x + g, df, mean)
  }
  what <- paste0(
    if (median) {
      "median "
    } else if (avg) {
      "average "
    } else {
      ""
    },
    d$y_lab
  )

  parts <- character(0)
  for (gv in unique(df$g)) {
    s <- df[df$g == gv, , drop = FALSE]
    s <- s[order(match(s$x, lv)), , drop = FALSE]
    if (nrow(s) > max_values) {
      next
    }
    prefix <- if (nzchar(gv)) {
      paste0("For ", d$grp_lab, " ", gv, ", the ")
    } else {
      "The "
    }
    parts <- c(
      parts,
      paste0(
        prefix,
        what,
        " by ",
        d$x_lab,
        " is ",
        paste0(s$x, " (", alt_num(s$y), ")", collapse = ", "),
        "."
      )
    )
  }
  i <- which.max(df$y)
  j <- which.min(df$y)
  note <- function(k) {
    if (nzchar(df$g[k])) paste0(" for ", d$grp_lab, " ", df$g[k]) else ""
  }
  parts <- c(
    parts,
    paste0(
      "The highest ",
      what,
      " is ",
      df$x[i],
      note(i),
      " (",
      alt_num(df$y[i]),
      "), and the lowest is ",
      df$x[j],
      note(j),
      " (",
      alt_num(df$y[j]),
      ")."
    )
  )
  paste(parts, collapse = " ")
}

alt_histogram <- function(d) {
  ok <- stats::complete.cases(d$x, d$y)
  x <- d$x[ok]
  y <- d$y[ok]
  if (!length(x) || sum(y) == 0) {
    return("")
  }
  i <- which.max(y)
  mean_x <- sum(x * y) / sum(y)
  med_x <- x[which(cumsum(y) >= sum(y) / 2)[1]]
  span <- diff(range(x))
  tail <- if (span > 0 && mean_x > med_x + 0.1 * span) {
    " The distribution has a longer tail toward higher values."
  } else if (span > 0 && mean_x < med_x - 0.1 * span) {
    " The distribution has a longer tail toward lower values."
  } else {
    ""
  }
  paste0(
    "Values are most common near ",
    d$x_lab,
    " ",
    alt_num(x[i], 4, FALSE),
    " (",
    alt_num(y[i], 4),
    " observations in that bin). The bins span ",
    alt_num(min(x), 4, FALSE),
    " to ",
    alt_num(max(x), 4, FALSE),
    ".",
    tail
  )
}

alt_and <- function(v) {
  n <- length(v)
  if (n <= 1) {
    return(v)
  }
  if (n == 2) {
    return(paste(v, collapse = " and "))
  }
  paste0(paste(v[-n], collapse = ", "), ", and ", v[n])
}

alt_n <- function(n) {
  w <- c(
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten"
  )
  if (n >= 1 && n <= 10) w[n] else as.character(n)
}

# Lowercase a label like "Registered nurses", but leave "GDP" alone.
alt_lower <- function(s) {
  if (grepl("^[A-Z][^A-Z]*$", s)) {
    paste0(tolower(substring(s, 1, 1)), substring(s, 2))
  } else {
    s
  }
}
