library(shiny)
library(ggplot2)
library(cornellviz)

# ---- Data -------------------------------------------------------------------
# Wide file: one row per faculty type, one column per year (percent of staff).
raw <- read.csv("instructional-staff-extended.csv", check.names = FALSE,
                stringsAsFactors = FALSE)
years <- setdiff(names(raw), "faculty_type")

short <- c(
  "Full-Time Tenured Faculty"          = "Full-time tenured",
  "Full-Time Tenure-Track Faculty"     = "Full-time tenure-track",
  "Full-Time Non-Tenure-Track Faculty" = "Full-time non-tenure-track",
  "Part-Time Faculty"                  = "Part-time",
  "Graduate Student Employees"         = "Graduate student employees"
)
type_labels <- unname(short[raw$faculty_type])

dat <- data.frame(
  faculty_type = factor(rep(type_labels, times = length(years)),
                        levels = type_labels),
  year = rep(as.numeric(years), each = nrow(raw)),
  percent = unlist(raw[years], use.names = FALSE)
)

modes <- c(default = "Default ggplot2",
           standard = "Standard Cornell",
           accessible = "Accessible Cornell")

pct <- function(v) paste0(v, "%")

# ---- Plot builder -----------------------------------------------------------
build_plot <- function(type, groups, year, redundant, mode) {
  d <- dat[dat$faculty_type %in% groups, , drop = FALSE]

  if (type == "Line") {
    if (redundant) {
      m <- aes(year, percent, color = faculty_type, shape = faculty_type,
               linetype = faculty_type)
    } else {
      m <- aes(year, percent, color = faculty_type)
    }
    p <- ggplot(d, m) + geom_line() + geom_point() +
      scale_y_continuous(labels = pct, limits = c(0, NA)) +
      labs(title = "Instructional staff by employment type",
           x = "Year", y = "Percent of instructional staff",
           color = "Employment type", shape = "Employment type",
           linetype = "Employment type")
  } else {
    d <- d[d$year == as.numeric(year), , drop = FALSE]
    p <- ggplot(d, aes(faculty_type, percent)) + geom_col() +
      scale_x_discrete(labels = scales::label_wrap(10)) +
      scale_y_continuous(labels = pct) +
      labs(title = paste("Instructional staff by employment type,", year),
           x = "Employment type", y = "Percent of instructional staff")
  }

  switch(mode,
    default = p,
    standard = p + scale_color_cornell("brand") + scale_fill_cornell("brand") +
      theme_cornell(),
    accessible = p + scale_color_cornell("accessible") +
      scale_fill_cornell("accessible") + theme_cornell_accessible()
  )
}

# ---- UI ---------------------------------------------------------------------
ui <- fluidPage(
  titlePanel("cornellviz: compare standard and accessible charts"),
  p("Unofficial; not affiliated with Cornell University."),
  sidebarLayout(
    sidebarPanel(
      radioButtons("type", "Chart type",
                   c("Line (over time)" = "Line", "Bar (one year)" = "Bar")),
      checkboxGroupInput("groups", "Employment types to show",
                         choices = type_labels, selected = type_labels[1:4]),
      conditionalPanel("input.type == 'Bar'",
        selectInput("year", "Year", rev(years), selected = max(years))),
      conditionalPanel("input.type == 'Line'",
        checkboxInput("redundant",
                      "Add shapes and line types (so color is not the only cue)",
                      TRUE)),
      radioButtons("view", "Versions to compare",
                   c("Standard vs. accessible" = "two",
                     "Default vs. standard vs. accessible" = "three")),
      radioButtons("layout", "Layout",
                   c("Side by side" = "side", "Stacked" = "stack")),
      selectInput("cvd", "Simulate color vision",
                  c("None" = "none", "Deuteranopia" = "deutan",
                    "Protanopia" = "protan", "Tritanopia" = "tritan",
                    "Grayscale" = "gray")),
      helpText("The accessible palette has four colors, so line charts in the",
               "accessible version show at most four types at once.",
               "Years are not evenly spaced in the data.")
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("Compare", uiOutput("plots")),
        tabPanel("Contrast",
          p("Contrast against a white background. WCAG asks for at least 3:1",
            "for graphics and 4.5:1 for normal text."),
          tableOutput("contrast")),
        tabPanel("Alt text",
          textInput("subject", "What the y axis measures (optional)",
                    placeholder = "percent of instructional staff"),
          textInput("takeaway", "Main takeaway (optional)", width = "100%",
                    placeholder = "e.g., Tenured faculty fell from 29% to about 15%."),
          h4("Generated alt text (accessible version)"),
          textOutput("alt"))
      )
    )
  )
)

# ---- Server -----------------------------------------------------------------
server <- function(input, output, session) {
  plot_for <- function(mode) {
    req(input$type, input$groups)
    if (input$type == "Line" && mode == "accessible") {
      validate(need(length(input$groups) <= 4,
        "The accessible palette has four colors. Choose four or fewer types."))
    }
    build_plot(input$type, input$groups, input$year,
               isTRUE(input$redundant), mode)
  }

  active <- reactive({
    if (input$view == "two") c("standard", "accessible") else names(modes)
  })

  output$plots <- renderUI({
    m <- active()
    w <- if (input$layout == "stack") 12 else 12 / length(m)
    cols <- lapply(m, function(k) {
      column(w, h4(modes[[k]]), plotOutput(paste0("plot_", k), height = "380px"))
    })
    do.call(fluidRow, cols)
  })

  nz <- function(s) if (!is.null(s) && nzchar(s)) s else NULL

  alt_for <- function(mode) {
    tryCatch(
      generate_alt_text(plot_for(mode),
                        subject = nz(input$subject),
                        group_noun = "employment types",
                        takeaway = nz(input$takeaway)),
      error = function(e) "Chart description unavailable for this selection."
    )
  }

  for (k in names(modes)) local({
    mode <- k
    output[[paste0("plot_", mode)]] <- renderPlot({
      p <- plot_for(mode)
      if (input$cvd == "none") p else preview_cvd(p, input$cvd)
    }, alt = reactive(alt_for(mode)))
  })

  output$contrast <- renderTable({
    do.call(rbind, lapply(c("brand", "accessible"), function(n) {
      pal <- cornell_palettes(n)
      r <- contrast_ratio(unname(pal))
      data.frame(Palette = n, Color = names(pal), Hex = unname(pal),
                 Ratio = round(r, 2), Level = wcag_level(r))
    }))
  })

  output$alt <- renderText(alt_for("accessible"))
}

shinyApp(ui, server)
