server <- function(input, output) {
  
  output$plot_hidro_prod <- renderPlotly({
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(hidro_prod, x = ~Año)
    for (pais in paises_seleccionados) {
      modelo_loess <- loess(hidro_prod[[pais]] ~ hidro_prod$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Hydroelectricity Generation",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Generation in Terawatt-Hours"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_hidro_cons <- renderPlotly({
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(hidro_cons, x = ~Año)
    for (pais in paises_seleccionados) {
      modelo_loess <- loess(hidro_cons[[pais]] ~ hidro_cons$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Hydroelectricity Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Exajoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  
  output$plot_bio_prod <- renderPlotly({
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(bio_prod, x = ~Año)
    for (pais in paises_seleccionados) {
      modelo_loess <- loess(bio_prod[[pais]] ~ bio_prod$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Biofuel Annual Production",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Production in Petajoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_bio_cons <- renderPlotly({
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(bio_cons, x = ~Año)
    for (pais in paises_seleccionados) {
      modelo_loess <- loess(bio_cons[[pais]] ~ bio_cons$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Biofuel Annual Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Petajoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_biogasolina <- renderPlotly({
    biogas_ratio <- biogasolina %>%
      mutate(across(ends_with("_Prod"), as.numeric)) %>%
      mutate(across(ends_with("_Cons"), as.numeric)) %>%
      rowwise() %>%
      mutate(ratio = get(paste0(input$pais_seleccionado_biogasolina, "_Cons")) / get(paste0(input$pais_seleccionado_biogasolina, "_Prod")))
    
    plot_ly(biogas_ratio, 
            x = ~Año, 
            y = ~ratio, 
            type = 'scatter', 
            mode = 'lines', 
            name = 'Consumption/Production Ratio', 
            line = list(color = 'red', dash = 'dash')) %>%
      add_trace(y = ~loess(ratio ~ Año)$fitted, 
                type = 'scatter', 
                mode = 'lines', 
                fill = 'tozeroy', 
                name = 'Deseasonalized',
                line = list(color = 'lightblue')) %>%
      layout(title = list(text = paste("Consumption - Production Ratio in", 
                                       input$pais_seleccionado_biogasolina, "by Year"),
                          font = list(size = 16)),
             xaxis = list(title = "Year"),
             yaxis = list(title = "Biogasoline Consumption - Production Ratio"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  
  output$plot_biodiesel <- renderPlotly({
    biodie_ratio <- biodiesel %>%
      mutate(across(ends_with("_Prod"), as.numeric)) %>%
      mutate(across(ends_with("_Cons"), as.numeric)) %>%
      rowwise() %>%
      mutate(ratio = get(paste0(input$pais_seleccionado_biodiesel, "_Cons")) / get(paste0(input$pais_seleccionado_biodiesel, "_Prod")))
    
    plot_ly(biodie_ratio, 
            x = ~Año, 
            y = ~ratio, 
            type = 'scatter', 
            mode = 'lines', 
            name = 'Consumption/Production Ratio', 
            line = list(color = 'red', dash = 'dash')) %>%
      add_trace(y = ~loess(ratio ~ Año)$fitted, 
                type = 'scatter', 
                mode = 'lines', 
                fill = 'tozeroy', 
                name = 'Deseasonalized',
                line = list(color = 'lightblue')) %>%
      layout(title = list(text = paste("Consumption - Production Ratio in", 
                                       input$pais_seleccionado_biodiesel, "by Year"),
                          font = list(size = 16)),
             xaxis = list(title = "Year"),
             yaxis = list(title = "Biodiesel Consumption - Production Ratio"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_elec <- renderPlotly({
    elec_limpio <- elec %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(elec_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = elec_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Electricity Annual Generation",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Generation in Terawatt-Hours"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_elec_petroleo <- renderPlotly({
    elec_petroleo_limpio <- elec_petroleo %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(elec_petroleo_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = elec_petroleo_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Electricity Annual Generation from Oil",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Generation in Terawatt-Hours"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_elec_carbon <- renderPlotly({
    elec_carbon_limpio <- elec_carbon %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(elec_carbon_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = elec_carbon_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Electricity Annual Generation from Coal",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Generation in Terawatt-Hours"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_elec_gas <- renderPlotly({
    elec_gas_limpio <- elec_gas %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(elec_gas_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = elec_gas_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Electricity Annual Generation from Gas",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Generation in Terawatt-Hours"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_precio_coal <- renderPlotly({
    req(input$anio_seleccionado_precio_coal)  # Ensure the input is available
    datos_seleccionados <- precio_coal %>%
      filter(Año == input$anio_seleccionado_precio_coal)
    
    if(nrow(datos_seleccionados) == 0) {
      return(NULL)  # Prevents plotting if there's no data for the selected year
    }
    
    datos_largos <- datos_seleccionados %>%
      pivot_longer(cols = c("USA", "Northwest Europe", "South China"), 
                   names_to = "Coal_Type", 
                   values_to = "Coal_Price")
    
    p <- plot_ly(data = datos_largos, 
                 x = ~Coal_Type, 
                 y = ~Coal_Price,  # Keep it numeric
                 type = 'bar', 
                 text = ~sprintf("%.2f", Coal_Price),  # Format for text display
                 textposition = 'auto',
                 marker = list(color = c("lightblue", "lightyellow", "lightgreen"),
                               line = list(width = 2, color = 'black'), 
                               opacity = 0.6)) %>% 
      layout(title = paste("Annual Average Coal Prices Index", input$anio_seleccionado_precio_coal),
             xaxis = list(title = "Index"),
             yaxis = list(title = "US dollars per Tonne"),
             showlegend = FALSE,
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)")
    
    return(p)  # Return the plot
  })
  
  
  
  
  
  
  
  output$plot_coal_cons <- renderPlotly({
    coal_cons_limpio <- coal_cons %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados_coal_cons <- input$paises_seleccionados_coal_cons
    p <- plot_ly(coal_cons_limpio, x = ~Año)
    for (pais in paises_seleccionados_coal_cons) {
      p <- p %>%
        add_trace(
          y = coal_cons_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Coal Annual Consumption in",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in ExaJoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_coal_prod <- renderPlotly({
    coal_prod_limpio <- coal_prod %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados_coal_prod <- input$paises_seleccionados_coal_prod
    p <- plot_ly(coal_prod_limpio, x = ~Año)
    for (pais in paises_seleccionados_coal_prod) {
      p <- p %>%
        add_trace(
          y = coal_prod_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Coal Annual Production",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Production in ExaJoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_brent <- renderPlotly({
    loess_fit <- loess(Brent ~ Año, data = brent)
    brent$Loess <- predict(loess_fit)
    
    plot_ly(brent, x = ~Año, y = ~Loess, type = 'scatter', mode = 'none', fill = 'tozeroy', name = "Deseasonalized Price") %>%
      add_trace(y = ~Brent, mode = 'lines', line = list(color = 'navy'), name = "Spot Price") %>%
      layout(title = "Annual Average Brent Price Index in US dollars per Barrel",
             xaxis = list(title = "Year"),
             yaxis = list(title = "US dollars per barrel"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_henry <- renderPlotly({
    loess_fit <- loess(HenryHub ~ Año, data = henry)
    henry$Loess <- predict(loess_fit)
    
    plot_ly(henry, x = ~Año, y = ~Loess, type = 'scatter', mode = 'none', fill = 'tozeroy', name = "Deseasonalized Price") %>%
      add_trace(y = ~HenryHub, mode = 'lines', line = list(color = 'navy'), name = "Spot Price") %>%
      layout(title = "Annual Average Henry Hub Price Index in US dollars per Million BTU",
             xaxis = list(title = "Year"),
             yaxis = list(title = "US dollars per Million BTU"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_precio_gas <- renderPlotly({
    datos_seleccionados <- precio_gas %>%
      filter(Año == input$anio_seleccionado)
    
    if (nrow(datos_seleccionados) == 0) {
      return(NULL)
    }
    
    datos_largos <- datos_seleccionados %>%
      pivot_longer(cols = c("Zeebrugge", "UK NBP", "Netherlands TTF", "US Henry Hub"), 
                   names_to = "Gas_Type", 
                   values_to = "Gas_Price")
    
    datos_largos$Gas_Price <- sprintf("%.2f", datos_largos$Gas_Price)
    
    p <- plot_ly(data = datos_largos, 
                 x = ~Gas_Type, 
                 y = ~as.numeric(Gas_Price),  
                 type = 'bar', 
                 text = ~Gas_Price,
                 textposition = 'auto',
                 marker = list(color = c("lightgray", "lightblue", "lightyellow", "lightgreen"),
                               line = list(width = 2, color = 'black'), 
                               opacity = 0.6)) %>% 
      layout(title = paste("Annual Average Natural Gas Spot Price Index in US dollars per Million BTU in the Year", input$anio_seleccionado),
             xaxis = list(title = "Type of Natural Gas"),
             yaxis = list(title = "US dollars per Million BTU"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
    
    p
  })
  
  output$plot_gas_trade <- renderPlotly({
    datos_pais_gas_trade <- gas_trade %>%
      filter(Pais == input$pais_seleccionado_gas_trade)
    
    total <- datos_pais_gas_trade$Importaciones + datos_pais_gas_trade$Exportaciones
    
    proporciones_gas_trade <- c(Imports = datos_pais_gas_trade$Importaciones / total, 
                                Exports = datos_pais_gas_trade$Exportaciones / total)
    
    plot_ly(labels = names(proporciones_gas_trade), 
            values = proporciones_gas_trade, 
            type = 'pie',
            textinfo = 'label+percent',
            marker = list(colors = c('lightblue', 'lightgreen'),
                          line = list(color = 'black', width = 2))) %>% 
      layout(
        title = list(text = paste("Distribution of Gas Imports and Exports in", 
                                  input$pais_seleccionado_gas_trade, "in 2023"),
                     font = list(size = 16)),
        plot_bgcolor = 'rgba(0,0,0,0)',  # Transparent plot background
        paper_bgcolor = 'rgba(0,0,0,0)',  # Transparent overall background
        showlegend = FALSE                # Hide legend for a cleaner look
      )
  })
  
  
  output$plot_gas_ratio_cons <- renderPlotly({
    natgas_ratio <- gas_ratio_cons %>%
      mutate(across(ends_with("_Prod"), as.numeric)) %>%
      mutate(across(ends_with("_Cons"), as.numeric)) %>%
      rowwise() %>%
      mutate(ratio = get(paste0(input$pais_seleccionado, "_Cons")) / get(paste0(input$pais_seleccionado, "_Prod")))
    plot_ly(natgas_ratio, x = ~Año, y = ~ratio, type = 'scatter', mode = 'lines', name = 'Consumption/Production Ratio', 
            line = list(color = 'red', dash = 'dash')) %>%
      add_trace(y = ~loess(ratio ~ Año)$fitted, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = 'Deseasonalized',
                line = list(color = 'lightblue')) %>%
      layout(title = list(text = paste("Consumption - Production Ratio in", 
                                       input$pais_seleccionado, "by Year"),
                          font = list(size = 16)),
             xaxis = list(title = "Year"),
             yaxis = list(title = "Natural Gas Consumption - Production Ratio"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_gas_prod <- renderPlotly({
    gas_prod_limpio <- gas_prod %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(gas_prod_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = gas_prod_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Natural Gas Production",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Reserves in Billion cubic metres"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_gas_cons <- renderPlotly({
    gas_cons_limpio <- gas_cons %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric))
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(gas_cons_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = gas_cons_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Natural Gas Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Billion Cubic Metres"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  
  output$plot_gas_reservas <- renderPlotly({
    gas_reservas_limpio <- gas_reservas %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(gas_reservas_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = gas_reservas_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Natural Gas Reserves",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Reserves in Trillion Cubic Metres"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_petroleo_trade <- renderPlotly({
    datos_pais <- petroleo_trade %>%
      filter(Pais == input$pais_seleccionado_petroleo_trade)
    
    total <- datos_pais$Importaciones + datos_pais$Exportaciones
    
    proporciones <- c(Imports = datos_pais$Importaciones / total, 
                      Exports = datos_pais$Exportaciones / total)
    
    plot_ly(labels = names(proporciones), 
            values = proporciones, 
            type = 'pie',
            textinfo = 'label+percent',
            marker = list(colors = c('lightblue', 'lightgreen'),
                          line = list(color = 'black', width = 2))) %>% 
      layout(
        title = list(text = paste("Distribution of Oil Imports and Exports in", 
                                  input$pais_seleccionado_petroleo_trade, "in 2023"),
                     font = list(size = 16)),
        plot_bgcolor = 'rgba(0,0,0,0)',  # Transparent plot background
        paper_bgcolor = 'rgba(0,0,0,0)',  # Transparent overall background
        showlegend = FALSE                # Hide legend for a cleaner look
      )
  })
  
  output$grafico_precio_petroleo <- renderPlotly({
    datos_seleccionados <- precio_petroleo %>%
      filter(Año == input$anio_seleccionado)
    
    if (nrow(datos_seleccionados) == 0) {
      return(NULL)
    }
    
    datos_largos <- datos_seleccionados %>%
      pivot_longer(cols = c("Dubai", "Brent", "Nigerian", "West Texas"), 
                   names_to = "Type", 
                   values_to = "Price")
    
    datos_largos$Price <- sprintf("%.2f", datos_largos$Price)
    
    p <- plot_ly(data = datos_largos, 
                 x = ~Type, 
                 y = ~as.numeric(Price),  
                 type = 'bar', 
                 text = ~Price,
                 textposition = 'auto',
                 marker = list(color = c("lightgray", "lightblue", "lightyellow", "lightgreen"),
                               line = list(width = 2, color = 'black'), 
                               opacity = 0.6)) %>% 
      layout(
        title = list(text = paste("Annual Average Oil Spot Prices in US dollars per Barrel in", input$anio_seleccionado),
                     font = list(size = 16, color = 'black')),
        xaxis = list(title = "Type of Oil", 
                     titlefont = list(color = 'black'),
                     tickfont = list(color = 'black'),
                     showgrid = FALSE, 
                     zeroline = FALSE),
        yaxis = list(title = "Price", 
                     titlefont = list(color = 'black'),
                     tickfont = list(color = 'black'),
                     showgrid = FALSE, 
                     zeroline = FALSE),
        plot_bgcolor = 'rgba(0,0,0,0)',  # Transparent plot background
        paper_bgcolor = 'rgba(0,0,0,0)',  # Transparent overall background
        showlegend = FALSE
      )
    
    p
  })
  
  
  output$plot_petroleo_consumo <- renderPlotly({
    petroleo_consumo_limpio <- petroleo_consumo %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(petroleo_consumo_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = petroleo_consumo_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Oil Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Thousand Barrels Daily"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_petroleo_produccion <- renderPlotly({
    petroleo_produccion_limpio <- petroleo_produccion %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(petroleo_produccion_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = petroleo_produccion_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Oil Production",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Production in Thousand Barrels Daily"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_petroleo_reservas <- renderPlotly({
    petroleo_reservas_limpio <- petroleo_reservas %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(petroleo_reservas_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = petroleo_reservas_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Oil Reserves",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Reserves in Thousand Million Barrels"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_gas_quema <- renderPlotly({
    gas_quema_limpio <- gas_quema %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(gas_quema_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = gas_quema_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Carbon Emissions from Natural Gas Flaring",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Emissions in Billion Cubic Metres"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_co2_quema <- renderPlotly({
    co2_quema_limpio <- co2_quema %>%
      mutate(across(where(is.character), ~na_if(., "-"))) %>%
      mutate(across(where(is.character), ~na_if(., "^"))) %>%
      mutate(across(where(is.character), as.numeric)) 
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(co2_quema_limpio, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = co2_quema_limpio[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Carbon Emissions from Fossil Fuel Flaring",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Emissions in Million Tonnes of Carbon Dioxide"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_carbon_dioxide <- renderPlotly({
    paises_seleccionados <- input$paises_seleccionados
    p <- plot_ly(carbon_dioxide, x = ~Año)
    for (pais in paises_seleccionados) {
      p <- p %>%
        add_trace(
          y = carbon_dioxide[[pais]], 
          type = 'scatter', 
          mode = 'lines', 
          fill = 'tozeroy',  
          name = pais
        )
    }
    p %>%
      layout(title = "Annual Carbon Emissions from Energy Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Emissions in Million tonnes of Carbon Dioxide"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  
  output$plot_energia_capita <- renderPlotly({
    paises_seleccionados_energia_per_capita <- input$paises_seleccionados_energia_per_capita
    p <- plot_ly(energia_capita, x = ~Año)
    for (pais in paises_seleccionados_energia_per_capita) {
      modelo_loess <- loess(energia_capita[[pais]] ~ energia_capita$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Annual Primary Energy Consumption per Capita",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Gigajoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$plot_energia_primaria <- renderPlotly({
    paises_seleccionados_energia_primaria <- input$paises_seleccionados_energia_primaria
    p <- plot_ly(energia_primaria, x = ~Año)
    for (pais in paises_seleccionados_energia_primaria) {
      modelo_loess <- loess(energia_primaria[[pais]] ~ energia_primaria$Año, span = 0.5)
      prediccion_suavizada <- predict(modelo_loess)
      p <- p %>%
        add_trace(y = prediccion_suavizada, type = 'scatter', mode = 'lines', fill = 'tozeroy', name = pais)
    }
    p %>%
      layout(title = "Annual Primary Energy Consumption",
             xaxis = list(title = "Year"),
             yaxis = list(title = "Consumption in Exajoules"),
             legend = list(orientation = 'h'),
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)"   # Set paper background to transparent
      )
  })
  
  output$grafico <- renderPlotly({
    datos <- energia_tipo %>%
      filter(Combustible != "Total") %>% # Exclude the Total category
      select(Combustible, input$pais) %>%
      mutate(Proporcion = !!sym(input$pais) / sum(!!sym(input$pais))) # Calculate the proportion
    
    plot_ly(data = datos, labels = ~Combustible, values = ~Proporcion, type = 'pie',
            marker = list(colors = c('#FFEDA0', '#FED976', '#FEB24C', '#FD8D3C', '#FC4E2A', '#E31A1C', '#BD0026', '#800026'), 
                          line = list(color = '#FFFFFF', width = 2))) %>% # Light colors and white separation lines
      layout(title = paste("Annual Energy Consumption Distribution by Fuel Type", input$pais),
             showlegend = TRUE,
             plot_bgcolor = "rgba(0,0,0,0)",  # Set plot background to transparent
             paper_bgcolor = "rgba(0,0,0,0)")  # Set paper background to transparent
  })
  
  
  output$definicionUnidad <- renderUI({
    switch(input$selectUnidad,
           "bpce" = HTML("<span style='color: black;'>Equivalent crude oil barrels represent a standard measure for oil production. </span>
<br/><br/><span style='color: black;'>Understanding this unit is crucial for comparing energy outputs and consumption across different regions, which can impact economic policy and energy security.</span>"),
           "bd" = HTML("<span style='color: black;'>Daily barrels are a metric used to gauge oil production rates. </span>
<br/><br/><span style='color: black;'>This measure is vital for analyzing market trends and formulating energy strategies that align with national and global economic objectives.</span>"),
           "mmtce" = HTML("<span style='color: black;'>Million metric tons of crude oil equivalent is an essential unit for measuring energy resources. </span>
<br/><br/><span style='color: black;'>This allows for effective comparisons of energy supply and demand across various sectors, influencing economic development initiatives.</span>"),
           "mbd" = HTML("<span style='color: black;'>Thousands of barrels daily denote significant oil production levels. </span>
<br/><br/><span style='color: black;'>Understanding this metric can help economists evaluate the health of the oil sector and its broader effects on the economy.</span>"),
           "BTU" = HTML("<span style='color: black;'>British Thermal Unit (BTU) is used to measure the heat content of natural gas. </span>
<br/><br/><span style='color: black;'>This measurement is crucial for economic modeling in energy consumption, allowing for a better understanding of energy efficiency and market dynamics.</span>"),
           "pc" = HTML("<span style='color: black;'>Cubic feet is a volume measurement often used in the context of natural gas production. </span>
<br/><br/><span style='color: black;'>Analyzing this unit can help in assessing supply levels and pricing strategies within energy markets.</span>")
    )
  })
  
  output$definicionRecurso <- renderUI({
    switch(input$selectRecurso,
           "Oil" = HTML("<span style='color: black;'>Oil is the liquid portion of petroleum found in reservoirs under original pressure and temperature conditions. Its economic significance lies in its role as a primary energy source, affecting both domestic and international markets. Oil serves as the backbone of the global energy landscape, providing fuel for transportation, heating, and electricity generation. As a primary energy resource, it is traded globally, influencing geopolitics and international relations.</span>
<br/><br/><span style='color: black;'>The oil market is characterized by its volatility, driven by various factors including geopolitical tensions, natural disasters, and changes in supply and demand dynamics. Fluctuations in oil prices can have widespread effects on economies, impacting everything from consumer prices to government budgets. For many countries, oil exports are a significant source of revenue, making its stability crucial for economic health.</span>
<br/><br/><span style='color: black;'>In the context of production, oil extraction and refining are capital-intensive processes. The economic implications of oil extraction extend to job creation, infrastructure development, and technological innovation. Policymakers must consider the long-term sustainability of oil resources and invest in alternative energy sources to mitigate environmental impacts while maintaining economic growth.</span>
<br/><br/><span style='color: black;'>References: International Energy Agency (IEA), Organization of the Petroleum Exporting Countries (OPEC).</span>"),
           
           "Extra heavy oil" = HTML("<span style='color: black;'>Extra heavy oil is characterized by its high density and viscosity, making it more challenging to extract compared to conventional crude oil. Its extraction often requires specialized techniques, such as thermal recovery methods, which can significantly increase production costs. Understanding the economic dynamics of extra heavy oil is crucial for investors and policymakers, especially when evaluating energy strategies.</span>
<br/><br/><span style='color: black;'>The market for extra heavy oil is influenced by its unique production challenges and the need for technological advancements to enhance extraction methods. These factors contribute to its pricing structure, which can differ significantly from lighter crude oils. As demand for heavier oils fluctuates, the economic viability of investing in this sector remains a critical consideration for energy companies.</span>
<br/><br/><span style='color: black;'>Moreover, the environmental implications of extracting extra heavy oil are substantial. The energy required for extraction and processing can lead to higher greenhouse gas emissions, necessitating a careful assessment of the trade-offs between economic benefits and environmental sustainability. In this context, the development of cleaner technologies and regulations is vital to mitigate adverse impacts while harnessing this resource.</span>
<br/><br/><span style='color: black;'>References: Canadian Association of Petroleum Producers (CAPP), Alberta Energy Regulator (AER).</span>"),
           
           "Light oil" = HTML("<span style='color: black;'>Light oil, with an API gravity between 27 and 38 degrees, is easier to refine than heavier crude oils, making it a more economically viable option for producers. Its lightness enables efficient transportation and processing, which enhances its market competitiveness. The characteristics of light oil often lead to lower refining costs, directly affecting profit margins for companies in the energy sector.</span>
<br/><br/><span style='color: black;'>The demand for light oil has increased, particularly in regions where refining capabilities are optimized for such products. Understanding its market dynamics is crucial for energy stakeholders, as fluctuations in supply can significantly impact pricing and availability. The light oil market can also influence broader energy trends, including the transition to cleaner fuels.</span>
<br/><br/><span style='color: black;'>In economic terms, light oil contributes to energy security and diversification of energy sources. Its efficient processing supports various industrial applications, making it a critical component of the energy supply chain. Policymakers must monitor light oil production and consumption patterns to ensure sustainable economic growth and minimize reliance on fossil fuels in the long term.</span>
<br/><br/><span style='color: black;'>References: U.S. Energy Information Administration (EIA), American Petroleum Institute (API).</span>"),
           
           "Heavy oil" = HTML("<span style='color: black;'>Heavy oil is defined by its API gravity of 27 degrees or lower, which significantly impacts its extraction and refining processes. The density and viscosity of heavy oil necessitate advanced recovery techniques, which can increase operational costs. Consequently, understanding the economics of heavy oil production is essential for energy companies and investors when evaluating market opportunities.</span>
<br/><br/><span style='color: black;'>The pricing of heavy oil is often subject to greater fluctuations compared to lighter grades, influenced by factors such as refinery configurations and regional demand. In certain markets, heavy oil may trade at a discount, necessitating strategic decisions about production and investment in extraction technologies. As global energy demands shift, the role of heavy oil within the energy mix requires ongoing analysis.</span>
<br/><br/><span style='color: black;'>From an economic perspective, heavy oil resources can provide a significant boost to local economies, particularly in regions where extraction operations are based. However, the environmental implications of heavy oil production are considerable, necessitating the adoption of responsible practices and technologies to minimize ecological impacts. Balancing economic benefits with environmental stewardship is a crucial challenge for the heavy oil sector.</span>
<br/><br/><span style='color: black;'>References: International Petroleum Industry Environmental Conservation Association (IPIECA), Society of Petroleum Engineers (SPE).</span>"),
           
           "Super light oil" = HTML("<span style='color: black;'>Super light oil, characterized by its API gravity above 38 degrees, is highly sought after for its ease of refining and high yield potential. This type of oil is economically favorable due to lower extraction and processing costs, often leading to higher profit margins for producers. The market for super light oil is competitive, with demand driven by its applicability in producing various refined products.</span>
<br/><br/><span style='color: black;'>Investors and energy companies are increasingly focusing on super light oil as a viable alternative to heavier grades. The efficiency in refining processes enhances its market attractiveness, allowing producers to respond quickly to changing energy demands. Understanding the characteristics and market dynamics of super light oil is essential for optimizing production strategies.</span>
<br/><br/><span style='color: black;'>Moreover, the role of super light oil in transitioning to cleaner energy sources is gaining attention. Its lower emissions profile during combustion compared to heavier oils makes it an appealing choice for energy policymakers seeking to reduce carbon footprints. The future of super light oil production hinges on balancing economic returns with environmental considerations.</span>
<br/><br/><span style='color: black;'>References: Global Petroleum Show, National Oil Companies (NOC) reports.</span>"),
           
           "Shale oil" = HTML("<span style='color: black;'>Shale oil is derived from shale formations and can serve as a substitute for conventional oil in various applications. The extraction of shale oil often requires advanced techniques, such as hydraulic fracturing, which can impact its overall economic viability. As energy markets evolve, understanding shale oil's role within the broader context of energy production is crucial for stakeholders.</span>
<br/><br/><span style='color: black;'>The economic significance of shale oil has surged due to technological advancements that have made its extraction more feasible and cost-effective. Shale oil has become a key driver of energy independence for countries with substantial reserves, influencing geopolitical dynamics and energy policies. Consequently, investment strategies must adapt to the shifting landscape of shale oil production.</span>
<br/><br/><span style='color: black;'>Furthermore, the environmental concerns associated with shale oil extraction, including water usage and potential contamination, necessitate careful regulation. Balancing economic benefits with responsible extraction practices is essential for ensuring the sustainability of shale oil resources in the long term. Policymakers must navigate these challenges to foster a stable and sustainable energy future.</span>
<br/><br/><span style='color: black;'>References: U.S. Geological Survey (USGS), Energy Information Administration (EIA).</span>"),
           
           "Tank ship" = HTML("<span style='color: black;'>Tankers are vessels specifically designed for transporting crude oil and its derivatives over long distances. They play a vital role in the global oil supply chain, facilitating the efficient movement of large quantities of oil. Economically, tankers enable significant cost savings in transportation, directly influencing oil prices and availability in various markets.</span>
<br/><br/><span style='color: black;'>The design and capacity of tank ships are crucial factors that determine their operational efficiency. Advances in maritime technology have improved the safety and environmental performance of these vessels, reducing the risk of spills and other accidents. The economic implications of tanker operations extend to insurance costs, regulations, and international trade agreements.</span>
<br/><br/><span style='color: black;'>As global demand for oil fluctuates, the role of tankers in the energy market remains critical. Tanker shipping rates can vary widely, impacting the overall economics of oil transportation. Understanding these dynamics is essential for stakeholders to make informed decisions about investments in maritime logistics and infrastructure.</span>
<br/><br/><span style='color: black;'>References: International Maritime Organization (IMO), Oil Companies International Marine Forum (OCIMF).</span>"),
           
           "Cabotage" = HTML("<span style='color: black;'>Cabotage refers to maritime traffic that occurs along the coastline of a single country. This form of transportation plays a vital role in domestic trade, especially in regions reliant on maritime routes for energy distribution. The economic significance of cabotage is underscored by its ability to enhance local economies and streamline energy supply chains.</span>
<br/><br/><span style='color: black;'>Cabotage laws often govern the movement of goods and resources within a country's territorial waters. These regulations can significantly impact shipping costs, market competition, and the overall efficiency of energy transport. Understanding the implications of cabotage for energy markets is essential for policymakers seeking to foster domestic industries while ensuring compliance with international trade agreements.</span>
<br/><br/><span style='color: black;'>Moreover, the economic benefits of cabotage can extend to job creation in maritime industries, providing employment opportunities in shipping, logistics, and related sectors. As global energy demands shift, the role of cabotage in facilitating sustainable transportation practices must be carefully assessed to ensure the continued viability of domestic shipping operations.</span>
<br/><br/><span style='color: black;'>References: International Maritime Organization (IMO), U.S. Coast Guard regulations.</span>"),
           "Associated gas" = HTML("<span style='color: black;'>Associated gas is natural gas that is found in conjunction with crude oil, often dissolved within the oil itself. Understanding the extraction processes and market dynamics of associated gas is crucial for optimizing the overall recovery of hydrocarbons from oil fields. Its value can significantly impact production economics.</span>
                           <br/><br/><span style='color: black;'>In the goods and market chain, associated gas can be utilized for power generation, heating, or as a feedstock for petrochemicals. Effective management of this resource allows oil producers to maximize revenue streams and minimize waste. The efficient extraction and use of associated gas can also contribute to environmental sustainability by reducing flaring practices.</span>
                           <br/><br/><span style='color: black;'>Economically, associated gas plays a critical role in enhancing the profitability of oil production. It can serve as an alternative energy source, helping to diversify energy portfolios and meet growing demand in domestic and industrial sectors. Properly addressing the extraction and utilization of associated gas is vital for energy firms aiming to maintain competitive advantages.</span>"),
           
           "Free associated gas" = HTML("<span style='color: black;'>Free associated gas is the portion of natural gas that exists in gaseous form above crude oil in reservoirs. This type of gas is typically easier to extract and can significantly enhance overall resource recovery from oil fields. Understanding the dynamics of free associated gas is essential for optimizing hydrocarbon production.</span>
                                 <br/><br/><span style='color: black;'>In the goods and market chain, free associated gas can be captured and sold as a standalone product, providing additional revenue for oil producers. Its extraction can also improve the economic viability of oil production by reducing the need for additional processing. By efficiently harnessing free associated gas, companies can maximize their resource utilization.</span>
                                 <br/><br/><span style='color: black;'>The economic implications of free associated gas are significant, particularly in regions where oil and gas production coexist. Its value as a natural resource can influence investment decisions, production strategies, and energy pricing. As energy markets evolve, the efficient extraction and commercialization of free associated gas become increasingly important for maintaining competitiveness.</span>"),
           
           "Associated gas in solution or dissolved" = HTML("<span style='color: black;'>Associated gas in solution, or dissolved gas, is the portion of natural gas that is contained within crude oil under reservoir conditions. Its extraction can enhance overall oil recovery and is often considered during the development of oil fields. Understanding its behavior and market value is crucial for optimizing production strategies.</span>
                                                <br/><br/><span style='color: black;'>In the goods and market chain, extracting dissolved gas can improve the energy yield from oil, making it a valuable byproduct. Companies must employ effective extraction methods to ensure maximum recovery of both oil and gas, thereby enhancing overall profitability. Efficient use of associated gas in solution supports the economics of oil extraction and processing.</span>
                                                <br/><br/><span style='color: black;'>The economic significance of associated gas in solution lies in its potential to enhance the profitability of oil fields. As energy demands grow, optimizing the extraction of this gas type becomes vital for energy companies. Its contribution to production levels can affect pricing and market dynamics, making it an essential consideration in energy production planning.</span>"),
           
           "Shale gas" = HTML("<span style='color: black;'>Shale gas is a form of natural gas that is found within shale formations, often requiring advanced extraction techniques such as hydraulic fracturing (fracking). The rise of shale gas production has transformed the energy landscape, providing an abundant and economically viable energy source. Understanding its extraction methods is key to optimizing production.</span>
                     <br/><br/><span style='color: black;'>In the goods and market chain, shale gas contributes to energy supply diversity and can serve as a cleaner alternative to coal and oil. Its increasing availability has influenced global energy prices and market strategies. By developing shale gas resources, companies can enhance their competitive positioning and meet rising energy demands.</span>
                     <br/><br/><span style='color: black;'>The economic importance of shale gas cannot be overstated, as it plays a significant role in energy security and independence for many countries. Organizations such as the International Energy Agency (IEA) and the U.S. Energy Information Administration (EIA) recognize its impact on energy policies and market dynamics. The ability to extract shale gas efficiently can lead to lower energy prices, reduced import dependency, and improved trade balances.</span>"),
           
           "Wet gas" = HTML("<span style='color: black;'>Wet gas contains a mixture of hydrocarbons, including ethane, propane, butane, and other heavier compounds. Its composition can vary significantly, affecting its economic value and applications. The extraction and processing of wet gas are vital for producing various energy products, including liquefied petroleum gas (LPG).</span>
                  <br/><br/><span style='color: black;'>In the goods and market chain, wet gas can be processed into several valuable products, impacting energy supply and consumption patterns. Its market demand is driven by industrial applications and the growing need for cleaner energy sources. Companies involved in wet gas production must implement effective processing techniques to capture its full economic potential.</span>
                  <br/><br/><span style='color: black;'>The economic significance of wet gas lies in its versatility as a feedstock for various petrochemical products and fuels. As markets evolve, wet gas can become increasingly important for meeting energy needs and addressing environmental concerns. Efficient management of wet gas resources can enhance energy security and contribute to economic growth.</span>"),
           
           "Liquefied petroleum gas (LPG)" = HTML("<span style='color: black;'>Liquefied petroleum gas (LPG) is a flammable mixture of propane and butane, produced during natural gas processing and petroleum refining. It serves as a valuable energy resource, widely used for heating, cooking, and as a vehicle fuel. Understanding its production and market dynamics is crucial for energy supply strategies.</span>
                                             <br/><br/><span style='color: black;'>In the goods and market chain, LPG provides a clean and efficient energy source for domestic and industrial applications. Its portability and ease of storage make it a preferred choice in areas lacking natural gas infrastructure. The increasing demand for LPG contributes to its economic significance in the energy market.</span>
                                             <br/><br/><span style='color: black;'>Economically, LPG is vital for enhancing energy security and meeting consumer needs. Its competitive pricing and versatility have made it a popular alternative to other fossil fuels. Organizations such as the World LPG Association (WLPGA) promote its benefits, emphasizing LPG's role in addressing energy challenges and contributing to sustainable development.</span>"),
           
           "Natural gas" = HTML("<span style='color: black;'>Natural gas is a gaseous mixture of hydrocarbons primarily composed of methane. It is found in reservoirs and serves as a crucial energy resource for electricity generation, heating, and industrial processes. Understanding its extraction, transportation, and market dynamics is vital for energy planning.</span>
                      <br/><br/><span style='color: black;'>In the goods and market chain, natural gas provides a flexible energy source that can be utilized across various sectors. Its ability to complement renewable energy sources makes it essential for transitioning to cleaner energy systems. Effective management of natural gas resources is critical for ensuring a stable energy supply and meeting market demands.</span>
                      <br/><br/><span style='color: black;'>The economic significance of natural gas lies in its role as a key player in energy policy and market dynamics. Its pricing is influenced by supply and demand factors, making it a pivotal resource for energy companies and governments alike. As the world shifts toward more sustainable energy solutions, natural gas will continue to be an important component of the global energy mix.</span>"),
           
           "LNG (Liquefied natural gas)" = HTML("<span style='color: black;'>Liquefied natural gas (LNG) is natural gas that has been cooled to a liquid state for ease of storage and transportation. LNG enables the shipping of natural gas to regions without pipeline infrastructure, expanding market access and enhancing energy security. Understanding LNG processing and market dynamics is crucial for energy firms.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, LNG facilitates the global trade of natural gas, enabling countries to diversify their energy sources and reduce dependence on domestic supplies. Its versatility makes it a valuable resource for meeting peak demand and providing backup power. Efficient management of LNG operations is essential for maximizing economic returns.</span>
    <br/><br/><span style='color: black;'>The economic importance of LNG is underscored by its role in global energy markets and trade routes. As LNG supply chains become more developed, they can lead to lower prices and improved market stability. The growth of LNG trade will significantly influence energy policy and investment decisions in the coming years.</span>"),
           
           "Non-associated gas" = HTML("<span style='color: black;'>Non-associated gas is natural gas that exists in reservoirs independently of crude oil. This type of gas is often found in deeper geological formations and requires specific exploration and extraction techniques. Understanding non-associated gas is vital for optimizing resource recovery and energy supply.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, non-associated gas can be a significant source of energy for power generation and industrial applications. Its extraction and processing contribute to energy diversification, reducing reliance on oil. Effective management of non-associated gas resources can enhance energy security and economic sustainability.</span>
    <br/><br/><span style='color: black;'>The economic significance of non-associated gas lies in its potential to maximize energy recovery and meet growing energy demands. As exploration technologies improve, non-associated gas can become increasingly vital for energy companies aiming to maintain competitiveness in the market. Its role in the energy landscape will continue to evolve as global consumption patterns change.</span>"),
           
           "Dry gas" = HTML("<span style='color: black;'>Dry gas refers to natural gas that has a minimal amount of heavy hydrocarbons and water vapor, making it highly pure. This purity enhances its market value and suitability for various industrial applications, including electricity generation and heating. Understanding dry gas production and market trends is essential for energy planning.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, dry gas is a preferred energy source due to its efficiency and lower emissions compared to other fossil fuels. Its demand is driven by the need for cleaner energy solutions in residential and industrial sectors. Companies must implement effective extraction methods to ensure a steady supply of dry gas and meet market expectations.</span>
    <br/><br/><span style='color: black;'>The economic importance of dry gas is reflected in its contribution to energy diversification and sustainability. Its increasing market demand can influence pricing strategies and investment decisions within the energy sector. As the world moves toward cleaner energy alternatives, dry gas will continue to play a significant role in shaping energy markets.</span>"),
           
           "API degrees" = HTML("<span style='color: black;'>API gravity is a measure of the density of crude oil and other petroleum liquids, expressed in degrees. This measurement is crucial for determining the quality of crude oil, influencing refining processes, and affecting pricing strategies in the market. Understanding API gravity is vital for energy producers and refiners alike.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, API gravity helps categorize crude oil quality, impacting its marketability and refining efficiency. Higher API gravity values typically indicate lighter, more valuable oils, while lower values suggest heavier, less desirable grades. The ability to accurately assess API gravity is essential for optimizing resource utilization in the oil industry.</span>
    <br/><br/><span style='color: black;'>The economic significance of API gravity lies in its influence on refining economics and oil market dynamics. Fluctuations in crude oil prices can be tied to changes in API gravity assessments, affecting supply and demand equations. As the global oil market continues to evolve, understanding API gravity will remain crucial for strategic decision-making in the energy sector.</span>"),
           
           "Primary energy" = HTML("<span style='color: black;'>Primary energy refers to energy in its natural form, including fossil fuels, solar, wind, and hydroelectric power. This form of energy is essential for powering economies and is the basis for energy consumption trends. Analyzing primary energy resources is crucial for informing energy policy and market strategies.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, primary energy is the starting point for energy production, driving various industrial processes and everyday consumption. Understanding the availability and distribution of primary energy sources helps ensure efficient energy supply and utilization. It also supports strategic planning for future energy needs and sustainability.</span>
    <br/><br/><span style='color: black;'>The economic importance of primary energy lies in its role as the foundation for energy generation and consumption. It shapes market dynamics, influences pricing structures, and affects investment decisions in the energy sector. As the global energy landscape shifts toward renewable sources, the assessment of primary energy resources will become increasingly critical.</span>"),
           
           "Secondary energy" = HTML("<span style='color: black;'>Secondary energy consists of products derived from primary energy sources, including electricity, gasoline, and refined fuels. This form of energy is crucial for modern economies, as it facilitates a wide range of industrial and consumer activities. Understanding secondary energy production and consumption patterns is essential for energy management.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, secondary energy represents the conversion of raw energy into usable forms, driving economic activity and enhancing quality of life. Analyzing the flow of secondary energy helps optimize energy efficiency and reduce waste, which is vital for sustainable energy practices. Companies must manage secondary energy production to meet market demands effectively.</span>
    <br/><br/><span style='color: black;'>The economic significance of secondary energy is tied to its role in powering industries, homes, and transportation systems. Fluctuations in secondary energy prices can influence consumer behavior and overall economic activity. As energy markets continue to evolve, understanding secondary energy dynamics will remain critical for maintaining stability and supporting growth.</span>"),
           
           "FPSO" = HTML("<span style='color: black;'>Floating Production Storage and Offloading (FPSO) units are vessels used for offshore oil and gas processing. These floating facilities allow for the extraction and storage of hydrocarbons in remote locations, reducing the need for extensive underwater pipelines. Understanding FPSO technology is essential for offshore production strategies.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, FPSOs play a significant role in enhancing the economic viability of offshore resources. By allowing production and storage close to extraction sites, FPSOs reduce transportation costs and logistical challenges. Their deployment can significantly improve operational efficiency and maximize recovery rates in offshore fields.</span>
    <br/><br/><span style='color: black;'>The economic importance of FPSOs is underscored by their ability to enable the development of previously inaccessible oil and gas resources. As global energy demands rise, the utilization of FPSOs can facilitate the efficient extraction of hydrocarbons, contributing to energy security and stability in the market.</span>"),
           
           "Hydrocarbons" = HTML("<span style='color: black;'>Hydrocarbons are organic compounds made up of hydrogen and carbon, serving as the foundational building blocks of fossil fuels. They are the primary sources of energy in the world, with applications ranging from electricity generation to transportation fuels. Understanding the behavior and market dynamics of hydrocarbons is crucial for energy producers.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, hydrocarbons are vital for a wide range of industrial applications, influencing manufacturing processes and consumer goods. Their availability and pricing can significantly impact economic performance across various sectors. Efficient management of hydrocarbon resources is essential for maximizing profitability and meeting market demands.</span>
    <br/><br/><span style='color: black;'>The economic significance of hydrocarbons lies in their role as the primary energy source for modern society. Fluctuations in hydrocarbon prices can affect inflation, investment decisions, and trade balances. As the global economy transitions towards more sustainable energy solutions, the management of hydrocarbon resources will remain a critical aspect of energy policy and economic planning.</span>"),
           
           "Oil pipeline" = HTML("<span style='color: black;'>Oil pipelines are specialized systems designed for transporting crude oil from production sites to refineries or distribution points. These pipelines are essential for the efficient movement of oil, representing a significant investment in energy infrastructure. Understanding oil pipeline operations is crucial for ensuring supply chain efficiency.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, oil pipelines facilitate the seamless flow of crude oil, enabling timely processing and delivery to markets. The reliability of these pipelines impacts overall energy supply and market stability, making them a critical component of the energy landscape. Companies must prioritize the maintenance and operation of oil pipelines to ensure uninterrupted service.</span>
    <br/><br/><span style='color: black;'>The economic importance of oil pipelines is reflected in their role in influencing transportation costs and regional energy security. Disruptions in pipeline operations can lead to price volatility and supply shortages, affecting both producers and consumers. As such, the development and management of oil pipeline infrastructure are essential for sustainable energy production and consumption.</span>"),
           
           "Petroleum" = HTML("<span style='color: black;'>Petroleum refers to crude oil and its derived products, which serve as a primary energy source worldwide. It encompasses a variety of hydrocarbons that are refined into fuels, lubricants, and other petrochemical products. Understanding petroleum markets is vital for industry participants and policymakers alike.</span>
    <br/><br/><span style='color: black;'>In the goods and market chain, petroleum products are integral to transportation, industry, and energy generation. The availability and pricing of petroleum directly impact global economies and trade. Effective management of petroleum resources is essential for meeting demand and optimizing production processes in the energy sector.</span>
    <br/><br/><span style='color: black;'>The economic significance of petroleum is underscored by its dominance in global energy markets. Fluctuations in oil prices can have widespread repercussions on inflation, employment, and international relations. As the energy landscape evolves, understanding petroleum dynamics will remain critical for maintaining market stability and addressing environmental concerns.</span>"),
           "Multipurpose pipeline" = HTML("<span style='color: black;'>Multipurpose pipelines are designed to transport various liquids and gases, including crude oil, natural gas, and refined products. Their versatility makes them a valuable asset in energy logistics, optimizing transportation efficiency and reducing costs. Understanding multipurpose pipeline operations is key for enhancing supply chain effectiveness.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, multipurpose pipelines streamline the movement of different energy resources, allowing companies to respond quickly to market changes. This adaptability enhances operational flexibility and can lead to cost savings in logistics. Efficient management of multipurpose pipelines is essential for maximizing economic returns.</span>
<br/><br/><span style='color: black;'>The economic significance of multipurpose pipelines lies in their role in enhancing energy distribution and market competitiveness. By enabling the simultaneous transportation of multiple products, they can improve supply chain efficiency and contribute to overall energy security. As demand for diverse energy resources increases, the importance of multipurpose pipelines will continue to grow.</span>"),
           
           "Development wells" = HTML("<span style='color: black;'>Development wells are drilled to extract oil or gas after a field has been identified. Their primary purpose is to enhance resource recovery and contribute to the economic viability of energy projects. Understanding development well operations is critical for effective resource management.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, development wells are integral to bringing new energy resources to market, influencing production rates and overall supply. The efficiency of development well drilling and completion affects project economics and can determine the success of energy investments. Companies must focus on optimizing development well performance to maximize returns.</span>
<br/><br/><span style='color: black;'>The economic importance of development wells lies in their capacity to unlock previously untapped resources, boosting production and supply. As global energy demands grow, the successful operation of development wells will be crucial for maintaining competitive advantage in the market and ensuring energy security.</span>"),
           
           "Oil well" = HTML("<span style='color: black;'>Oil wells are drilled to explore and extract hydrocarbons from geological formations. These wells are essential for assessing the potential of oil fields and determining extraction methods. Understanding oil well technology is vital for effective resource recovery.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, oil wells play a crucial role in establishing energy supply, influencing production levels and market pricing. The success of oil well operations directly impacts energy availability and economic stability. Companies must continuously innovate drilling techniques to enhance oil well efficiency and productivity.</span>
<br/><br/><span style='color: black;'>The economic significance of oil wells lies in their potential to drive energy production and supply. Successful oil well development can lead to increased revenues, investment opportunities, and job creation. As the energy landscape evolves, the strategic management of oil wells will remain essential for sustaining economic growth and energy security.</span>"),
           
           "Conventional resources" = HTML("<span style='color: black;'>Conventional resources are hydrocarbons typically found in porous rocks that allow for straightforward extraction. These resources have well-established extraction methods and significant historical production. Understanding conventional resources is key for energy firms to optimize their portfolios.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, conventional resources contribute significantly to global energy supply, influencing market pricing and availability. Their predictability in production rates provides stability to energy markets, enabling companies to plan and forecast effectively. Efficient management of conventional resources is essential for meeting energy demands sustainably.</span>
<br/><br/><span style='color: black;'>The economic importance of conventional resources is evident in their longstanding role in fueling economies and shaping energy policies. Fluctuations in conventional resource production can impact global prices and supply chains, making them a critical component of energy strategy. As the world transitions to alternative energy sources, understanding conventional resources will remain vital for energy firms.</span>"),
           
           "Unconventional resources" = HTML("<span style='color: black;'>Unconventional resources include hydrocarbons that require advanced extraction techniques, such as shale oil and gas. Their extraction has gained prominence due to technological advancements and growing energy demands. Understanding unconventional resources is essential for diversifying energy portfolios.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, unconventional resources play a crucial role in meeting energy needs, especially in regions with declining conventional reserves. Their ability to provide alternative energy sources contributes to energy security and market stability. Companies investing in unconventional resources must adopt innovative strategies to enhance recovery and reduce costs.</span>
<br/><br/><span style='color: black;'>The economic significance of unconventional resources lies in their potential to reshape global energy dynamics. As traditional resources become depleted, unconventional sources can help maintain energy supply and influence pricing structures. Their development is critical for sustaining economic growth in an evolving energy landscape.</span>"),
           
           "Refinery" = HTML("<span style='color: black;'>Refineries are facilities that process crude oil into various petroleum products, including gasoline, diesel, and heating oil. They play a vital role in the energy supply chain, converting raw materials into usable fuels. Understanding refinery operations is crucial for optimizing production efficiency.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, refineries transform crude oil into a range of products, influencing market availability and pricing. The efficiency of refining processes impacts overall supply chain effectiveness, affecting consumer prices and energy costs. Companies must prioritize refining optimization to ensure competitive pricing in the market.</span>
<br/><br/><span style='color: black;'>The economic importance of refineries is underscored by their contribution to energy security and market stability. Fluctuations in refinery capacity can lead to price volatility and affect overall energy availability. As global energy demands continue to rise, efficient refinery operations will remain essential for sustaining economic growth and meeting consumer needs.</span>"),
           
           "Refining" = HTML("<span style='color: black;'>Refining is the process of converting crude oil into usable petroleum products, including fuels and chemicals. This process is essential for meeting the energy needs of modern economies and ensuring the availability of various energy resources. Understanding refining techniques is vital for optimizing production and minimizing costs.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, refining is a critical step in transforming raw hydrocarbons into valuable products, influencing market pricing and supply stability. The efficiency of refining operations can significantly affect consumer prices and the profitability of energy companies. Strategic investment in refining technologies can enhance competitiveness in the energy sector.</span>
<br/><br/><span style='color: black;'>The economic significance of refining lies in its ability to support energy security and fuel supply. As the global energy landscape evolves, innovations in refining processes will play a crucial role in meeting future energy demands and ensuring sustainable production practices.</span>"),
           
           "Pipe" = HTML("<span style='color: black;'>Pipes are crucial components used to transport liquids and gases in the energy sector. They enable the efficient movement of resources from extraction points to processing facilities and distribution centers. Understanding pipe materials and construction methods is essential for ensuring reliable operations.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, pipes facilitate the transport of energy resources, influencing supply chain efficiency and reducing costs. The design and maintenance of piping systems are vital for minimizing operational disruptions and ensuring timely deliveries. Companies must prioritize effective pipe management to enhance logistical performance.</span>
<br/><br/><span style='color: black;'>The economic importance of pipes is reflected in their role in supporting energy infrastructure and market dynamics. Disruptions in piping systems can lead to significant economic losses and affect energy availability. As such, the development and maintenance of robust piping networks are critical for sustaining economic growth and energy security.</span>"),
           
           "Taking" = HTML("<span style='color: black;'>Taking, in the context of the energy sector, refers to the extraction of hydrocarbons from reservoirs. This process is essential for enabling energy production and ensuring supply availability. Understanding the techniques and technologies involved in taking is vital for optimizing resource recovery.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, taking operations directly influence the supply of energy resources, impacting market pricing and availability. Efficient taking methods are crucial for maximizing production rates and minimizing costs. Companies must continuously innovate extraction techniques to enhance overall operational efficiency.</span>
<br/><br/><span style='color: black;'>The economic significance of taking is underscored by its role in driving energy production and meeting global energy demands. As the energy landscape evolves, the successful management of taking operations will remain essential for ensuring economic stability and security in energy supply.</span>"),
           
           "Reserve" = HTML("<span style='color: black;'>Reserves are the feasible portion of the total volume of hydrocarbons that can be recovered from the rocks in the subsurface. This definition encompasses all types of hydrocarbons that have been discovered and can potentially be extracted. Understanding reserves is crucial for energy companies as they dictate the available resources that can be economically exploited.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, reserves directly impact production decisions and market supply. Companies use reserve estimates to plan exploration, drilling, and extraction activities. The certainty and volume of reserves influence investment strategies and can significantly affect stock prices and investor confidence in energy firms.</span>
<br/><br/><span style='color: black;'>The economic importance of reserves lies in their ability to support energy production and influence market dynamics. Fluctuations in reserve levels can lead to changes in supply, affecting prices and energy security. As demand for energy continues to grow, understanding and managing reserves will be essential for sustaining economic growth and ensuring energy stability.</span>"),
           
           "Proven reserves (1P)" = HTML("<span style='color: black;'>Proven reserves (1P) refer to quantities of hydrocarbons that are confirmed to be recoverable under current economic and operational conditions. These reserves are critical for assessing the viability of energy projects and investment decisions. Understanding 1P reserves is essential for effective resource management.</span>
<br/><br/><span style='color: black;'>In the goods and market chain, proven reserves provide a reliable basis for production planning and market forecasting. Their availability influences pricing and investment in exploration and production activities. Energy companies must prioritize the accurate assessment of proven reserves to enhance operational efficiency and profitability.</span>
<br/><br/><span style='color: black;'>The economic significance of proven reserves is evident in their role in ensuring energy supply and market stability. Changes in 1P reserve levels can impact energy availability and affect global pricing structures. As the energy landscape evolves, effective management of proven reserves will remain critical for sustaining economic growth and energy security.</span>"),
           
           "Probable reserves" = HTML("<span style='color: black;'>Probable reserves refer to unproven hydrocarbons that, based on geological and engineering data analysis, have a high likelihood of being recoverable. These reserves are estimated to have a 50% probability of success in recovery, indicating that they are more likely to be successfully extracted than not. The volume of probable reserves adds to the total of proven reserves, contributing to the overall resource potential.</span>
                             <br/><br/><span style='color: black;'>In the goods and market chain, probable reserves are essential for risk assessment and strategic planning. Companies often include probable reserves in their forecasts to demonstrate future growth potential and attract investment. The ability to convert probable reserves into proven reserves through successful exploration and development is critical for enhancing resource portfolios.</span>
                             <br/><br/><span style='color: black;'>Economically, probable reserves add a layer of potential that can impact market valuations and investor perceptions. While they carry more uncertainty than proven reserves, successful recovery can lead to significant revenue generation and enhance energy supply. As the industry adapts to changing market conditions, managing probable reserves effectively will be essential for achieving long-term sustainability and growth.</span>"),
           
           "Possible reserves" = HTML("<span style='color: black;'>Possible reserves are volumes of hydrocarbons whose commercial recovery is less feasible than that of probable reserves, based on geological and engineering information. These reserves are estimated to have only a 10% probability of success in recovery. Possible reserves are often considered in the context of total reserve estimates, representing the upper limit of resource potential.</span>
                             <br/><br/><span style='color: black;'>In the goods and market chain, possible reserves provide insight into long-term resource availability. While they are less likely to be recovered, they can influence strategic planning and investment decisions, particularly for companies seeking to diversify their energy portfolios. Understanding possible reserves helps firms prepare for future market changes and potential resource developments.</span>
                             <br/><br/><span style='color: black;'>The economic significance of possible reserves lies in their role in shaping expectations about future energy supply. While they may not contribute immediately to production, their existence can affect market perceptions and pricing dynamics. As the industry transitions to more sustainable practices, evaluating the potential of possible reserves will be critical for long-term resource planning and economic resilience.</span>"),
           
           "Storage and Distribution Terminal (TAR)" = HTML("<span style='color: black;'>Storage and Distribution Terminals (TAR) are facilities designed for the receipt, storage, delivery, and distribution of petroleum products. These terminals typically serve a specific geographic area but can also support broader regions depending on their capacity. Understanding TAR operations is crucial for ensuring efficient logistics and supply chain management.</span>
                                                <br/><br/><span style='color: black;'>In the goods and market chain, TAR facilities are vital for maintaining the flow of petroleum products from producers to consumers. They play a key role in managing inventory levels, ensuring product availability, and stabilizing market prices. Effective operation of TARs can significantly influence transportation costs and distribution efficiency within the energy sector.</span>
                                                <br/><br/><span style='color: black;'>The economic importance of TARs is reflected in their ability to enhance energy security and market competitiveness. Fluctuations in terminal operations can impact supply availability and pricing stability. As energy demands evolve, the strategic management of TAR facilities will be essential for supporting economic growth and meeting consumer needs in a dynamic market.</span>")
           
    )      
  })
  
  output$definicionTecnica <- renderUI({
    switch(input$selectTecnica,
           "Hydraulic fracturing" = HTML("<span style='color: black;'>Hydraulic fracking is a production process primarily associated with extracting shale oil and gas. This technique involves drilling wells to depths of 2,000 to 2,500 meters, where an electric discharge expands the rock containing hydrocarbons, significantly increasing its permeability. A special solution is then injected to keep the channels open, allowing hydrocarbons to flow to the surface for production. This method has transformed the energy landscape, enabling countries to access previously untapped resources and altering global oil supply dynamics.</span>
                                     <br/><span style='color: black;'>The importance of hydraulic fracking in the energy market cannot be overstated, as it has led to a significant increase in domestic oil and gas production in countries like the United States. This shift has implications for energy independence, pricing stability, and geopolitical dynamics, fostering a more competitive market. By enhancing resource recovery, fracking contributes to supply security and has revitalized regions dependent on energy production (IEA, 2021).</span>
                                     <br/><span style='color: black;'>Economically, hydraulic fracking has had a profound impact, driving job creation and stimulating local economies. However, it has also raised environmental concerns, prompting discussions about sustainable practices and regulatory frameworks. Balancing the economic benefits with environmental protection remains a challenge for policymakers and industry leaders alike (EPA, 2020).</span>"),
           
           "Hydrodesulfurization" = HTML("<span style='color: black;'>Hydrodesulfurization (HDS) is a refining process that removes sulfur from petroleum products, converting it into hydrogen sulfide gas, which can be easily separated and processed into elemental sulfur. This technique is essential for producing cleaner fuels that comply with stringent environmental regulations. The successful implementation of HDS technology has enabled refiners to enhance product quality while meeting regulatory standards (API, 2019).</span>
                                 <br/><span style='color: black;'>In the context of the energy market, hydrodesulfurization is crucial for maintaining competitiveness and market access, especially in regions with strict emissions limits. By ensuring compliance, refiners can protect their market share and contribute to improved air quality. The HDS process represents a significant advancement in refining technology, facilitating the transition to cleaner energy sources (OECD, 2021).</span>
                                 <br/><span style='color: black;'>Economically, the ability to produce low-sulfur fuels can enhance profitability for refiners, as there is a growing demand for cleaner energy solutions. As markets evolve and regulatory landscapes change, the role of hydrodesulfurization will remain critical for ensuring that the oil and gas industry adapts to new environmental standards while sustaining economic growth (IRENA, 2020).</span>"),
           
           "Seismic lifting" = HTML("<span style='color: black;'>Seismic surveying is a geophysical prospecting method aimed at determining subsurface geology by measuring physical properties such as magnetism, gravity, thermal, electrical, and elastic properties. This technique plays a pivotal role in the exploration phase of oil and gas production, allowing companies to map potential reserves and reduce exploration risks (Schlumberger, 2021).</span>
                                 <br/><span style='color: black;'>In the energy market, seismic surveys enhance decision-making processes by providing critical data that informs investment strategies. By accurately assessing geological formations, companies can optimize their exploration efforts, minimizing costs while maximizing resource recovery. The integration of advanced seismic technologies has improved the efficiency of oil and gas investments (Bourgoyne et al., 2019).</span>
                                 <br/><span style='color: black;'>Economically, seismic surveying reduces the uncertainty associated with exploration activities, leading to better allocation of resources and improved project viability. This efficiency not only benefits companies but also contributes to overall energy supply security and price stability in the market (EIA, 2021).</span>"),
           
           "Spot market" = HTML("<span style='color: black;'>The spot market is an international platform where crude oil and its derivatives are sold for immediate delivery at the prevailing spot price. This market plays a crucial role in price discovery, influencing long-term contracts and hedging strategies. Its ability to provide liquidity is essential for maintaining stability in the oil and gas sector, allowing traders and producers to respond swiftly to market fluctuations (IEA, 2021).</span>
                      <br/><span style='color: black;'>In the energy market, the spot market facilitates the rapid exchange of crude oil, enabling producers and consumers to adjust their supply and demand dynamics efficiently. It serves as a benchmark for pricing oil, affecting futures markets and long-term contract negotiations. The liquidity provided by the spot market is vital for participants looking to manage risks associated with price volatility (EIA, 2021).</span>
                      <br/><span style='color: black;'>Economically, the spot market impacts oil prices on a global scale, influencing national economies and energy policies. Fluctuations in spot prices can affect revenue streams for oil-producing countries and drive changes in consumer behavior. As the market evolves, understanding the dynamics of the spot market will remain critical for stakeholders in the oil and gas industry (OECD, 2021).</span>"),
           
           "Permeability" = HTML("<span style='color: black;'>Permeability is a critical characteristic of reservoir rock, defining the capacity for fluid movement through interconnected pores. Understanding permeability is vital for effective reservoir management, as it impacts the economic viability of oil extraction projects. Higher permeability generally leads to more efficient fluid flow and enhanced recovery rates, making it a key factor in resource development (Schlumberger, 2021).</span>
                       <br/><span style='color: black;'>In the context of the energy market, permeability directly affects the efficiency of oil and gas production. Companies that accurately assess and manage permeability can optimize recovery techniques, leading to improved production rates and reduced costs. The interplay between permeability and recovery methods is essential for maximizing resource utilization in the producer chain (API, 2019).</span>
                       <br/><span style='color: black;'>From an economic standpoint, understanding permeability can significantly influence investment decisions in oil exploration and production. The ability to predict fluid movement through reservoir rocks can lead to better forecasting of production outcomes, enhancing project feasibility. As the industry seeks to optimize resource extraction, managing permeability will be crucial for achieving sustainable economic growth (IRENA, 2020).</span>"),
           
           "Porosity" = HTML("<span style='color: black;'>Porosity is defined as the ratio of the volume of pores in a rock to its total volume, serving as a critical measure of the rock's storage capacity for hydrocarbons. High porosity is essential for economic hydrocarbon production, indicating the potential for significant resource storage and extraction capabilities within a reservoir (Bourgoyne et al., 2019).</span>
                   <br/><span style='color: black;'>In the energy market, porosity directly influences the exploration and production strategies of oil and gas companies. By assessing porosity, companies can identify promising reservoirs and optimize extraction techniques, enhancing recovery efficiency. The value of porosity in reservoir evaluation underscores its significance in the energy producer chain (EIA, 2021).</span>
                   <br/><span style='color: black;'>Economically, high porosity can lead to increased profitability for producers by allowing for greater volumes of hydrocarbons to be extracted. The relationship between porosity and production rates also impacts market supply, influencing pricing and investment decisions in the energy sector. Understanding porosity is essential for stakeholders aiming to maximize returns on oil and gas investments (OECD, 2021).</span>"),
           
           "Enhanced recovery" = HTML("<span style='color: black;'>Enhanced oil recovery (EOR) refers to techniques used to extract additional oil after primary recovery, employing methods such as water injection or gas injection to alter the natural forces within the reservoir. EOR techniques are critical for maximizing resource extraction, especially in mature fields where conventional recovery methods yield diminishing returns (API, 2019).</span>
                              <br/><span style='color: black;'>In the context of the energy market, EOR represents an essential strategy for extending the productive life of oil fields, thereby ensuring sustained supply in the face of declining production rates. By implementing EOR techniques, companies can significantly enhance recovery factors, improving their overall production efficiency and resource utilization (IEA, 2021).</span>
                              <br/><span style='color: black;'>Economically, enhanced oil recovery can transform the viability of aging fields, providing a renewed source of revenue and contributing to energy security. The ability to recover additional oil translates to improved profitability and can stimulate investments in technology and infrastructure. As global demand for energy grows, EOR will play a crucial role in meeting market needs while promoting sustainable practices in resource management (EIA, 2021).</span>"),
           
           "Primary recovery" = HTML("<span style='color: black;'>Primary recovery is the initial phase of oil extraction, utilizing only the natural energy available within the reservoir to move fluids to the wells. This method typically yields a modest percentage of the oil in place, necessitating the use of secondary and enhanced recovery methods to improve overall extraction rates (Bourgoyne et al., 2019).</span>
                              <br/><span style='color: black;'>In the energy market, understanding primary recovery is essential for evaluating the economic potential of oil fields. This phase sets the foundation for subsequent recovery techniques, influencing investment strategies and resource allocation within the producer chain. As companies seek to maximize extraction efficiencies, primary recovery remains a fundamental aspect of the overall production process (EIA, 2021).</span>
                              <br/><span style='color: black;'>Economically, primary recovery affects the return on investment for oil projects, with a direct impact on profitability. While primary methods may yield limited production, they are critical for establishing initial output levels and determining the feasibility of further investments in secondary and enhanced recovery techniques. As the industry evolves, optimizing primary recovery will be vital for achieving sustainable growth in oil production (OECD, 2021).</span>"),
           
           "Secondary recovery" = HTML("<span style='color: black;'>Secondary recovery refers to techniques employed to extract additional oil after the primary recovery phase. This often involves methods such as water or gas injection to help maintain reservoir pressure, which enhances the overall production rates. By improving recovery efficiency, secondary methods are vital for maximizing the return on capital invested in extraction projects (API, 2019).</span>
                               <br/><span style='color: black;'>In the energy market, secondary recovery plays a crucial role in optimizing resource utilization and ensuring the sustainability of oil fields. These techniques enable operators to capture more hydrocarbons, significantly contributing to the overall supply of oil and influencing market dynamics. As production technologies evolve, the integration of secondary recovery methods will remain essential for enhancing output and reducing operational costs (EIA, 2021).</span>
                               <br/><span style='color: black;'>Economically, secondary recovery can transform the profitability of oil fields by increasing extraction volumes, thereby improving cash flow and project feasibility. The ability to implement effective secondary recovery techniques allows companies to extend the productive life of fields and achieve higher returns on investment. As global energy demands rise, the importance of secondary recovery will continue to grow in the quest for energy security and sustainability (OECD, 2021).</span>"),
           
           "Upstream" = HTML("<span style='color: black;'>The upstream phase of the hydrocarbon chain encompasses exploration and production activities for oil and gas. Upstream operations are critical for meeting global energy demands, as they form the foundation of the oil and gas industry. Investments in upstream activities significantly influence market dynamics and price stability, shaping the future of energy supply (Bourgoyne et al., 2019).</span>
                  <br/><span style='color: black;'>In the energy market, upstream activities are essential for identifying new reserves and ensuring the continuity of supply. Effective exploration and production strategies not only enhance resource availability but also drive technological innovation and operational efficiencies. As the industry faces challenges related to resource depletion and environmental concerns, the focus on upstream operations will be crucial for sustainable growth (IEA, 2021).</span>
                  <br/><span style='color: black;'>Economically, the upstream sector has a direct impact on national revenues for oil-producing countries, influencing government budgets and economic policies. Fluctuations in oil prices can significantly affect investment flows in upstream activities, shaping the overall health of the energy sector. As the global landscape evolves, understanding the dynamics of upstream operations will be vital for stakeholders aiming to navigate market challenges and opportunities (EIA, 2021).</span>"),
           
           "Midstream" = HTML("<span style='color: black;'>Midstream refers to the logistics and transportation activities associated with crude oil, unprocessed gas, and refined products. This phase can be divided into upper midstream, which focuses on the logistics and transportation of crude oil and unprocessed gas, and lower midstream, which pertains to refined products. Efficient midstream operations are crucial for maintaining supply chain integrity in the oil and gas industry (API, 2019).</span>
                  <br/><span style='color: black;'>In the energy market, midstream activities play a vital role in ensuring that hydrocarbons are transported safely and efficiently from production sites to refineries and consumers. These operations are essential for balancing supply and demand dynamics, influencing price stability and market accessibility. As the industry evolves, the optimization of midstream processes will remain a priority for enhancing operational efficiencies and reducing costs (EIA, 2021).</span>
                  <br/><span style='color: black;'>Economically, midstream operations significantly affect the overall economics of energy markets. The costs associated with transportation and logistics can influence the final price of energy products, impacting profitability across the supply chain. Understanding the intricacies of midstream operations will be essential for stakeholders looking to navigate market challenges and leverage opportunities for growth (OECD, 2021).</span>"),
           
           "Downstream" = HTML("<span style='color: black;'>The downstream phase encompasses the refining of crude oil and the processing of natural gas, along with the marketing of petroleum and petrochemicals. This sector is pivotal in converting raw hydrocarbons into valuable products for consumers and industries. The profitability of downstream operations is heavily influenced by crude oil prices, refining capacities, and consumer demand for refined products (Bourgoyne et al., 2019).</span>
                    <br/><span style='color: black;'>In the energy market, the downstream sector serves as the link between production and consumption, playing a key role in delivering energy products to end-users. Effective management of downstream operations can enhance market responsiveness, allowing companies to adapt to changing consumer preferences and regulatory environments. As the industry faces increasing competition, optimizing downstream activities will be vital for maintaining market share and profitability (IEA, 2021).</span>
                    <br/><span style='color: black;'>Economically, the downstream sector contributes significantly to job creation and economic development, supporting a wide range of ancillary industries. The ability to refine and market petroleum products effectively can drive national revenues and stimulate economic growth. As global energy demands evolve, the downstream sector will remain critical for ensuring sustainable energy solutions and fostering economic resilience (EIA, 2021).</span>")
    )
  })
  
  
  output$definicionOrganismo <- renderUI({
    switch(input$selectOrganismo,
           "Operator" = HTML("<span style='color: black;'>Oil companies that participate in the exploration and production of hydrocarbons play a vital role in driving technological advancements. These operators invest heavily in innovation, which is essential for optimizing extraction techniques and reducing operational costs in the energy market.</span>
                            <br/><br/><span style='color: black;'>Their presence in the global energy market ensures stable supplies of oil and gas, which are crucial for maintaining energy security and price stability. Efficient extraction processes managed by operators directly impact the overall supply chain and market trends.</span>
                            <br/><br/><span style='color: black;'>From a social perspective, these operators contribute to economic development by generating jobs, infrastructure, and technological skills in the regions where they operate. This creates long-term benefits for communities and supports national economic growth.</span>"),
           
           "Owner" = HTML("<span style='color: black;'>In most countries, hydrocarbons are owned by the state, ensuring that these natural resources benefit the entire population. In Mexico, ownership of hydrocarbons belongs to the Nation, which means future generations hold a stake in these valuable assets.</span>
                         <br/><br/><span style='color: black;'>This ownership structure allows the government to regulate extraction and ensure that national revenues from oil and gas are maximized. Proper governance ensures that profits from hydrocarbons are reinvested in public infrastructure and social programs.</span>
                         <br/><br/><span style='color: black;'>The social welfare impact is significant, as the wealth generated from these resources can be directed towards healthcare, education, and poverty reduction, ensuring that the benefits reach all citizens.</span>"),
           
           "State" = HTML("<span style='color: black;'>The State, as the owner of hydrocarbons, is responsible for managing these resources to maximize economic value. This role includes setting policies that govern extraction, balancing the interests of the nation with those of international markets.</span>
                         <br/><br/><span style='color: black;'>Effective management by the State ensures that oil rents contribute to sustainable economic growth, helping to fund development projects and reduce dependence on external resources. Strategic state policies also help stabilize the energy market and attract foreign investment.</span>
                         <br/><br/><span style='color: black;'>On a societal level, the State’s control over hydrocarbons allows for the equitable distribution of oil revenues, which can be used to enhance public services and improve the quality of life for its citizens.</span>"),
           
           "ANH" = HTML("<span style='color: black;'>The National Hydrocarbons Agency (Colombia) is responsible for the oversight and management of Colombia’s hydrocarbon resources. It ensures that exploration and production activities adhere to national regulations and environmental standards, promoting sustainable development.</span>
              <br/><br/><span style='color: black;'>The agency plays a key role in attracting foreign investment, creating a stable and competitive environment for both local and international players in the energy sector. By promoting transparency and competition, it helps to ensure the efficient use of the country's resources.</span>
              <br/><br/><span style='color: black;'>The ANH’s effective management of hydrocarbon resources has a direct impact on the nation's social welfare by generating revenues that support public spending on infrastructure, healthcare, and education, benefiting the entire population.</span>"),
           
           "ANP" = HTML("<span style='color: black;'>The National Petroleum Agency (Brazil) is tasked with regulating the oil and gas sector in Brazil. Its primary function is to create a framework that ensures efficient markets, encourages innovation, and guarantees the sustainable development of the country’s oil resources.</span>
              <br/><br/><span style='color: black;'>By enforcing regulations and maintaining transparency, the ANP helps shape investment decisions that contribute to the country’s energy security. Its regulatory measures are crucial in balancing Brazil's growing demand for energy with the need to protect its natural environment.</span>
              <br/><br/><span style='color: black;'>The ANP’s role contributes significantly to social welfare by ensuring that the revenues generated from oil and gas activities are reinvested in the economy, promoting job creation, infrastructure development, and social programs.</span>"),
           
           "API" = HTML("<span style='color: black;'>The American Petroleum Institute (API) is a trade association representing the U.S. oil and natural gas industry. It plays a significant role in shaping the industry's future by lobbying for policies that promote growth, regulatory efficiency, and technological advancement.</span>
              <br/><br/><span style='color: black;'>The API’s influence on energy policy has widespread implications for the U.S. energy market, affecting production levels, consumer prices, and international trade. Its efforts ensure that the industry remains competitive and adaptive to global market changes.</span>
              <br/><br/><span style='color: black;'>On a broader scale, the API’s work impacts social welfare by advocating for policies that can lead to energy independence, job creation, and stable energy prices, ultimately benefiting consumers and the U.S. economy.</span>"),
           
           "BP" = HTML("<span style='color: black;'>British Petroleum (BP) is a major global player in the oil and gas industry, with operations spanning multiple continents. The company is involved in all aspects of the energy supply chain, from exploration and production to refining and distribution.</span>
              <br/><br/><span style='color: black;'>BP’s strategic investments in energy projects influence global energy prices and policies. The company's efforts in renewable energy also demonstrate its commitment to transitioning towards a more sustainable energy future, impacting global markets and policy frameworks.</span>
              <br/><br/><span style='color: black;'>BP’s operations have a significant social impact, as the company generates employment and contributes to local economies. Additionally, its environmental initiatives, aimed at reducing carbon emissions, are part of broader efforts to address climate change and promote global energy sustainability.</span>"),
           
           "CFE" = HTML("<span style='color: black;'>The Federal Electricity Commission (CFE) is Mexico’s state-owned electricity utility. It plays a crucial role in the nation’s energy sector by managing electricity generation, transmission, and distribution across the country.</span>
              <br/><br/><span style='color: black;'>CFE’s operations are vital for ensuring a stable and reliable electricity supply, which is essential for economic growth and industrial competitiveness. Its efforts to expand and modernize the electrical grid support national development objectives.</span>
              <br/><br/><span style='color: black;'>The social welfare implications of the CFE’s work are profound, as access to affordable and reliable electricity is a key driver of improved living standards. The CFE also promotes the integration of renewable energy, contributing to Mexico’s environmental sustainability goals.</span>"),
           
           "CNH" = HTML("<span style='color: black;'>The National Hydrocarbons Commission (CNH) in Mexico is the regulatory authority responsible for overseeing the exploration and production of hydrocarbons. Its primary role is to ensure compliance with laws and regulations, promoting responsible and sustainable resource management.</span>
              <br/><br/><span style='color: black;'>The CNH plays a pivotal role in attracting investments to the energy sector by providing a transparent and competitive regulatory framework. This has helped foster confidence among both national and international investors in Mexico’s oil and gas industries.</span>
              <br/><br/><span style='color: black;'>From a social welfare perspective, the CNH’s effective regulation ensures that hydrocarbon resources are developed in a way that maximizes national revenues, contributing to public welfare programs and infrastructure development.</span>"),
           
           "CNPC" = HTML("<span style='color: black;'>The China National Petroleum Corporation (CNPC) is one of the largest oil and gas companies globally. It plays a crucial role in China’s energy strategy, ensuring the country's energy security through extensive exploration, production, and refining operations both domestically and internationally.</span>
               <br/><br/><span style='color: black;'>As a state-owned entity, CNPC’s investment and production decisions have significant global repercussions, influencing oil prices and affecting the geopolitical dynamics of energy supply. Its operations are critical in shaping China’s role in the global energy market.</span>
               <br/><br/><span style='color: black;'>The company’s impact on social welfare extends beyond China, as its energy projects often contribute to economic development in other countries through job creation, infrastructure investment, and the supply of affordable energy resources.</span>"),
           
           "CRE" = HTML("<span style='color: black;'>The Energy Regulatory Commission (CRE) is the regulatory authority overseeing the electricity and natural gas markets in Mexico. It ensures competitive markets, fair pricing, and the protection of consumer rights, while promoting the sustainable use of energy resources.</span>
              <br/><br/><span style='color: black;'>Through its regulations, the CRE helps create a stable environment for investments in the energy sector. This is particularly important for advancing Mexico’s renewable energy goals and securing long-term energy security for the country.</span>
              <br/><br/><span style='color: black;'>The CRE’s efforts to promote efficiency and fairness in energy markets have direct social benefits, ensuring access to reliable and affordable energy for all citizens, while also fostering economic growth and environmental sustainability.</span>"),
           
           "CUPET" = HTML("<span style='color: black;'>Cuban Oil Union (CUPET) is the state-owned oil company responsible for the exploration, production, refining, and distribution of hydrocarbons in Cuba. The company is vital for meeting Cuba’s energy needs and ensuring economic stability amid challenging international conditions.</span>
               <br/><br/><span style='color: black;'>CUPET’s role extends beyond energy supply, as it contributes significantly to Cuba’s economy by generating employment and providing essential resources for national development. Its ability to secure energy resources has broad social implications for the country's welfare.</span>
               <br/><br/><span style='color: black;'>By managing Cuba’s limited energy resources, CUPET also plays a role in addressing energy security challenges. The company’s focus on efficiency and self-reliance has helped mitigate the impact of external economic pressures on the island nation.</span>"),
           
           "DNP" = HTML("<span style='color: black;'>The Norwegian Petroleum Directorate (DNP) is tasked with managing Norway’s petroleum resources, ensuring that they are used efficiently and responsibly. Its policies are aimed at promoting long-term sustainability and maximizing the value of Norway’s oil and gas assets.</span>
              <br/><br/><span style='color: black;'>The DNP’s management has positioned Norway as a global leader in the responsible development of oil resources, ensuring that petroleum revenues contribute to national prosperity and social welfare through investments in education, infrastructure, and social services.</span>
              <br/><br/><span style='color: black;'>Norway’s success in resource management through the DNP has set a benchmark for other nations, demonstrating how prudent policies can ensure economic stability, social welfare, and environmental protection.</span>"),
           
           "Ecopetrol" = HTML("<span style='color: black;'>Ecopetrol, the state-owned oil company of Colombia, is one of the most important drivers of the national economy. Its activities, from exploration to refining, contribute significantly to the country's revenues and economic growth.</span>
                   <br/><br/><span style='color: black;'>The company’s investments in innovation and technology reflect its commitment to balancing economic development with environmental stewardship. This has allowed Ecopetrol to continue being a key player in global energy markets while also addressing sustainability challenges.</span>
                   <br/><br/><span style='color: black;'>Ecopetrol’s contributions to the economy have direct social welfare implications, funding critical infrastructure, healthcare, and education programs that benefit Colombia’s population, particularly in areas where oil activities take place.</span>"),
           
           "EIA" = HTML("<span style='color: black;'>The U.S. Energy Information Administration (EIA) is a government agency that provides essential data, statistics, and analysis on energy production, consumption, and prices. Its comprehensive reports are used by policymakers, investors, and industry stakeholders to make informed decisions and shape energy policies.</span>
              <br/><br/><span style='color: black;'>By offering clear insights into energy market trends, the EIA plays a critical role in fostering transparency and stability in the energy sector. Its data helps in forecasting energy supply and demand, which is crucial for managing resources and planning infrastructure development.</span>
              <br/><br/><span style='color: black;'>The EIA’s work supports social welfare by ensuring that energy policies are grounded in accurate data, enabling governments to implement strategies that secure affordable energy for consumers and promote sustainable economic growth.</span>"),
           
           "NOEC" = HTML("<span style='color: black;'>The North Korean Oil Exploration Corporation (NOEC) is involved in oil exploration efforts within North Korea. Despite the country's potential hydrocarbon reserves, international sanctions severely limit NOEC's operations, restricting access to advanced technology and foreign investment.</span>
               <br/><br/><span style='color: black;'>These restrictions hamper the development of North Korea’s oil sector, limiting the economic benefits that could arise from exploiting these resources. As a result, NOEC's activities are constrained, and the country remains highly dependent on energy imports.</span>
               <br/><br/><span style='color: black;'>The limited development of hydrocarbons impacts the country's energy security and social welfare, leaving North Korea vulnerable to energy shortages and economic instability, exacerbating the effects of international isolation.</span>"),
           
           "NIOC" = HTML("<span style='color: black;'>The National Iranian Oil Company (NIOC) is Iran’s state-owned oil entity, overseeing the exploration, production, and export of petroleum. As a cornerstone of the Iranian economy, NIOC’s revenues are crucial for government spending and national economic stability.</span>
               <br/><br/><span style='color: black;'>Iran’s vast oil reserves, managed by NIOC, position the country as a significant player in global energy markets. However, geopolitical factors, such as sanctions, affect NIOC’s ability to trade and influence global oil prices.</span>
               <br/><br/><span style='color: black;'>The company’s operations directly affect the Iranian economy and social welfare, as oil revenues fund critical infrastructure, healthcare, and social programs. NIOC’s success in maintaining production levels impacts the broader population's standard of living.</span>"),
           
           "OPEP" = HTML("<span style='color: black;'>(OPEC, Organization of the Petroleum Exporting Countries) is an international organization that coordinates the petroleum policies of its member countries. Founded in 1960, OPEC aims to regulate oil production to ensure stable oil prices and fair returns for producers.</span>
               <br/><br/><span style='color: black;'>The organization plays a key role in maintaining global oil market stability, with its member countries collectively controlling a significant portion of the world's oil supply. OPEC’s decisions on production quotas have far-reaching implications for global energy prices and economic stability.</span>
               <br/><br/><span style='color: black;'>OPEC’s influence on global oil markets ensures that member countries can maximize revenues from their oil exports, which are essential for funding social and economic programs that support national development.</span>"),
           
           "Petrobras" = HTML("<span style='color: black;'>Petróleos Brasileiros S.A. (Petrobras) is Brazil’s state-owned oil company and a major player in the global energy market. Petrobras is integral to Brazil’s energy security, producing a significant portion of the country’s oil and gas while also investing in renewable energy.</span>
                    <br/><br/><span style='color: black;'>The company’s strategic initiatives in offshore oil exploration and renewable energy are vital for diversifying Brazil’s energy portfolio and ensuring long-term energy sustainability. Petrobras’ success is closely linked to national economic growth.</span>
                    <br/><br/><span style='color: black;'>Through its operations, Petrobras generates substantial revenues for the government, funding infrastructure projects, social programs, and other initiatives that contribute to improving the quality of life for Brazilians.</span>"),
           
           "PEP" = HTML("<span style='color: black;'>Pemex Exploration and Production (PEP) is the division of Pemex responsible for the exploration and extraction of hydrocarbons. As a critical component of Mexico’s oil sector, PEP’s operations have a significant impact on national oil production and energy supply.</span>
               <br/><br/><span style='color: black;'>The efficiency and success of PEP’s exploration activities directly affect government revenues from oil, which are vital for funding social services, infrastructure, and public investments that improve the standard of living in Mexico.</span>
               <br/><br/><span style='color: black;'>By maintaining and expanding Mexico’s hydrocarbon production, PEP ensures that the country can meet its energy demands while also contributing to economic growth and national development.</span>"),
           
           "PREF" = HTML("<span style='color: black;'>Pemex Refining (PREF) is the division responsible for refining crude oil into various petroleum products. The efficiency of PREF’s operations is crucial for ensuring a stable supply of fuel and other refined products that are essential for Mexico’s economy.</span>
               <br/><br/><span style='color: black;'>The division’s success in maintaining high refining output helps control fuel prices, which directly influences transportation costs, consumer goods prices, and overall inflation in the country.</span>
               <br/><br/><span style='color: black;'>By providing a steady supply of refined petroleum products, PREF supports industrial growth, economic stability, and social welfare by ensuring that Mexico has reliable access to energy resources.</span>"),
           
           "PGPB" = HTML("<span style='color: black;'>Pemex Gas and Basic Petrochemicals (PGPB) is a division responsible for producing natural gas and basic petrochemical products essential for various industries. Its operations play a critical role in ensuring a stable energy supply, supporting economic activity across multiple sectors such as manufacturing, agriculture, and transportation.</span>
               <br/><br/><span style='color: black;'>By providing key feedstocks for chemical production, PGPB helps foster innovation and growth in related industries, contributing to the overall economic development of Mexico. The division's efficiency and capacity directly influence market stability and supply chain resilience.</span>
               <br/><br/><span style='color: black;'>In addition to supporting industrial growth, PGPB's role in ensuring access to natural gas and petrochemicals is vital for social welfare, as it impacts job creation and the availability of essential goods in the economy.</span>"),
           
           "PMI" = HTML("<span style='color: black;'>Petróleos Mexicanos Internacional (PMI) is the international division of Pemex, focusing on expanding its global presence through operations and investments. PMI’s activities are essential for diversifying Mexico's energy portfolio and enhancing its energy security by reducing reliance on domestic production.</span>
              <br/><br/><span style='color: black;'>Through successful navigation of international markets, PMI plays a crucial role in securing resources and technology transfers that can benefit Mexico’s energy sector. Its contributions are significant for stabilizing energy prices and ensuring continuous supply in the face of global demand fluctuations.</span>
              <br/><br/><span style='color: black;'>The division’s international strategy not only bolsters Mexico's economic stability but also enhances its reputation as a key player in the global energy landscape, thereby impacting foreign investments and partnerships.</span>"),
           
           "SEC" = HTML("<span style='color: black;'>The Securities and Exchange Commission (SEC) is a U.S. regulatory agency responsible for overseeing the securities industry and enforcing federal securities laws. Its primary role is to ensure that publicly traded companies disclose all relevant financial information, fostering transparency and trust in the financial markets.</span>
              <br/><br/><span style='color: black;'>The SEC’s oversight is crucial for maintaining investor confidence, impacting capital flows and investment decisions across various sectors, including energy. By safeguarding market integrity, the SEC plays a pivotal role in promoting fair and efficient markets.</span>
              <br/><br/><span style='color: black;'>Through its regulatory framework, the SEC supports economic growth and social welfare by ensuring that investors have access to accurate and timely information, enabling informed decision-making that benefits both businesses and consumers.</span>"),
           
           "SENER" = HTML("<span style='color: black;'>The Secretariat of Energy (SENER) is a governmental body in Mexico responsible for formulating and overseeing the country's energy policy, regulation, and development strategies. SENER’s decisions directly impact Mexico’s energy landscape, influencing economic growth and sustainability efforts.</span>
               <br/><br/><span style='color: black;'>By promoting the responsible development of energy resources, SENER plays a critical role in ensuring that the country can meet its energy demands while also addressing environmental concerns. Its policies help foster investment in both conventional and renewable energy sources.</span>
               <br/><br/><span style='color: black;'>The effectiveness of SENER's initiatives is vital for ensuring energy security, which is closely linked to social welfare and the overall quality of life for Mexican citizens, as it influences access to affordable and reliable energy.</span>"),
           
           "SHCP" = HTML("<span style='color: black;'>The Secretariat of Finance and Public Credit (SHCP) is responsible for managing Mexico’s public finances, including oil revenues. Effective management of these resources is crucial for national development, allowing for infrastructure investments, social programs, and public services.</span>
               <br/><br/><span style='color: black;'>By overseeing the allocation of oil revenues, SHCP plays a significant role in economic stability, ensuring that funds are used to promote growth and development across various sectors. Its strategies directly influence government spending and fiscal policy.</span>
               <br/><br/><span style='color: black;'>The SHCP’s management of public finances is essential for social welfare, as it helps finance programs that support education, healthcare, and poverty alleviation, ultimately contributing to the well-being of the population.</span>"),
           
           "Statoil" = HTML("<span style='color: black;'>Statoil, now known as Equinor, is Norway’s state-owned oil company and a significant contributor to the country's economy. Equinor plays a crucial role in managing Norway's energy resources through responsible practices and investments in renewable energy initiatives.</span>
                 <br/><br/><span style='color: black;'>By balancing oil and gas production with sustainability efforts, Equinor demonstrates a commitment to responsible resource management, which is vital for both economic prosperity and environmental protection.</span>
                 <br/><br/><span style='color: black;'>Equinor's success contributes significantly to Norway’s wealth, funding social programs and public services that enhance the quality of life for its citizens, while also positioning the country as a leader in sustainable energy practices.</span>"),
           
           "SINOPEC" = HTML("<span style='color: black;'>China Petroleum & Chemical Corporation (SINOPEC) is one of the largest oil refining and petrochemical companies in the world. SINOPEC plays a vital role in China's energy supply chain, ensuring the availability of petroleum products essential for economic activities.</span>
               <br/><br/><span style='color: black;'>The company’s operations significantly impact energy prices and geopolitical dynamics in energy production and consumption. By efficiently managing its supply chain, SINOPEC contributes to the stability of energy markets in China and beyond.</span>
               <br/><br/><span style='color: black;'>SINOPEC’s influence extends to social welfare, as its operations support job creation, industrial growth, and energy access for millions, demonstrating the interconnectedness of energy production and societal well-being.</span>")
    )
  })
  
  
  observeEvent(input$convert_volume, {
    result_volume <- switch(input$volume_unit,
                            "Cubic Feet to Cubic Meters" = input$input_volume * 0.0283168,
                            "Cubic Meters to Cubic Feet" = input$input_volume * 35.3147,
                            "Cubic Meters to Barrel" = input$input_volume * 6.28981,
                            "Gallon (US) to Liter" = input$input_volume * 3.78541,
                            "Liter to Gallon (US)" = input$input_volume * 0.264172,
                            "Barrel to Gallon" = input$input_volume * 42,
                            "Barrel to Liter" = input$input_volume * 158.987)
    output$result_volume <- renderText({
      paste(input$input_volume, "in", input$volume_unit, "is equal to", result_volume)
    })
  })
  
  observeEvent(input$convert_weight, {
    result_weight <- switch(input$weight_unit,
                            "Metric Ton to Pound" = input$input_weight * 2204.62,
                            "Pound to Kilogram" = input$input_weight * 0.453592)
    output$result_weight <- renderText({
      paste(input$input_weight, "in", input$weight_unit, "is equal to", result_weight)
    })
  })
  
  observeEvent(input$convert_heat, {
    result_heat <- switch(input$heat_unit,
                          "BTU to Kilocalorie" = input$input_heat * 0.252,
                          "Kilocalorie to BTU" = input$input_heat * 3.968,
                          "Kilojoule to BTU" = input$input_heat * 0.948)
    output$result_heat <- renderText({
      paste(input$input_heat, "in", input$heat_unit, "is equal to", result_heat)
    })
  })
  
  observeEvent(input$convert_energy_eq, {
    result_energy_eq <- switch(input$energy_eq_unit,
                               "Barrel of Crude Oil to Cubic Feet of Natural Gas" = input$input_energy_eq * 5000,
                               "Barrel of Fuel Oil to Cubic Feet of Natural Gas" = input$input_energy_eq * 6800,
                               "m3 of Natural Gas to Kilocalories" = input$input_energy_eq * 8460,
                               "Cubic Feet of Natural Gas to BTU" = input$input_energy_eq * 1000)
    output$result_energy_eq <- renderText({
      paste(input$input_energy_eq, "in", input$energy_eq_unit, "is equal to", result_energy_eq)
    })
  })
  
}
