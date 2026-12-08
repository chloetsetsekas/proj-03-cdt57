library(shiny)
library(bslib)
options(bslib.color_contrast_warnings = FALSE)
library(ggplot2)
library(cornellviz)

# ---- Data -------------------------------------------------------------------
# Wide file: one row per faculty type, one column per year (percent of staff).
raw <- read.csv(
  "instructional-staff-extended.csv",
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
type_labels <- unname(short[raw$faculty_type])

dat <- data.frame(
  faculty_type = factor(
    rep(type_labels, times = length(years)),
    levels = type_labels
  ),
  year = rep(as.numeric(years), each = nrow(raw)),
  percent = unlist(raw[years], use.names = FALSE)
)

modes <- c(
  default = "Default ggplot2",
  standard = "Standard Cornell",
  accessible = "Accessible Cornell"
)

pct <- function(v) paste0(v, "%")

# One point shape per employment type (accessible version).
shapes <- c(16, 17, 15, 18, 3)

# ---- Plot builder -----------------------------------------------------------
build_plot <- function(type, groups, year, mode) {
  d <- dat[dat$faculty_type %in% groups, , drop = FALSE]

  brk <- intersect(type_labels, groups)

  if (type == "Line") {
    m <- aes(year, percent, color = faculty_type)
    p <- ggplot(d, m) +
      geom_line() +
      geom_point() +
      scale_y_continuous(labels = pct, limits = c(0, NA)) +
      labs(
        title = "Instructional Staff by Employment Type",
        x = "Year",
        y = "Percent of Instructional Staff",
        color = "Employment type"
      )
  } else {
    d <- d[d$year == as.numeric(year), , drop = FALSE]
    p <- ggplot(d, aes(faculty_type, percent)) +
      geom_col() +
      scale_x_discrete(labels = scales::label_wrap(10)) +
      scale_y_continuous(labels = pct) +
      labs(
        title = paste("Instructional Staff by Employment Type,", year),
        x = "Employment Type",
        y = "Percent of Instructional Staff"
      )
  }

  switch(
    mode,
    default = p,
    standard = p +
      scale_color_cornell("brand", limits = type_labels, breaks = brk) +
      scale_fill_cornell("brand") +
      theme_cornell(),
    accessible = {
      if (type == "Line") {
        p <- p + aes(shape = faculty_type) + labs(shape = "Employment type")
      }
      p +
        scale_color_cornell("accessible", limits = type_labels, breaks = brk) +
        scale_fill_cornell("accessible") +
        theme_cornell_accessible()
    }
  )
}

app_theme <- bs_theme(
  version = 5,
  bg = "#FFFFFF",
  fg = "#222222",
  primary = "#B31B1B",
  secondary = "#6E6E6E",
  base_font = c("Helvetica Neue", "Helvetica", "Arial", "sans-serif"),
  heading_font = c(
    "Palatino Linotype",
    "Palatino",
    "Book Antiqua",
    "Georgia",
    "serif"
  )
)

app_css <- "
body { background: #F7F7F7; }
.app-banner { background: #B31B1B; color: #FFFFFF; border-radius: .6rem;
              padding: 1.1rem 1.5rem; margin: 1rem 0 1.25rem 0; }
.app-banner h1 { margin: 0 0 .25rem 0; font-size: 1.9rem; font-weight: 700; }
.app-banner p { margin: 0; font-size: 1rem; }
.well { background: #FFFFFF; border: 1px solid #E3E3E3; border-radius: .6rem;
        box-shadow: 0 1px 3px rgba(0,0,0,.06); }
.well .control-label { font-weight: 600; }
.nav-tabs .nav-link.active { font-weight: 600; border-top: 3px solid #B31B1B; }
.card { border: 1px solid #E3E3E3; border-radius: .6rem;
        box-shadow: 0 1px 3px rgba(0,0,0,.06); }
.card-header { background: #FFFFFF; border-bottom: 3px solid #B31B1B;
               font-family: 'Palatino Linotype', Palatino, Georgia, serif;
               font-weight: 700; font-size: 1.05rem; }
.site-note { font-size: .85rem; color: #444444; padding: 1rem 0; }
.about p, .about li { font-size: 1.02rem; line-height: 1.6; }
.about pre { background: #F7F7F7; border: 1px solid #E3E3E3;
             border-radius: .4rem; padding: .75rem; }
.swatch-row { display: flex; flex-wrap: wrap; gap: .9rem; margin-bottom: .5rem; }
.swatch { width: 120px; }
.chip { height: 44px; border-radius: .4rem; border: 1px solid #D0D0D0; }
.cap { font-weight: 600; font-size: .9rem; margin-top: .25rem; }
.cap-sub { font-size: .8rem; color: #444444; }
"

swatches <- function(name) {
  pal <- cornell_palettes(name)
  r <- contrast_ratio(unname(pal))
  div(
    class = "swatch-row",
    lapply(seq_along(pal), function(i) {
      div(
        class = "swatch",
        div(
          class = "chip",
          role = "img",
          `aria-label` = paste(names(pal)[i], pal[[i]]),
          style = paste0("background:", pal[[i]], ";")
        ),
        div(class = "cap", names(pal)[i]),
        div(
          class = "cap-sub",
          paste0(pal[[i]], " \u00b7 ", sprintf("%.1f", r[i]), ":1")
        )
      )
    })
  )
}

# ---- UI ---------------------------------------------------------------------
ui <- fluidPage(
  theme = app_theme,
  title = "cornellviz",
  tags$head(tags$style(HTML(app_css))),
  div(
    class = "app-banner",
    h1("Cornell Branding Package for Visualizations: cornellviz"),
    p(
      "Test out the two versions of the theme and compare them to ggplot2's default. Simulate different types of color vision."
    )
  ),
  sidebarLayout(
    sidebarPanel(
      width = 2,
      radioButtons(
        "type",
        "Chart Type",
        c("Line (over time)" = "Line", "Bar (one year)" = "Bar")
      ),
      checkboxGroupInput(
        "groups",
        "Employment Types",
        choices = type_labels,
        selected = type_labels
      ),
      conditionalPanel(
        "input.type == 'Bar'",
        selectInput("year", "Year", rev(years), selected = max(years))
      ),
      radioButtons(
        "view",
        "Versions to compare",
        c(
          "Standard vs. accessible" = "two",
          "Default vs. standard vs. accessible" = "three"
        )
      ),
      selectInput(
        "cvd",
        "Simulate color vision",
        c(
          "None" = "none",
          "Deuteranopia" = "deutan",
          "Protanopia" = "protan",
          "Tritanopia" = "tritan",
          "Grayscale" = "gray"
        )
      ),
      helpText(
        "Years are not evenly spaced in the data."
      )
    ),
    mainPanel(
      width = 10,
      tabsetPanel(
        tabPanel("Compare", uiOutput("plots")),
        tabPanel(
          "Alt text",
          textInput(
            "subject",
            "What the y axis measures (optional)",
            placeholder = "percent of instructional staff"
          ),
          textInput(
            "group_noun",
            "What the groups are (optional)",
            placeholder = "employment types"
          ),
          textInput(
            "takeaway",
            "Main takeaway (optional)",
            width = "100%",
            placeholder = "e.g., Tenured faculty fell from 29% to about 15%."
          ),
          h4("Generated alt text (accessible version)"),
          textOutput("alt")
        ),
        tabPanel(
          "About",
          div(
            class = "about",
            layout_columns(
              col_widths = c(6, 6),
              card(
                card_header("What is cornellviz?"),
                card_body(
                  p(
                    "cornellviz is an R package that gives your charts a Cornell look and clean, consistent styling, with Cornell approved colors and theming."
                  ),
                  p("It comes in two versions:"),
                  tags$ul(
                    tags$li(
                      tags$b("Standard Cornell: "),
                      "the Cornell look, with carnelian red as the lead color."
                    ),
                    tags$li(
                      tags$b("Accessible Cornell: "),
                      "the same look, made easier to read for people with different kinds of vision impairment. Text and lines are larger, the colors are easier to tell apart, and each group double encoded with its own color and point shape."
                    )
                  ),
                  p(
                    "The package also includes a color vision simulator and a tool that writes alternative text for screen readers."
                  )
                )
              ),
              card(
                card_header("How to use this app"),
                card_body(
                  tags$ol(
                    tags$li(
                      tags$b("Compare tab: "),
                      "see the same chart in each version. Use the sidebar to pick a line chart over time or a bar chart for one year, and choose which employment types to show."
                    ),
                    tags$li(
                      tags$b("Versions: "),
                      "choose whether to also show ggplot2's default chart for comparison."
                    ),
                    tags$li(
                      tags$b("Simulate color vision: "),
                      "see how the charts look with color blindness or in grayscale. Try it on both versions."
                    ),
                    tags$li(
                      tags$b("Alt text tab: "),
                      "read the description written for the current chart, and add your own subject, group noun, and takeaway."
                    ),
                    tags$li(
                      "Hover over a chart and click the expand icon in its corner to view it full screen."
                    )
                  )
                )
              )
            ),
            layout_columns(
              col_widths = c(6, 6),
              card(
                card_header("Use the package"),
                card_body(
                  p(
                    "Anyone at Cornell making charts can use it, including students, staff, and researchers. Install it from GitHub, then add the theme to any ggplot2 chart."
                  ),
                  tags$pre(tags$code(
                    'remotes::install_github(
  "info3312-fa26/proj-03-cdt57")

library(cornellviz)
library(ggplot2)

ggplot(instructional_staff,
       aes(year, percent, color = faculty_type)) +
  geom_line() +
  scale_color_cornell() +
  theme_cornell()

# For the accessible version:
# theme_cornell_accessible()'
                  ))
                )
              ),
              card(
                card_header("About the data"),
                card_body(
                  p(
                    "The charts show the percent of instructional staff in each employment type over time. It is used to help viewers visualize the package before using it to build their own charts. The data is a course dataset for Cornell INFO 3312, provided by the instructor and based on the AAUP report Trends in Instructional Staff Employment Status, 1975-2011. Values after 2011 are an extension supplied for the course and are not official AAUP figures."
                  ),
                  p(
                    "This app and package are unofficial and are not affiliated with Cornell University."
                  )
                )
              )
            )
          )
        )
      )
    )
  ),
  div(
    class = "site-note",
    "Unofficial; not affiliated with or endorsed by Cornell University."
  )
)

# ---- Server -----------------------------------------------------------------
server <- function(input, output, session) {
  # Wrap the title to the panel width so it is never cut off.
  wrap_plot_title <- function(p, mode) {
    ttl <- ggplot2::get_labs(p)$title
    if (is.null(ttl)) {
      return(p)
    }
    w <- session$clientData[[paste0("output_plot_", mode, "_width")]]
    if (is.null(w)) {
      w <- 500
    }
    pt <- if (mode == "accessible") 16 * 1.3 else 12 * 1.3
    n <- max(14, floor(w / (pt * 0.62)))
    p + ggplot2::labs(title = paste(strwrap(ttl, n), collapse = "\n"))
  }

  plot_for <- function(mode) {
    req(input$type, input$groups)

    build_plot(
      input$type,
      input$groups,
      input$year,
      mode
    )
  }

  output$plots <- renderUI({
    panel <- function(k) {
      column(
        6,
        card(
          full_screen = TRUE,
          card_header(modes[[k]]),
          card_body(
            plotOutput(paste0("plot_", k), height = "380px", fill = FALSE)
          )
        )
      )
    }
    top <- fluidRow(panel("standard"), panel("accessible"))
    if (input$view == "two") {
      return(top)
    }
    tagList(top, fluidRow(panel("default")))
  })

  nz <- function(s) if (!is.null(s) && nzchar(s)) s else NULL

  alt_for <- function(mode) {
    tryCatch(
      generate_alt_text(
        plot_for(mode),
        subject = nz(input$subject),
        group_noun = if (is.null(nz(input$group_noun))) "employment types" else input$group_noun,
        takeaway = nz(input$takeaway)
      ),
      error = function(e) "Chart description unavailable for this selection."
    )
  }

  for (k in names(modes)) {
    local({
      mode <- k
      output[[paste0("plot_", mode)]] <- renderPlot(
        {
          p <- plot_for(mode)
          p <- wrap_plot_title(p, mode)
          if (input$cvd == "none") p else preview_cvd(p, input$cvd)
        },
        alt = reactive(alt_for(mode))
      )
    })
  }

  output$alt <- renderText(alt_for("accessible"))
}

shinyApp(ui, server)
