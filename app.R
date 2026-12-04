library(shiny)

ui <- fluidPage(
    titlePanel("Is a swimming pass worth buying?"),
    mainPanel(
    )
)

server <- function(input, output, session) {
}

shinyApp(ui, server)
