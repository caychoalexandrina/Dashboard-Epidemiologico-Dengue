
# DASHBOARD DE ANALISIS DE DENGUE

names(dengue)
# CARGAR LIBRERIAS

library(shiny)
library(ggplot2)
library(dplyr)

# PREPARACION DE LOS DATOS

dengue$Edad <- as.numeric(dengue$Edad)

dengue$Genero <- as.factor(dengue$Genero)

dengue$Resultado <- as.factor(dengue$Resultado)

# REVISAR DATOS
summary(dengue)

# GRAFICO 1: CASOS DE DENGUE

ggplot(dengue, aes(x = Resultado, fill = Resultado)) +
  geom_bar() +
  labs(
    title = "Distribución de casos de Dengue",
    x = "Resultado",
    y = "Número de pacientes"
  ) +
  theme_minimal()



# GRAFICO 2: DENGUE SEGUN GENERO

ggplot(dengue, aes(x = Genero, fill = Resultado)) +
  geom_bar(position = "dodge") +
  labs(
    title = "Casos de Dengue según género",
    x = "Género",
    y = "Número de pacientes"
  ) +
  theme_minimal()

# GRAFICO 3: DENGUE SEGUN EDAD

ggplot(dengue, aes(x = Edad, fill = Resultado)) +
  geom_histogram(binwidth = 10, position = "dodge") +
  labs(
    title = "Distribución de Dengue según edad",
    x = "Edad",
    y = "Número de pacientes"
  ) +
  theme_minimal()



# GRAFICO 4: DENGUE SEGUN ZONA

ggplot(dengue, aes(x = Zona, fill = Resultado)) +
  geom_bar(position = "dodge") +
  labs(
    title = "Casos de Dengue según zona",
    x = "Zona",
    y = "Número de pacientes"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# DASHBOARD INTERACTIVO

ui <- fluidPage(
  
  titlePanel("Dashboard Epidemiológico de Dengue"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput(
        "resultado",
        "Resultado:",
        choices = unique(dengue$Resultado)
      ),
      
      selectInput(
        "genero",
        "Género:",
        choices = unique(dengue$Genero)
      )
      
    ),
    
    mainPanel(
      
      plotOutput("grafico1"),
      plotOutput("grafico2")
      
    )
    
  )
  
)
server <- function(input, output) {
  
  datos_filtrados <- reactive({
    
    dengue %>%
      filter(
        Resultado == input$resultado,
        Genero == input$genero
      )
    
  })
  
  output$grafico1 <- renderPlot({
    
    ggplot(datos_filtrados(), aes(x = Zona)) +
      geom_bar(fill = "steelblue") +
      theme_minimal() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
    
  })
  
  output$grafico2 <- renderPlot({
    
    ggplot(datos_filtrados(), aes(x = Edad)) +
      geom_histogram(binwidth = 10, fill = "orange") +
      theme_minimal()
    
  })
  
}
shinyApp(ui = ui, server = server)
shinyApp(ui = ui, server = server)

shinyApp(ui = ui, server = server)
shinyApp(ui = ui, server = server)

browseURL("http://127.0.0.1:7221")
shinyApp(ui = ui, server = server)
