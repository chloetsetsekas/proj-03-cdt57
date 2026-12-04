library(shiny)
library(bslib)
library(ggplot2)
library(cornellviz)

# ---- Data -------------------------------------------------------------------
# Wide file: one row per employxment type, one column per year (percent of staff).
raw <- read.csv(
  "instructional-staff-extended.csv",
  check.names = FALSE,
  stringsAsFactors = FALSE
)
years <- setdiff(names(raw), "faculty_type")

short <- c(
  "Full-Time Tenured Faculty" = "Full-time tenured",
  "Full-Time Tenure-Track Faculty" = "Full-time tenure-track",
  "Full-Time Non-Tenure-Track Faculty" = "Full-time non-tenure-track",
  "Part-Time Faculty" = "Part-time",
  "Graduate Student Employees" = "Graduate student employees"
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

# Point shapes for the accessible version (one per employment type).
shapes <- c(16, 17, 15, 18, 3)

pct <- function(v) paste0(v, "%")

# ---- Look and feel ----------------------------------------------------------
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
.navbar { background-color: #B31B1B !important; }
.navbar .navbar-brand, .navbar .nav-link { color: #FFFFFF !important; }
.navbar .nav-link { padding-bottom: .35rem; border-bottom: 3px solid transparent; }
.navbar .nav-link.active { border-bottom-color: #FFFFFF; font-weight: 600; }
.brand-mark { font-family: 'Palatino Linotype', Palatino, Georgia, serif;
              font-size: 1.4rem; font-weight: 700; }
.brand-sub { margin-left: .75rem; font-size: .9rem; }
.card { border: 1px solid #E3E3E3; border-radius: .6rem;
        box-shadow: 0 1px 3px rgba(0,0,0,.06); }
.card-header { background: #FFFFFF; border-bottom: 3px solid #B31B1B;
               font-family: 'Palatino Linotype', Palatino, Georgia, serif;
               font-weight: 700; font-size: 1.05rem; }
.bslib-sidebar-layout > .sidebar { background: #FFFFFF; }
.sidebar .form-label, .sidebar .control-label { font-weight: 600; }
.alt-box { font-size: 1.1rem; line-height: 1.65; }
.about p, .about li { font-size: 1.02rem; line-height: 1.6; }
.about pre { background: #F7F7F7; border: 1px solid #E3E3E3;
             border-radius: .4rem; padding: .75rem; }
.swatch-row { display: flex; flex-wrap: wrap; gap: .9rem; margin-bottom: .5rem; }
.swatch { width: 120px; }
.chip { height: 44px; border-radius: .4rem; border: 1px solid #D0D0D0; }
.cap { font-weight: 600; font-size: .9rem; margin-top: .25rem; }
.cap-sub { font-size: .8rem; color: #444444; }
.site-note { font-size: .85rem; color: #444444; padding: 1rem 1.5rem; }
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

# ---- Plot builder -----------------------------------------------------------
build_plot <- function(type, groups, year, mode, title) {
  d <- dat[dat$faculty_type %in% groups, , drop = FALSE]

  if (type == "Line") {
    brk <- intersect(type_labels, groups)
    p <- ggplot(d, aes(year, percent, color = faculty_type)) +
      geom_line() +
      geom_point() +
      scale_y_continuous(labels = pct, limits = c(0, NA)) +
      labs(
        title = title,
        x = "Year",
        y = "Percent of instructional staff",
        color = "Employment type",
        shape = "Employment type"
      )
    # Fixed limits keep each employment type's color and shape the same no
    # matter which types are ticked.
    if (mode == "standard") {
      p <- p + scale_color_cornell("brand", limits = type_labels, breaks = brk)
    }
    if (mode == "accessible") {
      p <- p +
        aes(shape = faculty_type) +
        scale_color_cornell("accessible", limits = type_labels, breaks = brk) +
        scale_shape_manual(values = shapes, limits = type_labels, breaks = brk)
    }
  } else {
    d <- d[d$year == as.numeric(year), , drop = FALSE]
    p <- ggplot(d, aes(faculty_type, percent)) +
      geom_col() +
      scale_x_discrete(labels = scales::label_wrap(10)) +
      scale_y_continuous(labels = pct) +
      labs(
        title = title,
        x = "Employment type",
        y = "Percent of instructional staff"
      )
  }

  # A complete theme replaces earlier theme settings, so apply it first.
  if (mode == "standard") {
    p <- p + theme_cornell()
  }
  if (mode == "accessible") {
    p <- p + theme_cornell_accessible()
  }

  if (type == "Line") {
    p <- p +
      theme(legend.position = "bottom", legend.title.position = "top") +
      guides(color = guide_legend(ncol = 2), shape = guide_legend(ncol = 2))
  }
  p
}

# ---- UI ---------------------------------------------------------------------
ui <- page_navbar(
  title = tagList(
    span(class = "brand-mark", "cornellviz"),
    span(class = "brand-sub", "standard vs. accessible charts")
  ),
  window_title = "cornellviz",
  lang = "en",
  theme = app_theme,
  fillable = FALSE,
  header = tags$head(tags$style(HTML(app_css))),
  footer = div(
    class = "site-note",
    "Unofficial: this app and package are not affiliated with or endorsed by",
    "Cornell University."
  ),

  nav_panel(
    "Compare",
    layout_sidebar(
      sidebar = sidebar(
        width = 250,
        radioButtons(
          "type",
          "Chart type",
          c("Line over time" = "Line", "Bar for one year" = "Bar")
        ),
        checkboxGroupInput(
          "groups",
          "Employment types",
          choices = type_labels,
          selected = type_labels
        ),
        conditionalPanel(
          "input.type == 'Bar'",
          selectInput("year", "Year", rev(years), selected = max(years))
        ),
        radioButtons(
          "view",
          "Versions",
          c(
            "Standard vs. accessible" = "two",
            "Also show default ggplot2" = "three"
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
        helpText("Years in the data are not evenly spaced.")
      ),
      uiOutput("plots")
    )
  ),

  nav_panel(
    "Alt text",
    layout_columns(
      col_widths = c(5, 7),
      card(
        card_header("Customize"),
        card_body(
          p(
            "Describes the chart currently set up in the Compare tab.",
            "Software can describe the structure and trend, but only you know",
            "what the data means, so add that below."
          ),
          textInput(
            "subject",
            "What the y axis measures (optional)",
            placeholder = "percent of instructional staff"
          ),
          textInput(
            "takeaway",
            "Main takeaway (optional)",
            width = "100%",
            placeholder = "e.g., The share of tenured faculty fell by about half."
          )
        )
      ),
      card(
        card_header("Generated alt text"),
        card_body(div(class = "alt-box", textOutput("alt")))
      )
    )
  ),

  nav_panel(
    "About",
    div(
      class = "about",
      layout_columns(
        col_widths = c(6, 6),
        card(
          card_header("What is cornellviz?"),
          card_body(
            p(
              "cornellviz is an R package of ggplot2 themes, color scales, and",
              "palettes based on Cornell's published web color palette. It comes",
              "in two versions that you can swap with one line of code."
            ),
            tags$ul(
              tags$li(
                tags$b("Standard Cornell:"),
                " a clean white theme with",
                " light gray gridlines. Charts with no color mapped",
                " default to carnelian, and multi-color charts lead with",
                " it."
              ),
              tags$li(
                tags$b("Accessible Cornell:"),
                " larger text, thicker",
                " lines, larger points, and a five-color palette whose",
                " colors all reach at least 3:1 contrast on white."
              ),
              tags$li(
                tags$b("Accessibility tools:"),
                " WCAG contrast",
                " checks, color vision deficiency previews, and",
                " generated alt text."
              )
            )
          )
        ),
        card(
          card_header("Why it exists"),
          card_body(
            p(
              "Cornell's brand guide labels some accent colors as for graphic",
              "elements only. Two of them, orange and green, measure below 3:1",
              "contrast against white, the usual minimum for graphics under",
              "WCAG. In grayscale, carnelian and link blue are almost the same",
              "shade, and carnelian and green both turn olive for many people",
              "with red-green color vision deficiency."
            ),
            p(
              "So a chart that follows the brand can still be hard for some",
              "readers to use. The package makes on-brand charts easy and gives",
              "you an accessible alternative with the same look, so the two can",
              "be compared directly."
            )
          )
        )
      ),
      card(
        card_header("Color palettes and contrast on white"),
        card_body(
          h6("Accessible palette"),
          swatches("accessible"),
          h6("Brand palette"),
          swatches("brand"),
          p(
            class = "small",
            "WCAG asks for at least 3:1 for graphics and 4.5:1 for normal text.",
            "The fifth accessible color, a neutral gray, is not a Cornell brand",
            "color. The brand colors that pass 3:1 could not supply a fifth",
            "color that stays distinct from the others under simulated color",
            "vision deficiency, so that one leaves the brand palette."
          )
        )
      ),
      layout_columns(
        col_widths = c(6, 6),
        card(
          card_header("How to use it"),
          card_body(
            tags$pre(tags$code(
              "remotes::install_github(
  \"info3312-fa26/proj-03-cdt57\")

library(cornellviz)
library(ggplot2)

# Standard
ggplot(mpg, aes(displ, hwy, color = drv)) +
  geom_point() +
  scale_color_cornell(\"brand\") +
  theme_cornell()

# Accessible: add a second cue
ggplot(mpg, aes(displ, hwy, color = drv,
                shape = drv)) +
  geom_point() +
  scale_color_cornell(\"accessible\") +
  theme_cornell_accessible()"
            )),
            p(
              "Always map a second aesthetic, such as shape, in the accessible",
              "version so color is never the only cue."
            )
          )
        ),
        card(
          card_header("About this app"),
          card_body(
            p(
              "The data show the percent of instructional staff in each",
              "employment type over time. [Add source citation.]"
            ),
            p(
              "Use the Compare tab to see the same chart in each version, then",
              "try the color vision simulation. In grayscale, the standard",
              "version's colors blur together, while the accessible version's",
              "shapes keep the lines apart. The Alt text tab shows the",
              "description generated for the current chart."
            )
          )
        )
      )
    )
  )
)

# ---- Server -----------------------------------------------------------------
server <- function(input, output, session) {
  panel_w <- function(mode) {
    w <- session$clientData[[paste0("output_plot_", mode, "_width")]]
    if (is.null(w)) 600 else w
  }
  panel_h <- function(mode) {
    h <- session$clientData[[paste0("output_plot_", mode, "_height")]]
    if (is.null(h)) 440 else h
  }

  # Wrap the plot title to the panel width so it is never cut off.
  wrap_title <- function(txt, mode) {
    pt <- if (mode == "accessible") 16 * 1.3 else 12 * 1.3
    n <- max(14, floor(panel_w(mode) / (pt * 0.62)))
    paste(strwrap(txt, n), collapse = "\n")
  }

  plot_for <- function(mode) {
    req(input$type, input$groups)
    txt <- "Instructional staff by employment type"
    if (input$type == "Bar") {
      req(input$year)
      txt <- paste0(txt, ", ", input$year)
    }
    build_plot(
      input$type,
      input$groups,
      input$year,
      mode,
      wrap_title(txt, mode)
    )
  }

  nz <- function(s) if (!is.null(s) && nzchar(s)) s else NULL

  alt_for <- function(mode) {
    tryCatch(
      generate_alt_text(
        plot_for(mode),
        subject = nz(input$subject),
        group_noun = "employment types",
        takeaway = nz(input$takeaway)
      ),
      error = function(e) "Chart description unavailable for this selection."
    )
  }

  card_for <- function(k) {
    card(
      full_screen = TRUE,
      card_header(modes[[k]]),
      card_body(plotOutput(paste0("plot_", k), height = "440px", fill = FALSE))
    )
  }

  output$plots <- renderUI({
    row1 <- layout_columns(
      col_widths = c(6, 6),
      card_for("standard"),
      card_for("accessible")
    )
    if (input$view == "two") {
      return(row1)
    }
    tagList(
      row1,
      layout_columns(
        col_widths = c(6, 6),
        card_for("default"),
        card(
          card_header("What to look for"),
          card_body(tags$ul(
            tags$li(
              tags$b("Default ggplot2:"),
              " gray panel, white gridlines, default colors."
            ),
            tags$li(
              tags$b("Standard Cornell:"),
              " white background, light gray gridlines, a palette that",
              " leads with carnelian."
            ),
            tags$li(
              tags$b("Accessible Cornell:"),
              " larger text, thicker lines, a high-contrast palette, and",
              " point shapes in addition to color."
            )
          ))
        )
      )
    )
  })

  for (k in names(modes)) {
    local({
      mode <- k
      output[[paste0("plot_", mode)]] <- renderPlot(
        {
          p <- plot_for(mode)
          if (input$cvd == "none") {
            p
          } else {
            preview_cvd(
              p,
              input$cvd,
              width = panel_w(mode) / 72,
              height = panel_h(mode) / 72
            )
          }
        },
        res = 72,
        alt = reactive(alt_for(mode))
      )
    })
  }

  output$alt <- renderText(alt_for("accessible"))
}

shinyApp(ui, server)
