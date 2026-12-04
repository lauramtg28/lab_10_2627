library(shiny)
library(dplyr)

ui <- fluidPage(
    titlePanel("Is a swimming pass worth buying?"),
    mainPanel(
      sliderInput("monthlypass", "how much would the monthly pass be?", 6, 24, 12),
      sliderInput("numvisits", "How many visits are you planning?", 0 , 30, 8 ),
      textOutput("monthlytotal"),
      uiOutput("comparison")
    )
)

server <- function(input, output, session) {
  output$monthlytotal <- renderText({
    paste("Your monthly total cost with the pass would be", input$monthlypass + 1.5*input$numvisits)
  })
  bestprice <- reactive({
    if( input$monthlypass + 1.5*input$numvisits > 3*input$numvisits){
    renderText({ paste("Buying the monthly pass is the more expensive option")})
  }else if( input$monthlypass + 1.5*input$numvisits < 3*input$numvisits){
    renderText({paste( "Buying the monthly pass is the cheaper option") })
  }else{
    renderText({ paste("Both options are the same price") })
  }
    })
  output$comparison <- renderUI({bestprice()})
}

shinyApp(ui, server)
