ui <- dashboardPage(
  title = "Dashboard",
  skin = "purple",
  dashboardHeader(title = strong("World Energy Data")),
  
  dashboardSidebar(
    sidebarMenu(
      id = "sidebarID",
      
      menuItem("Home", tabName = "inicio", icon = shiny::icon("home")),
      
      menuItem("Glossary", id = "chartsID", icon = shiny::icon("book"),
               menuItem("Measurement Units", tabName = "unidades_medicion", icon = shiny::icon("ruler")),
               menuItem("Resources and Equipment", tabName = "recursos_equipo", icon = shiny::icon("tools")),
               menuItem("Techniques and Processes", tabName = "tecnicas_procesos", icon = shiny::icon("cogs")),
               menuItem("Organizations and Companies", tabName = "organismos_empresas", icon = shiny::icon("building"))
      ),
      menuItem("Equivalences", tabName = "equivalencias", icon = shiny::icon("balance-scale")
      ),  
      menuItem("Primary Energy", icon = shiny::icon("chart-area"),
               menuSubItem("Demand", tabName = "carbon", icon = shiny::icon("chart-line")),
               menuSubItem("Emissions", tabName = "gas_natural", icon = shiny::icon("smog"))
      ),
      menuItem("Energy", icon = shiny::icon("bolt"),
               menuSubItem("Coal", tabName = "carbon_real", icon = shiny::icon("industry")),
               menuSubItem("Natural Gas", tabName = "gas_real", icon = shiny::icon("fire")),
               menuSubItem("Oil", tabName = "petroleo", icon = shiny::icon("oil-can")),
               menuSubItem("Electricity", tabName = "electrico", icon = shiny::icon("bolt")),
               menuSubItem("Renewables", tabName = "renovables", icon = shiny::icon("leaf"))
               
      ),
      menuItem("Contact", tabName = "contact", icon = icon("envelope"))  # New menu item for Contact
    )
  ),
  
  dashboardBody(
    
    tabItems(
      tabItem(tabName = "inicio",
              div(
                style = "text-align: center;",  # Centrar todo el contenido
                h4("Welcome!", align = "center"),
                h3("Do you know the relationship between energy and economy?", align = "center", style = "color:gray"),
                br(),
                h4(align = "center", 
                   "Economic agents are part of an economic system linked to the production and consumption of energy, with access to specific resources.", 
                   br(), br(), 
                   "This data visualization project aims to present relevant information about the main variables of energy production and consumption for Mexico and their relationship with the economy interactively."),
                br(),
                fluidRow( 
                  column(12,  # Usamos 12 para hacer que ocupe todo el espacio horizontal disponible
                         h5("The relationship between energy and economics is fundamental, as energy serves as a critical input for production processes and consumption patterns. Economic growth is often linked to energy consumption, with higher energy usage typically driving industrial activity and economic output. In this Dashboard, users can analyze the World Energy Statistics Review, which provides a comprehensive overview of global energy consumption, production, and pricing trends. Understanding these dynamics is essential for grasping energy economics, as it reveals how energy resources influence economic performance and sustainability (Stern, 2018).", 
                            br(), br(), 
                            "Furthermore, analyzing energy statistics enables policymakers and stakeholders to identify potential areas for investment and development. By comparing energy variables across countries, users can gain insights into best practices and strategies for optimizing energy resources. This comparative analysis is crucial in addressing global energy challenges and transitioning towards sustainable energy systems that can support economic growth while minimizing environmental impact (Baker & Matsuoka, 2020).", 
                            br(), br(),
                            "Thus, this Dashboard serves not only as a resource for understanding the interplay between energy and the economy but also as a tool for informed decision-making in energy policy and planning."
                         )
                  ),
                  br(), br(), br(),
                  column(12,  # Usamos 12 para que la caja esté centrada
                         box(
                           title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                           p(align = "center", 
                             "\"In 2019, energy production in Mexico reached 294 TWh, and it is estimated that by 2030 it will be 350 TWh. Renewable production has grown significantly in recent years. Energy sources like solar, wind, and natural gas are becoming increasingly important for driving economic growth and sustainability.\" Source: SENER"
                           )
                         ),
                         helpText(align = "center", 
                                  "Throughout the site, you will find statistics like this to enhance your experience. Understanding the role of different energy sources is essential for making informed decisions about energy policy and investment.")
                  )))),      
      tabItem(tabName = "unidades_medicion",
              h2("Measurement Units"),
              
              # Informational Text Section
              p("Measurement conversion is crucial for economic analysis, particularly in evaluating energy consumption across different units. The accurate conversion of measurements ensures meaningful comparisons, as energy sources may be measured in various units like BTUs, kilocalories, or cubic feet. This standardization allows economists to analyze trends and assess the impact of energy consumption on economic output (Stern, 2018). Without proper conversion, the integrity of the analysis may be compromised, leading to flawed conclusions about market behavior (Mankiw, 2021).", 
                br(), 
                br(),
                "In econometric studies, measurement conversion facilitates the integration of diverse datasets. Econometrics relies on statistical methods to estimate relationships between economic variables; thus, discrepancies in measurement can distort findings. By ensuring data points are converted to uniform measurements, researchers can construct accurate models and derive robust conclusions about economic behavior (Wooldridge, 2019).", 
                br(), 
                br(),
                "Microeconomics benefits significantly from measurement conversions. Understanding how consumers respond to price changes or energy availability is essential for market demand and supply analysis. If energy prices are reported in different units, it becomes difficult to analyze demand adjustments (Varian, 2014). Converting energy measurements into a single unit enables accurate evaluation of price elasticity of demand and helps firms optimize their strategies.", 
                br(), 
                br(),
                "Moreover, accurate measurement conversion is vital for policy formulation. Policymakers depend on sound analysis to develop regulations that promote growth. Flawed data due to improper conversions can lead to unintended consequences in policy effectiveness. For instance, assessing the efficiency of energy sources requires clear measurements, enabling policymakers to forecast future energy needs effectively (Samuelson & Nordhaus, 2010)."
              ),
              
              # Unit Selection and Definition Section
              h3("Most Common Units"),
              p("Understanding common units used in energy measurement is essential for informed decision-making. Common units like BTUs and kilocalories help standardize data, making it easier to compare energy consumption across sources (IEA, 2022). Recognizing these units enables effective analysis of energy trends and implementation of efficient energy strategies."),
              selectInput("selectUnidad", "Select a unit:", 
                          choices = c("bpce", "bd", "mmtce", "mbd", "BTU", "pc")),
              htmlOutput("definicionUnidad"),
              
              # Did You Know Section
              br(), br(), br(),  # Adding space here
              box(
                title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                p(align = "center", "\"Measurement units are fundamental for understanding energy consumption in different sectors. Accurate units allow for better analysis of market trends and energy efficiency, facilitating informed decision-making.\" Source: IEA (2022)")
              )
      ),
      
      
      tabItem(tabName = "recursos_equipo",
              h2("Resources and Equipment"),
              fluidRow(
                column(12,
                       p(style = "text-align: left; font-size: 14px;", 
                         "The efficient use of resources and equipment is crucial in energy economics as it directly impacts production costs and operational efficiency. By optimizing energy production, companies can reduce waste and improve their overall competitiveness. Efficient management of resources ensures that energy sources are utilized to their maximum potential, supporting long-term economic stability (Stern, 2018). Moreover, efficient energy use plays a significant role in price stability, helping economies mitigate the effects of volatile energy markets (Mankiw, 2021).",
                         br(),
                         br(),
                         "In econometric analysis, resource efficiency helps to model the relationships between energy inputs and economic outputs accurately. Studies that incorporate data on energy consumption and equipment use often reveal strong correlations between technological advancements and economic growth (Wooldridge, 2019). These insights allow policymakers and industry leaders to make informed decisions regarding investment in energy infrastructure and new technologies. Econometric models further emphasize how energy efficiency contributes to reducing economic externalities such as pollution.",
                         br(),
                         br(),
                         "From a microeconomic perspective, efficient use of resources impacts both producers and consumers. Companies that invest in energy-efficient equipment can lower production costs, enabling them to offer more competitive prices in the market. This can lead to increased demand and higher profits while fostering consumer welfare. On the other hand, inefficiencies in resource utilization could lead to higher costs, reducing the firm's ability to compete and affecting consumer affordability (Varian, 2014).",
                         br(),
                         br(),
                         "In terms of environmental impact and sustainability, resource efficiency contributes to reducing carbon emissions and minimizing the ecological footprint of energy production. By using advanced equipment and technologies, energy companies can significantly cut down emissions from fossil fuel consumption (IEA, 2022). This has positive implications for climate change mitigation, enhancing a country’s ability to meet global sustainability goals. In addition, effective resource use aligns with policy objectives that promote sustainable economic growth and energy security (Samuelson & Nordhaus, 2010)."
                       ),
                       selectInput("selectRecurso", "Select a resource or equipment:", 
                                   choices = c("Oil", "Extra heavy oil", "Light oil", "Heavy oil", 
                                               "Super light oil", "Shale oil", "Tank ship", 
                                               "Cabotage", "Tank car", "Pipeline", "Associated gas", "Free associated gas", 
                                               "Associated gas in solution or dissolved", "Shale gas", "Wet gas", "Liquefied petroleum gas (LPG)", 
                                               "Natural gas", "LNG (Liquefied natural gas)", "Non-associated gas", 
                                               "Dry gas", "API degrees", "Primary energy", "Secondary energy", "FPSO", "Hydrocarbons", "Oil pipeline", 
                                               "Petroleum", "Multipurpose pipeline", "Development wells", "Oil well", "Conventional resources", 
                                               "Unconventional resources", "Refinery", "Reserve", "Proven reserves (1P)", 
                                               "Probable reserves", "Possible reserves", "Storage and Distribution Terminal (TAR)")),
                       htmlOutput("definicionRecurso")
                ),
                column(12, 
                       box(
                         title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                         p(align = "center", "\"Efficient resource use can lower operating costs and enhance sustainability. By optimizing energy consumption, companies not only save money but also contribute to reducing their carbon footprint.\" Source: IEA"),
                       )
                )
              )
      ),
      
      tabItem(tabName = "tecnicas_procesos",
              h2("Techniques and Processes"),
              fluidRow(
                column(12,
                       p(style = "text-align: left; font-size: 14px;", 
                         "Innovative techniques and processes are key to improving efficiency and reducing environmental impact in energy production. Technological advancements such as hydraulic fracturing, enhanced oil recovery (EOR), and advanced refining processes allow for the extraction and utilization of energy sources that were previously inaccessible or uneconomical. These innovations not only increase output but also help in managing the depletion of conventional resources (Stern, 2018).",
                         br(),
                         br(),
                         "From an economic perspective, these processes improve the cost-effectiveness of energy production. Enhanced recovery techniques, for instance, help increase the lifetime productivity of oil and gas wells, making investments in energy infrastructure more viable over the long term. This efficiency translates into more stable energy prices, benefiting both producers and consumers while mitigating the risks of energy shortages (Mankiw, 2021).",
                         br(),
                         br(),
                         "Econometric analysis benefits from incorporating data on innovative techniques, as it helps explain trends in energy output and resource utilization. By analyzing how techniques such as seismic lifting or hydrodesulfurization affect production levels, researchers can assess the economic impact of technology adoption in the energy sector. These analyses are crucial for forecasting energy supply and demand dynamics and guiding policy decisions (Wooldridge, 2019).",
                         br(),
                         br(),
                         "Sustainability and environmental concerns are increasingly shaping the development of new energy processes. Technologies that minimize emissions, reduce water usage, or improve the safety of energy extraction contribute to reducing the overall carbon footprint of the industry. Policymakers are focusing on encouraging the adoption of these techniques through incentives and regulations, promoting a shift toward more sustainable energy practices (Samuelson & Nordhaus, 2010)."
                       ),
                       selectInput("selectTecnica", "Select a technique or process:", 
                                   choices = c("Hydraulic fracturing", "Hydrodesulfurization", 
                                               "Seismic lifting", "Spot market", "Permeability", "Porosity", 
                                               "Enhanced recovery", "Primary recovery", "Secondary recovery", "Upstream", 
                                               "Midstream", "Downstream")),
                       htmlOutput("definicionTecnica"),
                       br(), br(), br()  # Adding space here
                ),
                column(12,
                       box(
                         title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                         p(align = "center", "\"Innovative techniques are transforming resource extraction, significantly enhancing recovery rates while minimizing environmental impact. Methods like enhanced oil recovery (EOR) and advanced hydrocarbon processing optimize extraction, improve energy efficiency, and support sustainability. These advancements not only lower operating costs but also help reduce the carbon footprint.\" Source: International Energy Agency (IEA)")
                       )
                )
              )
      ),
      
      tabItem(tabName = "organismos_empresas",
              h2("Organizations, Institutions, and Companies"),
              fluidRow(
                column(12,
                       p(style = "text-align: left; font-size: 14px;", 
                         "Organizations, institutions, and companies play a fundamental role in shaping the landscape of energy economics. From overseeing production to enforcing regulations, these entities ensure the energy sector operates efficiently and sustainably. Public and private sector collaborations are often necessary to balance profit-driven exploration and the broader societal need for energy security and environmental preservation (Stern, 2018). Effective management of energy resources depends on the coordination of these organizations, ensuring that markets remain competitive and that resources are distributed equitably.", 
                         br(), br(),
                         "Valuation in the energy sector is deeply influenced by the role these organizations play. Institutions like national oil companies and regulatory bodies help determine the value of energy resources through pricing mechanisms, production quotas, and tax policies. Companies must adhere to these guidelines to remain competitive, and they rely on valuation models to maximize their assets. These processes allow for the efficient allocation of resources and foster transparency, ensuring that all stakeholders, from governments to investors, benefit (Mankiw, 2021).", 
                         br(), br(),
                         "Environmental impact is another critical area where institutions exert influence. Agencies such as environmental regulators enforce stringent guidelines that compel companies to adopt cleaner technologies and reduce their carbon footprint. International organizations, including OPEC and IEA, work to set global energy standards that prioritize sustainability. These bodies ensure that energy extraction, refining, and distribution are done in ways that minimize harm to ecosystems and promote the long-term health of the planet (Wooldridge, 2019).",
                         br(), br(),
                         "Sustainability efforts in the energy sector are also driven by these organizations. Governments, along with multilateral institutions, design policies that encourage the use of renewable energy and reduce reliance on fossil fuels. They provide subsidies for green technology development and enforce regulations on emissions, thereby steering the industry toward more sustainable practices. Companies that adapt to these frameworks benefit not only from compliance but also from market incentives that support clean energy initiatives (Samuelson & Nordhaus, 2010).", 
                         br(), br(),
                         "Integrated policy formulation relies heavily on collaboration between these organizations. Energy policy, environmental regulation, and economic welfare must be aligned to achieve national and international goals. Welfare insurance, such as subsidies for low-income consumers, also plays a role in ensuring equitable access to energy. By working together, these institutions can develop strategies that balance economic growth, environmental protection, and social welfare, fostering stability and prosperity in the energy sector (Varian, 2014)."
                       ),
                       selectInput("selectOrganismo", "Select an organization or company:", 
                                   choices = c("Operator", "Owner", "State", "ANH", "ANP", "API", "BP", "CFE", "CNH", "CNPC", 
                                               "CRE", "CUPET", "DNP", "Ecopetrol", "EIA", "NOEC", "NIOC", "OPEC", "Petrobras", "PEP", 
                                               "PREF", "PGPB", "PMI", "SEC", "SENER", "SHCP", "Statoil", "SINOPEC")),
                       htmlOutput("definicionOrganismo"),
                       br(), br(), br()  # Adding space here
                ),
                column(12,
                       box(
                         title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                         p(align = "center", "\"Regulatory agencies play a crucial role in ensuring sustainable practices within the oil and gas industry by enforcing compliance with environmental standards, promoting safety, and fostering responsible resource management. Their oversight helps protect natural resources, supports fair competition, and contributes to long-term industry stability.\" Source: International Energy Agency (IEA)")
                       )
                )
              )
      ),
      
      tabItem(tabName = "carbon",
              h2("Primary Energy"),
              tabsetPanel(
                tabPanel("Consumption", 
                         p("In this section, we are revising primary energy consumption, analyzing its role in the global energy landscape and its implications for economic growth. Primary energy sources, including fossil fuels, renewables, and nuclear energy, play a vital role in meeting the energy needs of economies worldwide. Understanding the consumption patterns of primary energy is crucial for policymakers and stakeholders as they navigate the challenges of energy security, sustainability, and environmental impact."),
                         p("The following subsections delve into various aspects of primary energy consumption, including its applications, economic significance, the leading consuming countries, the environmental implications, and future consumption projections. By examining these topics, we can gain a comprehensive understanding of primary energy's importance and its role in shaping the global economy."),                                  h4("Uses and Demand for Primary Energy"),
                         p("Primary energy is essential for various applications across sectors, including electricity generation, transportation, and industrial processes. The high demand for primary energy arises from its pivotal role in fueling economic activities and maintaining living standards. As economies grow and urbanization increases, the consumption of primary energy continues to rise, driven by the need for reliable and affordable energy sources (IEA, 2021)."),
                         p("The industrial sector is one of the largest consumers of primary energy, utilizing it for production processes, machinery, and transportation of goods. Additionally, the residential and commercial sectors require substantial energy for heating, cooling, and appliances, contributing significantly to overall consumption. The growing emphasis on energy-intensive technologies further exacerbates the demand for primary energy (World Bank, 2020)."),
                         p("Moreover, the transition towards electric vehicles and digital technologies is reshaping energy consumption patterns, leading to increased demand for electricity derived from primary energy sources. This shift highlights the importance of understanding the dynamics of primary energy consumption, as it directly impacts energy policy and investment strategies aimed at achieving sustainable development (OECD, 2021)."),
                         h4("Economic Significance in the Value Chain"),
                         p("Primary energy plays a critical role in the economic value chain, influencing production costs and overall economic growth. The extraction, processing, and distribution of primary energy resources contribute significantly to national and global economies. Countries that are rich in natural resources often experience economic growth driven by energy exports, while those dependent on imports face vulnerabilities related to energy security and price fluctuations (BP, 2021)."),
                         p("The energy sector generates employment opportunities across various stages of the value chain, from extraction to distribution. Investments in primary energy infrastructure can stimulate local economies and attract foreign direct investment, thereby promoting economic development. However, this reliance on primary energy can also create economic disparities, particularly in regions lacking energy resources (International Energy Agency, 2021)."),
                         p("Additionally, the economic implications of primary energy consumption extend to environmental costs. Governments and businesses must consider the externalities associated with energy production and consumption, such as pollution and climate change. Balancing economic growth with environmental sustainability is essential for ensuring long-term welfare and economic resilience (IEA, 2020)."),
                         h4("Leading Countries in Primary Energy Consumption"),
                         p("The countries consuming the most primary energy typically include industrialized nations and rapidly developing economies. According to the International Energy Agency (IEA, 2021), China and the United States are the largest consumers of primary energy, driven by their vast industrial sectors and high population demands. In contrast, countries like India are experiencing rapid growth in energy consumption due to urbanization and increasing energy needs, highlighting the shifting dynamics of global energy consumption (World Bank, 2020)."),
                         p("In addition to these leading consumers, several other countries have significant primary energy demands, particularly those rich in natural resources. For instance, Russia, Saudi Arabia, and Canada leverage their abundant energy resources to sustain high levels of domestic consumption while also exporting energy to global markets. These dynamics contribute to geopolitical considerations, as energy consumption patterns can influence international relations and trade policies (OECD, 2021)."),
                         p("Understanding the consumption patterns of different countries is crucial for global energy policy and market strategies. As countries transition towards more sustainable energy systems, the role of primary energy consumption will evolve, impacting energy markets and economic relationships worldwide (IEA, 2021)."),
                         h4("Environmental Impact of Consumption"),
                         p("The consumption of primary energy, particularly fossil fuels, has significant environmental implications. The extraction and use of these resources contribute to greenhouse gas emissions, air pollution, and habitat degradation. These environmental impacts can adversely affect public health and biodiversity, creating long-term challenges for sustainability and ecosystem resilience (World Health Organization, 2021)."),
                         p("Moreover, the economic implications of these environmental impacts can be profound. Increased pollution and climate change can lead to higher healthcare costs and reduced agricultural productivity, ultimately affecting overall welfare and economic stability. Policymakers must address these challenges by implementing regulations and promoting cleaner energy alternatives to mitigate the adverse effects of primary energy consumption (OECD, 2020)."),
                         p("Furthermore, transitioning to renewable energy sources can present both opportunities and challenges. While it offers the potential to reduce environmental impacts, it also requires significant investments in technology and infrastructure. The economic implications of this transition will be felt across various sectors, necessitating strategic planning and collaboration among stakeholders (International Renewable Energy Agency, 2021)."),
                         h4("Projected Increase in Consumption"),
                         p("Future projections indicate that primary energy consumption will continue to rise, particularly in developing countries. According to the International Energy Agency (IEA, 2021), global energy demand is expected to grow by nearly 30% by 2040, driven by population growth and economic development. However, this growth will be accompanied by a shift towards more sustainable energy sources as countries seek to reduce their carbon footprints and comply with climate agreements (World Bank, 2020)."),
                         p("In addition, advancements in energy efficiency and technology will play a crucial role in shaping future consumption patterns. As industries and consumers adopt more efficient practices, the overall demand for primary energy may stabilize or even decline in some regions. However, the challenge remains to ensure that energy needs are met while minimizing environmental impacts and promoting sustainable practices (OECD, 2021)."),
                         p("In summary, understanding the dynamics of primary energy consumption is essential for navigating the complexities of the global energy landscape. Stakeholders must balance economic growth with environmental sustainability, considering the projected increases in energy demand and the need for strategic investments in cleaner energy technologies (IEA, 2020)."),
                         selectizeInput("paises_seleccionados_energia_primaria", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(energia_primaria)[-1], # Excludes the "Year" column
                                        selected = c("Mexico", "US", "Canada"), # Default selected countries
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_energia_primaria"),
                         br(), br(),
                         h4("Energy Consumption Matrix"),
                         
                         p("In this section, we explore primary energy consumption by type of fuel, which is a key indicator for analyzing the economic context of energy markets in different countries. Primary energy refers to energy forms found in nature before undergoing any transformation or conversion processes. These include fossil fuels like oil, coal, and natural gas, as well as renewable energy sources such as hydro, wind, and solar power, alongside nuclear energy. The composition of a country’s energy matrix is critical for understanding how it meets its energy demands and shapes its economic and environmental strategies."),
                         
                         p("Analyzing the primary energy matrix offers valuable insights into the structure of an economy, revealing its level of dependence on various energy sources. For many countries, fossil fuels remain the dominant energy source due to their availability and cost-effectiveness, though they pose challenges such as carbon emissions and long-term sustainability. On the other hand, nations investing heavily in renewable energy demonstrate a transition toward more sustainable and resilient energy systems, which has significant implications for economic stability and environmental policy."),
                         
                         p("Primary energy consumption is closely linked to economic activity. Industrialized nations with high levels of production and consumption require substantial energy inputs to sustain their economies. As energy demand grows, understanding the mix of energy sources helps in forecasting future needs and addressing potential risks such as energy shortages, price volatility, or geopolitical tensions that may disrupt supply. These factors are central to a country's economic planning, influencing decisions about energy policy, infrastructure investments, and international trade."),
                         
                         p("For policymakers and industry stakeholders, evaluating the primary energy matrix is fundamental in balancing the goals of energy security, affordability, and sustainability. Countries with diverse energy matrices are often better equipped to respond to global energy market shifts and climate challenges. By studying the distribution of energy consumption by fuel type, decision-makers can develop more informed strategies that foster economic growth while promoting a transition to cleaner and more efficient energy systems."),
                         selectInput("pais", 
                                     label = "Select a country:", 
                                     choices = colnames(energia_tipo)[-1]), # Selection for production
                         plotlyOutput("grafico") # Production graph
                         
                ),
                tabPanel("Production", 
                         p("In this section, we are revising primary energy production, examining its crucial role in the global energy supply and its implications for economic growth. Primary energy sources, including fossil fuels, renewables, and nuclear power, serve as the foundation for industrial activities, transportation, and electricity generation. Understanding the dynamics of primary energy production is essential for policymakers and businesses as they navigate the challenges of energy security and environmental sustainability."),
                         
                         p("The following subsections explore various aspects of primary energy production, including its applications, economic significance, leading producer countries, environmental impacts, and future production projections. By analyzing these topics, we gain valuable insights into the importance of primary energy production and its influence on the global economy."),
                         
                         h4("Applications and Demand for Primary Energy"),
                         p("Primary energy is fundamental to various industrial processes and applications. It is utilized extensively for electricity generation, transportation, and manufacturing. Companies demand primary energy to power their operations, as it is crucial for maintaining productivity and efficiency. As economies expand and urbanization accelerates, the need for reliable and affordable energy sources becomes increasingly vital, driving up demand for primary energy (IEA, 2021)."),
                         p("The industrial sector, in particular, is a significant consumer of primary energy, relying on it for machinery operation, raw material processing, and transportation logistics. Moreover, the residential and commercial sectors require substantial energy for heating, cooling, and appliances. The increasing shift towards energy-intensive technologies, such as electric vehicles and automation, further fuels the demand for primary energy (World Bank, 2020)."),
                         p("Understanding the drivers behind primary energy demand is critical for effective energy policy and planning. As firms seek to optimize operations and reduce costs, they are likely to invest in technologies that enhance energy efficiency and sustainability. This shift underscores the need for a comprehensive approach to managing primary energy resources and ensuring their availability for future economic growth (OECD, 2021)."),
                         
                         h4("Economic Significance in the Value Chain"),
                         p("The role of primary energy in the economic value chain is paramount, influencing production costs and economic growth. The extraction, processing, and distribution of primary energy resources contribute significantly to national and global economies. Countries rich in natural resources often experience economic growth driven by energy exports, while those reliant on imports face vulnerabilities related to energy security and price volatility (BP, 2021)."),
                         p("Primary energy production generates numerous employment opportunities across various stages of the value chain, from extraction to distribution. Investments in energy infrastructure stimulate local economies and can attract foreign direct investment, thus promoting overall economic development. However, this dependence on primary energy can also create economic disparities, particularly in regions lacking energy resources (International Energy Agency, 2021)."),
                         p("Furthermore, the economic implications of primary energy production extend to environmental costs. Governments and businesses must consider the externalities associated with energy production, including pollution and climate change. Balancing economic growth with environmental sustainability is essential for ensuring long-term welfare and economic resilience (IEA, 2020)."),
                         
                         h4("Leading Countries in Primary Energy Production"),
                         p("Countries with the highest levels of primary energy production include major industrialized nations and resource-rich developing economies. According to the International Energy Agency (IEA, 2021), the United States, Russia, and China are the largest producers of primary energy, driven by their abundant fossil fuel reserves and industrial capabilities. In contrast, countries like Saudi Arabia leverage their oil reserves to sustain high production levels, influencing global energy markets and pricing dynamics (World Bank, 2020)."),
                         p("The production landscape is also shaped by geopolitical factors, as nations seek to maximize their energy output for both domestic consumption and export purposes. Countries with strategic energy policies often invest in technology and infrastructure to enhance production efficiency, positioning themselves as key players in the global energy market (OECD, 2021)."),
                         p("Understanding the production patterns of different countries is crucial for anticipating shifts in global energy dynamics. As nations transition towards more sustainable energy systems, the role of primary energy production will evolve, impacting energy markets and international relationships (IEA, 2021)."),
                         
                         h4("Environmental Impact of Production"),
                         p("The production of primary energy, especially from fossil fuels, has significant environmental consequences. The extraction and processing of these resources contribute to greenhouse gas emissions, air pollution, and ecosystem degradation. Such environmental impacts pose long-term challenges for sustainability and public health, necessitating a critical examination of energy production practices (World Health Organization, 2021)."),
                         p("Moreover, the economic implications of these environmental impacts can be severe. Increased pollution and climate change can lead to higher healthcare costs and reduced agricultural productivity, ultimately affecting overall welfare. Policymakers must implement regulations and incentives to promote cleaner energy production practices and mitigate adverse environmental effects (OECD, 2020)."),
                         p("Transitioning to renewable energy sources presents both challenges and opportunities. While it offers potential for reduced environmental impacts, it requires substantial investments in technology and infrastructure. The economic implications of this transition will be felt across various sectors, necessitating strategic planning and collaboration among stakeholders to ensure a smooth shift towards sustainable energy production (International Renewable Energy Agency, 2021)."),
                         
                         h4("Projected Increase in Production"),
                         p("Future projections indicate that primary energy production will continue to grow, particularly in developing regions. The International Energy Agency (IEA, 2021) forecasts global energy production to increase by nearly 30% by 2040, driven by population growth and rising energy demands. This growth will likely involve a mix of traditional fossil fuels and renewable energy sources as countries aim to balance energy needs with environmental goals (World Bank, 2020)."),
                         p("Technological advancements and improvements in energy efficiency will also influence future production patterns. As industries and consumers adopt more efficient practices, overall primary energy production may stabilize or even decline in some areas. However, ensuring that energy needs are met while minimizing environmental impacts remains a critical challenge for the future (OECD, 2021)."),
                         p("In summary, understanding the dynamics of primary energy production is essential for navigating the complexities of the global energy landscape. Stakeholders must balance economic growth with environmental sustainability, considering projected increases in energy production and the need for strategic investments in cleaner technologies (IEA, 2020).")                         
                         
                ),
                tabPanel("Consumption per capita", 
                         p("In this section, we are revising primary energy consumption per capita, analyzing its significance in understanding individual energy use and its implications for economic development. Per capita energy consumption reflects the average energy use of individuals in a country, serving as a crucial indicator of living standards and economic activity. Understanding these consumption patterns is vital for policymakers and economists as they address energy needs and environmental sustainability."),
                         
                         p("The following subsections delve into various aspects of primary energy consumption per capita, including its applications, economic relevance, leading consumer countries, environmental impacts, and future projections. By examining these topics, we gain insights into the factors driving energy consumption and the associated challenges and opportunities for sustainable development."),
                         
                         h4("Applications and Demand for Primary Energy"),
                         p("Primary energy is essential for a wide range of applications, from residential heating and cooling to industrial processes and transportation. In terms of per capita consumption, this energy serves as a direct indicator of individual energy needs and preferences. Higher per capita energy consumption is often associated with advanced economies, where individuals rely on various energy-intensive technologies to support their lifestyles (IEA, 2021)."),
                         p("In emerging economies, rapid urbanization and industrialization contribute to increasing per capita energy demand. As populations migrate to cities and living standards improve, the demand for electricity, heating, and transportation fuels rises significantly. This growing demand is often met by a combination of fossil fuels and renewable energy sources, reflecting the diverse energy portfolios of countries (World Bank, 2020)."),
                         p("Understanding the applications of primary energy on a per capita basis helps identify trends in energy efficiency and consumption patterns. It highlights the need for sustainable energy solutions that can support growing populations without compromising environmental integrity. As nations seek to balance economic growth with energy sustainability, the focus on per capita energy consumption will become increasingly important (OECD, 2021)."),
                         
                         h4("Economic Significance in the Value Chain"),
                         p("The economic implications of primary energy consumption per capita are profound, influencing production costs, consumer behavior, and national economic performance. Countries with high per capita energy consumption typically experience robust industrial activity, as energy is a critical input for manufacturing and service sectors. In contrast, nations with lower per capita consumption may face challenges in achieving economic development due to limited access to affordable energy (BP, 2021)."),
                         p("Investment in energy infrastructure is vital for enhancing per capita energy consumption, enabling countries to improve their energy efficiency and reduce costs. A well-developed energy sector can stimulate economic growth by attracting investments and creating jobs across various industries. However, disparities in energy consumption can lead to economic inequalities, underscoring the need for policies that promote equitable access to energy resources (International Energy Agency, 2021)."),
                         p("Moreover, the relationship between economic growth and per capita energy consumption is complex. While increased energy use can drive growth, it may also lead to higher environmental costs. Policymakers must balance these factors to foster sustainable economic development while minimizing the negative impacts associated with high energy consumption (OECD, 2020)."),
                         
                         h4("Leading Countries in Primary Energy Consumption per Capita"),
                         p("Countries with the highest per capita energy consumption often include industrialized nations with advanced economies. According to the International Energy Agency (IEA, 2021), the United States, Canada, and Australia are among the top consumers of primary energy per capita, primarily due to their energy-intensive lifestyles and economic structures. In contrast, developing countries typically have lower per capita consumption, reflecting their ongoing economic development and energy access challenges (World Bank, 2020)."),
                         p("Geographical factors and available resources also influence per capita energy consumption. Nations rich in natural resources, such as oil and natural gas, tend to exhibit higher per capita consumption levels. In addition, cultural factors and energy policies can shape consumption patterns, as governments may promote energy efficiency or encourage the use of renewable energy sources to reduce overall demand (OECD, 2021)."),
                         p("Understanding the variations in per capita energy consumption among different countries is crucial for addressing global energy challenges. As nations strive to improve living standards and economic development, analyzing these patterns can help inform energy policies and investments that promote sustainable growth (IEA, 2021)."),
                         
                         h4("Environmental Impact of Consumption"),
                         p("The environmental consequences of primary energy consumption per capita are significant and multifaceted. Increased energy use often correlates with higher greenhouse gas emissions, air pollution, and resource depletion. These environmental impacts can have serious implications for public health and ecosystems, necessitating a critical examination of energy consumption patterns (World Health Organization, 2021)."),
                         p("The economic implications of environmental degradation resulting from high per capita energy consumption can be profound. Poor air quality and environmental damage can lead to increased healthcare costs and reduced agricultural productivity, affecting overall welfare. Policymakers must implement strategies to mitigate these impacts while promoting sustainable energy consumption practices (OECD, 2020)."),
                         p("Transitioning to cleaner energy sources is essential for addressing the environmental challenges associated with high per capita energy consumption. As countries work towards decarbonizing their energy systems, they must balance the need for economic growth with the imperative of reducing environmental harm. Strategic investments in renewable energy and energy efficiency can play a pivotal role in achieving these objectives (International Renewable Energy Agency, 2021)."),
                         
                         h4("Projected Increase in Consumption per Capita"),
                         p("Future projections indicate that primary energy consumption per capita will continue to rise, particularly in developing regions. The International Energy Agency (IEA, 2021) forecasts an increase in global energy demand, driven by population growth, urbanization, and rising living standards. As these trends unfold, it is crucial for countries to adopt sustainable energy practices to meet their energy needs without compromising environmental integrity (World Bank, 2020)."),
                         p("Technological advancements and improvements in energy efficiency will also influence future per capita consumption patterns. As individuals and industries adopt more efficient technologies, overall energy consumption may stabilize or even decline in some areas. However, ensuring equitable access to energy resources remains a critical challenge for achieving sustainable development goals (OECD, 2021)."),
                         p("In summary, understanding the dynamics of primary energy consumption per capita is vital for addressing global energy challenges. Stakeholders must balance economic growth with environmental sustainability, considering projected increases in energy consumption and the need for strategic investments in cleaner technologies (IEA, 2020)."),                         
                         selectizeInput("paises_seleccionados_energia_per_capita", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(energia_capita)[-1], # Excludes the "Year" column
                                        selected = c("Mexico", "US", "Canada"), # Default selected countries
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_energia_capita")
                ),
                tabPanel("Oil - Brent Index", 
                         p("In this section, we are revising oil Brent prices, analyzing the factors that influence their fluctuations and their broader economic impact. Brent crude oil, a global benchmark for oil prices, plays a critical role in shaping energy markets, impacting producers, consumers, and entire economies. Understanding the dynamics behind oil Brent prices is crucial for stakeholders aiming to navigate the complexities of the energy sector."),
                         
                         p("The subsections below will discuss key determinants of Brent price levels, the economic consequences of price volatility, implications for producers, comparative advantages for oil-exporting and importing nations, and future projections. This analysis offers a comprehensive overview of how oil prices affect global economic stability and energy policy."),
                         
                         h4("Key Determinants of Oil Brent Prices"),
                         p("Several factors influence the level of oil Brent prices, including supply and demand fundamentals, geopolitical tensions, and market speculation. The Organization of the Petroleum Exporting Countries (OPEC) plays a significant role in adjusting oil production to influence prices, particularly in times of market instability (OPEC, 2021). Additionally, the global economic outlook affects demand, as periods of strong economic growth increase the need for oil, driving prices higher (IMF, 2021)."),
                         p("Geopolitical events, such as conflicts in key oil-producing regions or sanctions on oil-exporting countries, can lead to sudden supply disruptions, further impacting Brent prices. The interplay between political factors and market fundamentals creates a complex environment for price formation (Baffes, 2021). Moreover, technological advancements in oil extraction, such as shale oil production, have altered supply dynamics, leading to increased price competition in global markets (Hamilton, 2020)."),
                         p("Understanding these determinants is essential for predicting future price movements and managing risk in oil-dependent economies. Policymakers must monitor these variables to ensure energy security and maintain stable economic conditions, as fluctuations in oil prices can have far-reaching effects (World Bank, 2021)."),
                         
                         h4("Volatility and Economic Growth"),
                         p("Volatility in oil Brent prices can significantly affect economic growth, particularly in countries heavily reliant on oil exports or imports. For oil-exporting nations, a sudden drop in prices can lead to reduced revenues, budget deficits, and economic contraction. Conversely, price increases can boost growth by enhancing export revenues and supporting government spending (Hamilton, 2020)."),
                         p("For oil-importing countries, price volatility poses challenges as rising prices increase production costs, inflation, and reduce household purchasing power. This can slow down economic growth and hinder investment in key sectors. According to the International Energy Agency (2020), prolonged periods of price volatility can create uncertainty, leading to delays in investment decisions and economic stagnation."),
                         p("Managing the impact of price volatility is crucial for maintaining economic stability. Governments often use stabilization funds, hedging strategies, and energy policies to mitigate the adverse effects of price fluctuations and protect long-term economic growth (IMF, 2021)."),
                         
                         h4("Implications for Producers and Firms"),
                         p("Oil price volatility presents both opportunities and risks for oil producers and firms in related industries. When prices rise, oil producers can increase revenues, expand operations, and invest in new technologies. However, price drops can lead to reduced profits, cost-cutting measures, and delays in new projects, particularly for high-cost producers (Hamilton, 2020)."),
                         p("For firms outside the oil industry, fluctuating oil Brent prices can affect input costs, particularly in energy-intensive sectors like manufacturing, transportation, and logistics. Higher oil prices lead to increased operating costs, potentially reducing profitability and competitiveness (Baffes, 2021). On the other hand, lower oil prices may provide firms with cost savings, boosting margins and enabling them to pass on savings to consumers."),
                         p("Firms must adopt strategic approaches to manage the risks associated with oil price volatility. This includes diversifying energy sources, investing in energy efficiency, and adopting hedging strategies to protect against future price swings (World Bank, 2021)."),
                         
                         h4("Comparative Advantages for Net Producers and Importers"),
                         p("Countries that are net producers of oil enjoy a comparative advantage in the global energy market, particularly when oil prices are high. These countries can benefit from favorable terms of trade, increased foreign exchange earnings, and enhanced fiscal revenues, which can be invested in economic development and infrastructure projects (IMF, 2021). For oil-exporting nations like Saudi Arabia and Russia, sustained high oil prices are critical for maintaining economic stability."),
                         p("Net importers of oil, however, face challenges when oil prices rise, as higher import costs can lead to trade imbalances, inflationary pressures, and reduced economic growth. Countries like Japan and India, which rely heavily on oil imports, must navigate these challenges by diversifying energy sources and enhancing energy security (Hamilton, 2020)."),
                         p("In a globalized economy, the interplay between net oil producers and importers shapes international trade dynamics and energy diplomacy. Ensuring stable oil prices benefits both exporters and importers, fostering a more balanced and sustainable global economy (Baffes, 2021)."),
                         
                         h4("Future Projections for Oil Brent Prices"),
                         p("Looking ahead, oil Brent prices are expected to remain volatile due to ongoing uncertainty in global supply and demand dynamics. Factors such as the transition to renewable energy, technological advancements in oil extraction, and geopolitical risks will continue to influence price trends. The International Energy Agency (2021) forecasts that while demand for oil may slow in the coming decades, prices are likely to fluctuate as the market adjusts to these changes."),
                         p("The push towards renewable energy and the global shift towards decarbonization will also affect long-term oil price projections. As countries implement stricter environmental regulations and invest in cleaner energy alternatives, the demand for oil may decrease, putting downward pressure on prices (World Bank, 2021). However, short-term disruptions in supply or geopolitical tensions could still lead to significant price spikes, underscoring the need for effective risk management strategies."),
                         p("In conclusion, while future projections for oil Brent prices remain uncertain, stakeholders must prepare for a dynamic energy landscape. Policymakers and businesses alike will need to adapt to these evolving market conditions to ensure long-term stability and growth (Hamilton, 2020)."),
                         plotlyOutput("plot_brent")
                ),
                tabPanel("Natural Gas - Henry Hub Index", 
                         p("In this section, we are revising Natural Gas Henry Hub prices, analyzing the factors that influence their fluctuations and their broader economic impact. Henry Hub is a key benchmark for natural gas prices in the U.S. and globally, playing a pivotal role in the energy market. Understanding the drivers of these prices provides insights into the economic challenges and opportunities for various sectors, including energy, manufacturing, and consumer markets."),
                         
                         p("The following subsections will explore the determinants of Henry Hub price levels, the implications of price volatility on economic growth, the effects on producers and firms, and the comparative advantages for natural gas exporters and importers. Additionally, we will provide future projections for these prices, offering a comprehensive understanding of their role in global energy markets."),
                         
                         h4("Key Determinants of Natural Gas Henry Hub Prices"),
                         p("Several key factors determine the level of Henry Hub natural gas prices, including supply-demand balances, storage levels, weather conditions, and geopolitical events. Supply is influenced by production levels from U.S. shale basins, technological advancements in extraction, and policy decisions regarding drilling activities (EIA, 2021). On the demand side, industrial usage, electricity generation, and seasonal heating requirements drive consumption (IEA, 2021)."),
                         p("Natural gas storage levels also play a crucial role in price determination, as low storage can lead to price spikes, especially during winter months. Additionally, geopolitical factors such as trade disputes or sanctions on major gas-exporting nations can disrupt supply and influence prices (Baffes, 2021). Finally, fluctuations in oil prices often correlate with natural gas prices, particularly in regions where gas is an oil substitute (Hamilton, 2020)."),
                         p("Understanding these determinants is essential for managing price risk in natural gas markets, as fluctuations can have a broad impact on economic sectors, from manufacturing to household energy bills (World Bank, 2021)."),
                         
                         h4("Volatility and Economic Growth"),
                         p("Volatility in Natural Gas Henry Hub prices can have profound effects on economic growth, particularly in countries that rely heavily on gas for industrial processes and energy production. Rising prices can increase production costs for businesses, reduce consumer spending due to higher utility bills, and slow overall economic activity. Conversely, price drops can lower operational costs, stimulate economic activity, and benefit energy-dependent sectors (Hamilton, 2020)."),
                         p("For gas-exporting nations, price volatility can lead to revenue instability, affecting government budgets and economic planning. This is particularly true for countries where natural gas exports form a significant portion of national income. According to the International Energy Agency (2020), maintaining stable prices is essential for long-term investment and growth in energy infrastructure, as persistent volatility can deter investors and create uncertainty."),
                         p("Policymakers often implement strategies such as price caps, subsidies, or storage expansions to mitigate the negative effects of volatility. Stable natural gas prices support economic growth by ensuring affordability for consumers and predictability for producers (IMF, 2021)."),
                         
                         h4("Implications for Producers and Firms"),
                         p("Price volatility in the Henry Hub natural gas market presents significant challenges and opportunities for producers and firms. For gas producers, price spikes can lead to short-term profit boosts, encouraging increased production. However, sudden price drops can result in financial strain, particularly for high-cost producers who may need to cut back on investment or reduce production (Baffes, 2021)."),
                         p("For firms dependent on natural gas as an energy source, volatility can impact operational costs and profitability. Industries such as chemicals, steel, and electricity generation are particularly vulnerable, as rising gas prices increase input costs. These firms may respond by seeking alternative energy sources or improving energy efficiency to mitigate the impact (Hamilton, 2020)."),
                         p("Managing these risks is essential for both producers and consumers, with firms often using hedging strategies and long-term contracts to lock in prices and reduce exposure to volatile market conditions (World Bank, 2021)."),
                         
                         h4("Comparative Advantages for Net Producers and Importers"),
                         p("Countries that are net producers of natural gas, such as the United States and Russia, enjoy comparative advantages during periods of high prices, as increased exports bolster economic growth and enhance trade balances. These nations can leverage their natural gas resources to negotiate favorable terms in international markets and generate substantial revenues (IMF, 2021)."),
                         p("Net importers of natural gas, such as Japan and much of the European Union, face challenges when prices rise, as higher energy costs can lead to trade deficits, inflation, and reduced competitiveness in energy-intensive industries. These countries may implement policies to diversify their energy mix and reduce dependence on volatile gas imports (Baffes, 2021)."),
                         p("The global trade in natural gas is shaped by the interplay between net producers and importers, with price dynamics influencing geopolitical relations and trade agreements. Ensuring stable prices benefits both sides by promoting balanced economic growth and energy security (IEA, 2021)."),
                         
                         h4("Future Projections for Natural Gas Henry Hub Prices"),
                         p("The future trajectory of Henry Hub natural gas prices is likely to be influenced by a combination of supply-demand dynamics, environmental policies, and global energy transitions. As the world moves towards cleaner energy sources, demand for natural gas may fluctuate, affecting price trends. The International Energy Agency (2021) predicts that while natural gas will remain a key part of the global energy mix, its role may evolve as renewable energy capacity expands."),
                         p("Technological advancements in gas extraction and transportation, such as liquefied natural gas (LNG), could increase supply and lower costs in the coming years. However, short-term price spikes may still occur due to geopolitical tensions, extreme weather events, or unexpected supply disruptions (Hamilton, 2020)."),
                         p("In conclusion, stakeholders must prepare for a dynamic natural gas market where prices will likely remain volatile in the near term. Long-term investments in energy infrastructure and a focus on sustainability will be key factors shaping future price trends (World Bank, 2021)."),
                         plotlyOutput("plot_henry")
                )
              )
      ),
      
      tabItem(tabName = "carbon_real",
              h2("Coal"),
              tabsetPanel(
                tabPanel("Consumption", 
                         p("In this section, we will review coal consumption, exploring its applications, economic implications, and environmental impacts. Coal remains a critical energy source, with significant demand driven by various industrial processes. We will also highlight the countries that are the largest consumers of coal and provide projections for future consumption trends."),
                         p("Coal is primarily used for electricity generation and industrial processes, making it a vital part of the energy landscape. In many countries, coal serves as the backbone of energy production, facilitating economic growth. Additionally, we will examine the environmental implications of coal consumption and its effects on welfare. The demand for coal is projected to increase, reflecting its ongoing importance in the global energy mix."),
                         h4("Uses of Coal"),
                         p("Coal is predominantly used in electricity generation and as a key input in industrial processes, such as steel manufacturing. The high energy content and cost-effectiveness of coal make it a popular choice among energy producers, especially in developing countries where energy demand is rapidly increasing. As noted by the International Energy Agency (IEA, 2020), the ongoing reliance on coal for energy production is a significant driver of its continued demand, despite the rise of renewable energy sources."),
                         p("The versatility of coal also contributes to its demand, as it can be utilized in various forms, such as metallurgical coal for steel production and thermal coal for power generation. Economically, coal's affordability compared to other energy sources has made it a staple in energy markets, particularly in countries with abundant coal reserves (World Coal Association, 2019). The ongoing industrialization in regions like Asia further amplifies the demand for coal as a primary energy source."),
                         p("Overall, coal's role in global energy systems continues to be significant, as it supports not only electricity generation but also economic activities across various sectors. The demand for coal reflects broader trends in energy consumption patterns, highlighting its enduring relevance in the energy transition."),
                         h4("Economic Role in the Value Chain"),
                         p("In the coal value chain, the extraction and processing stages play a critical role in determining the overall economic viability of coal production. Mining companies, as the primary producers, influence market dynamics through their production decisions and operational efficiencies. As highlighted by Economista (2021), the profitability of coal mining is closely tied to market demand and global prices, which are influenced by a variety of economic factors, including fuel substitution and environmental policies."),
                         p("Coal's economic significance extends beyond production; it also creates jobs and contributes to local and national economies. For many regions, coal mining is a key economic driver, supporting livelihoods and infrastructure development. The World Bank (2022) emphasizes that the coal sector's contribution to GDP in coal-dependent economies can be substantial, although it varies significantly across different countries."),
                         p("Moreover, coal's position within the value chain is affected by its integration with other energy sources and the increasing competition from renewables. As markets evolve, the coal industry's ability to adapt and innovate will be crucial for maintaining its economic relevance."),
                         h4("Top Coal Consuming Countries"),
                         p("China, India, and the United States are among the largest consumers of coal globally. China's rapid industrialization and urbanization have led to unprecedented coal consumption, as it relies heavily on coal to meet its energy needs (IEA, 2021). India's growing energy demand, coupled with its abundant domestic coal reserves, further cements its position as a top consumer. These countries continue to prioritize coal in their energy strategies, often citing energy security and economic development as primary reasons."),
                         p("In contrast, developed nations are gradually shifting away from coal towards cleaner energy sources due to environmental concerns and regulatory pressures. However, in emerging economies, coal consumption is projected to remain high, driven by population growth and industrial activity. As indicated by Economista (2020), these trends highlight the differing approaches to energy consumption based on economic maturity and resource availability."),
                         p("Additionally, the geographic distribution of coal resources influences consumption patterns, as countries with rich coal deposits can utilize this resource more effectively. This disparity creates a dynamic global coal market where demand continues to shape economic policies and international relations."),
                         h4("Environmental Impact and Economic Implications"),
                         p("Coal consumption has significant environmental consequences, contributing to air pollution and greenhouse gas emissions. These impacts pose challenges to global efforts aimed at achieving sustainability and mitigating climate change. The World Health Organization (WHO, 2020) estimates that air pollution from coal combustion leads to millions of premature deaths annually, raising questions about the long-term viability of coal as an energy source."),
                         p("Economically, the environmental costs associated with coal consumption can outweigh its benefits. Governments are increasingly recognizing the need to balance economic growth with environmental sustainability, often leading to regulatory measures that affect the coal industry. Economista (2021) highlights that as countries invest in cleaner technologies and renewable energy sources, the economic implications for coal-dependent regions could be substantial, impacting employment and local economies."),
                         p("The transition towards sustainable energy sources may lead to a decrease in coal consumption, prompting a reevaluation of energy policies. Countries that fail to adapt may face economic challenges as global energy markets evolve. Understanding the environmental implications of coal consumption is essential for ensuring long-term economic welfare and fostering sustainable development."),
                         h4("Future Projections for Coal Consumption"),
                         p("Projections for coal consumption indicate a complex future influenced by a range of factors, including energy policies, technological advancements, and market dynamics. While some forecasts suggest a gradual decline in coal use in developed nations, emerging economies are expected to continue increasing their coal consumption due to rising energy demands (IEA, 2021). The International Renewable Energy Agency (IRENA, 2021) anticipates that while global coal consumption may plateau, it will remain a significant energy source in certain regions."),
                         p("The economic implications of these projections are considerable, as countries may need to balance coal reliance with commitments to reduce carbon emissions. As coal transitions towards a more competitive stance with renewables, investments in clean coal technologies may become essential for maintaining its role in the energy mix (World Bank, 2022)."),
                         p("Overall, the future of coal consumption is uncertain and will be shaped by a multitude of economic, environmental, and political factors. Understanding these dynamics will be crucial for stakeholders in the energy sector as they navigate the evolving landscape of global energy consumption."),
                         selectizeInput("paises_seleccionados_coal_cons", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(coal_cons)[-1], # Excludes the "Year" column
                                        selected = c("Mexico", "US", "Canada"), # Default selected countries
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_coal_cons")
                ),
                tabPanel("Production", 
                         p("In this section, we are revising coal production, highlighting its significance in energy generation and industrial processes. Coal remains a vital resource, contributing to economic development in various countries, despite the shift towards renewable energy sources. We will explore the uses of coal in production, its value chain implications, leading producers, environmental impacts, and future projections."),
                         p("Understanding coal production's role is crucial for assessing energy policies and investment strategies. The sections below provide insights into the demand for coal, its economic relevance in the value chain, the countries leading in production, the environmental challenges it poses, and the expected trends in coal production in the coming years."),
                         
                         h4("Coal Usage in Production"),
                         p("Coal is predominantly used in energy generation and various industrial processes. It serves as a primary fuel source for electricity production, especially in countries with abundant reserves. Moreover, coal is integral to steel manufacturing through its use in blast furnaces, which transforms iron ore into steel. The demand for coal by firms is driven by its cost-effectiveness and availability, making it a preferred choice for industries seeking reliable energy sources (IEA, 2020)."),
                         p("In addition to power generation and steel production, coal is also utilized in cement manufacturing and chemical production, serving as a feedstock for numerous chemical processes. The versatility of coal in various sectors contributes to its sustained demand, particularly in developing economies where infrastructure development is crucial. As global energy needs continue to rise, coal remains a key component in the industrial landscape, providing the energy necessary for growth and development (OECD, 2019)."),
                         p("Furthermore, advancements in clean coal technologies are enhancing the efficiency and environmental performance of coal usage. Innovations such as carbon capture and storage (CCS) aim to mitigate the adverse effects of coal combustion, thus extending its viability as an energy source. Companies that invest in these technologies can maintain their competitive edge while addressing environmental concerns, illustrating the dynamic relationship between energy production and sustainability (McKinsey & Company, 2021)."),
                         
                         h4("Economic Implications in the Value Chain"),
                         p("In the production side of the value chain, coal is crucial in energy-intensive industries, affecting pricing and competitiveness. The extraction, transportation, and processing of coal generate substantial economic activity and employment opportunities. Countries that efficiently manage coal resources can lower energy costs, enhancing their industrial output and overall economic performance (World Bank, 2019)."),
                         p("Moreover, coal production contributes significantly to local economies through job creation and infrastructure development. The coal industry supports a wide range of jobs, from mining to transportation and processing, which can have multiplier effects on surrounding communities. This economic activity is vital for regions heavily reliant on coal, as it sustains livelihoods and contributes to regional development (International Energy Agency, 2020)."),
                         p("However, fluctuations in global coal prices can impact economic stability in coal-dependent regions. Price volatility can result from changes in demand, regulatory shifts, and competition from alternative energy sources. Therefore, diversifying energy portfolios and investing in renewable alternatives are crucial strategies for mitigating economic risks associated with coal reliance (BP, 2021)."),
                         
                         h4("Leading Coal Producing Countries"),
                         p("China, the United States, and India are the top coal producers globally, primarily due to their high energy demands and industrial activities. China's extensive coal mining infrastructure supports its rapid economic growth and energy security, while the U.S. benefits from advanced technologies that optimize production efficiency. India's growing economy and reliance on coal for electricity generation also contribute significantly to its production levels (BP, 2021)."),
                         p("These countries' substantial coal production not only fulfills domestic energy requirements but also plays a crucial role in global coal markets. As major exporters, they influence pricing and supply chains, affecting economies worldwide. The ability of these nations to adapt to changing energy policies and market conditions will be vital in shaping future coal production trends (IEA, 2020)."),
                         p("Additionally, emerging economies in Southeast Asia and Africa are increasing their coal production to meet rising energy demands. These nations view coal as a necessary component of their energy strategies, particularly as they work to achieve economic growth and improve living standards. However, balancing coal production with environmental considerations remains a significant challenge (UNEP, 2020)."),
                         
                         h4("Environmental Impact of Coal Production"),
                         p("Coal production poses significant environmental challenges, including air and water pollution and greenhouse gas emissions. The extraction process can lead to habitat destruction and biodiversity loss, while burning coal contributes to climate change, affecting global welfare. Policymakers face the challenge of balancing economic benefits against environmental sustainability, emphasizing the need for cleaner alternatives (UNEP, 2020)."),
                         p("Furthermore, communities near coal production sites often experience adverse health effects due to pollution. Respiratory diseases and other health issues are prevalent in areas where coal mining and combustion are concentrated. This raises ethical concerns regarding the health and well-being of populations living in proximity to coal operations, necessitating stronger regulations and cleaner technologies (World Health Organization, 2021)."),
                         p("Despite the environmental challenges, coal production remains economically viable for many regions. Governments may find it difficult to transition away from coal due to its economic significance, particularly in areas where employment relies heavily on the coal industry. Therefore, fostering a just transition to cleaner energy sources is essential to mitigate the economic impacts on affected communities (International Labour Organization, 2020)."),
                         
                         h4("Future Projections for Coal Production"),
                         p("Coal production is expected to face increasing scrutiny as countries commit to reducing carbon emissions. Despite short-term demand in developing nations, long-term projections indicate a gradual decline in coal's share of the energy mix, driven by renewable energy adoption and technological advancements. Transition strategies will be crucial for coal-dependent economies to adapt and ensure sustainable development (IEA, 2021)."),
                         p("Many countries are implementing policies to phase out coal use and transition towards cleaner energy sources. These initiatives often aim to reduce greenhouse gas emissions and combat climate change, highlighting the importance of diversifying energy portfolios. As countries invest in renewable energy technologies, the coal industry must adapt to remain relevant in the evolving energy landscape (OECD, 2021)."),
                         p("In conclusion, while coal production will likely remain significant in the short term, the long-term outlook is uncertain. Factors such as technological advancements, regulatory changes, and shifting public perceptions will shape the future of coal. Stakeholders must navigate these changes strategically to ensure a sustainable energy future that balances economic and environmental concerns (McKinsey & Company, 2021)."),
                         selectizeInput("paises_seleccionados_coal_prod", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(coal_prod)[-1], # Excludes the "Year" column
                                        selected = c("Mexico", "US", "Canada"), # Default selected countries
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_coal_prod") # Production graph
                ),
                tabPanel("Prices", 
                         p("In this section, we are revising coal prices, analyzing the factors that influence their fluctuations and implications for the global economy. Coal prices are shaped by various determinants, including supply and demand dynamics, geopolitical factors, and market speculation. Understanding these elements is essential for stakeholders in the energy sector and policymakers aiming to create stable economic environments."),
                         p("The sections below provide insights into the key determinants of coal prices, the impact of price volatility on economic growth, implications for producers and firms, comparative advantages for net producers and importers, and future projections for coal prices. By examining these topics, we can better grasp the complexities of coal pricing and its broader economic implications."),
                         
                         h4("Key Determinants of Coal Prices"),
                         p("Coal prices are influenced by various factors, including production costs, demand fluctuations, and global market conditions. The cost of extraction, transportation, and processing plays a significant role in determining the price of coal, with higher production costs often leading to increased prices for consumers. Additionally, geopolitical events, such as trade disputes and regulatory changes, can create sudden shifts in supply and demand, impacting coal prices globally (IEA, 2020)."),
                         p("Moreover, demand for coal is driven by economic growth and energy requirements in industrial sectors. As countries expand their manufacturing capabilities, the demand for energy, particularly from coal, increases. For instance, rapid industrialization in emerging economies has resulted in a heightened demand for coal, contributing to price fluctuations in the global market (World Bank, 2019)."),
                         p("Lastly, speculative trading in coal markets can lead to significant price volatility. Traders and investors react to market signals, geopolitical tensions, and policy announcements, leading to sudden spikes or drops in coal prices. This speculation adds an additional layer of complexity to coal pricing, making it challenging for producers and consumers to anticipate future costs (BP, 2021)."),
                         
                         h4("Effects of Volatility on Economic Growth"),
                         p("Volatility in coal prices can have profound effects on economic growth, particularly in coal-dependent economies. Sudden price increases can lead to higher energy costs for industries, reducing profitability and potentially stifling growth. Conversely, significant price drops may undermine investments in coal production, leading to supply shortages and economic instability in regions reliant on coal (IEA, 2021)."),
                         p("The uncertainty surrounding coal prices can also affect long-term planning for businesses and governments. Firms may hesitate to invest in new projects or technologies due to unpredictable costs, limiting economic expansion. Moreover, policymakers must navigate these fluctuations to create stable economic environments that encourage investment and growth (OECD, 2020)."),
                         p("Furthermore, the volatility of coal prices can impact consumer behavior and overall economic confidence. Rising prices can lead to inflationary pressures, affecting consumer spending and potentially leading to slower economic growth. Thus, managing coal price volatility is crucial for maintaining economic stability in coal-dependent regions (McKinsey & Company, 2021)."),
                         
                         h4("Implications for Producers and Firms"),
                         p("For producers, volatility in coal prices can present both challenges and opportunities. On one hand, significant price fluctuations can disrupt revenue streams and operational planning. Producers may find it difficult to manage costs effectively, impacting their competitiveness in the global market. On the other hand, savvy producers can capitalize on price surges by adjusting production strategies to maximize profits during high-demand periods (World Bank, 2019)."),
                         p("Moreover, firms reliant on coal as a primary energy source must develop strategies to mitigate risks associated with price volatility. This may involve diversifying energy sources or investing in energy-efficient technologies to reduce dependence on coal. Companies that effectively manage their exposure to coal price fluctuations can enhance their resilience and ensure long-term sustainability (IEA, 2020)."),
                         p("In addition, the strategic responses of producers to price volatility can significantly influence market dynamics. Producers that adapt quickly to changing market conditions can gain a competitive advantage, while those that fail to respond effectively may struggle to maintain market share. Therefore, understanding price trends and developing robust strategies is essential for producers navigating the complexities of coal pricing (McKinsey & Company, 2021)."),
                         
                         h4("Comparative Advantages for Producers and Importers"),
                         p("Net producers of coal enjoy comparative advantages in pricing due to their ability to control production costs and optimize supply chains. These advantages often result in lower prices for domestic consumers and increased competitiveness in international markets. Countries with abundant coal reserves, such as Australia and the United States, can leverage their resources to maintain favorable pricing structures (BP, 2021)."),
                         p("In contrast, net importers face challenges in managing coal prices due to their dependence on external markets. Importing countries often encounter higher prices due to transportation costs and tariffs, making it essential to negotiate favorable trade agreements. Consequently, net importers may experience economic pressures that influence energy policies and investment strategies (OECD, 2020)."),
                         p("Furthermore, the dynamics of coal pricing can lead to geopolitical tensions, particularly when countries compete for market share. The interplay between net producers and importers highlights the importance of strategic partnerships and investments in energy infrastructure to ensure stable access to coal. Understanding these relationships is critical for policymakers aiming to create resilient energy systems that balance domestic needs with international market dynamics (IEA, 2020)."),
                         
                         h4("Expected Projections for Coal Prices"),
                         p("Future projections for coal prices indicate a complex landscape shaped by various factors, including global energy transitions and regulatory changes. While short-term demand may remain strong in some regions, the long-term outlook suggests a potential decline in coal prices as renewable energy sources gain traction. Analysts predict that increasing investments in clean technologies will shift energy markets, leading to reduced reliance on coal (IEA, 2021)."),
                         p("Moreover, government policies aimed at reducing carbon emissions are likely to influence coal pricing dynamics. As countries commit to sustainable energy goals, coal's role in the energy mix may diminish, affecting its market value. This transition presents both challenges and opportunities for stakeholders in the coal industry as they navigate evolving regulatory frameworks (OECD, 2021)."),
                         p("In conclusion, while coal prices are expected to remain volatile in the short term, the long-term projections indicate a potential shift away from coal dependence. Stakeholders must adapt to these changes to remain competitive in the evolving energy landscape, emphasizing the need for strategic investments and sustainable practices (McKinsey & Company, 2021)."),
                         selectizeInput("anio_seleccionado_precio_coal", 
                                        label = "Select the year:",
                                        choices = unique(precio_coal$Año), 
                                        selected = unique(precio_coal$Año)[1] 
                         ),
                         plotlyOutput("plot_precio_coal")
                )
              )
      ),
      tabItem(tabName = "gas_natural",
              h2("Carbon Dioxide Emissons"),
              tabsetPanel(
                tabPanel("From Energy Consumption", 
                         p("In this section, we are revising Carbon Emissions from energy consumption, an essential aspect of evaluating energy sustainability and its environmental impacts. Carbon emissions from energy consumption are a significant contributor to climate change, affecting global temperatures and weather patterns. By understanding the sources and trends of these emissions, we can assess the effectiveness of energy policies and the progress toward sustainability goals."),
                         
                         p("The following subsections explore the relevance of carbon emissions as a proxy for energy sustainability, the economic implications of high emissions, and the countries leading in low emissions through clean energy practices. We will also discuss the relationship between carbon emissions and economic activity, and project future trends in emissions across different nations. This analysis aims to provide a comprehensive overview of how carbon emissions reflect broader economic and environmental challenges (IPCC, 2022)."),
                         
                         h4("Significance as a Sustainability Proxy"),
                         p("Carbon emissions from energy consumption serve as a crucial indicator of energy sustainability. As countries strive to meet their energy needs while reducing their carbon footprint, emissions data can reflect the effectiveness of policies promoting renewable energy and energy efficiency (IEA, 2023)."),
                         p("High carbon emissions often signal an over-reliance on fossil fuels, suggesting a need for structural changes in energy production and consumption patterns. As noted by economist Stern (2007), transitioning to low-carbon energy sources is essential for achieving long-term sustainability goals, ultimately benefiting both the environment and the economy."),
                         
                         h4("Economic Implications of High Emissions"),
                         p("High carbon emissions from energy consumption have significant economic implications, particularly concerning environmental degradation and climate change. The costs associated with climate-related disasters, such as extreme weather events and rising sea levels, can severely impact national economies and global markets (World Bank, 2022)."),
                         p("Furthermore, economists argue that countries with high emissions may face increased regulatory pressures and potential penalties, leading to higher operational costs for businesses. Addressing these emissions through effective policies can create economic opportunities in renewable energy sectors while mitigating climate-related risks (IPCC, 2022)."),
                         
                         h4("Countries Leading in Low Emissions"),
                         p("Countries with low carbon emissions from energy consumption often utilize clean energy sources, such as wind, solar, and hydroelectric power. For instance, nations like Sweden and Denmark have invested significantly in renewable energy infrastructure, resulting in reduced reliance on fossil fuels (IEA, 2023)."),
                         p("These countries exemplify how clean energy generation can lead to lower emissions while maintaining economic growth. The transition to renewable energy not only mitigates environmental impacts but also promotes energy security and long-term sustainability (Stern, 2007)."),
                         
                         h4("Carbon Emissions and Economic Activity"),
                         p("Carbon emissions from energy consumption can also serve as a proxy for economic activity. Higher emissions are often associated with increased industrial output and economic growth, but this relationship can be deceptive (World Bank, 2022)."),
                         p("Countries that achieve high levels of economic development while maintaining low emissions illustrate the potential for sustainable growth. For instance, innovations in energy-efficient technologies and shifts toward sustainable practices can enable nations to decouple economic growth from carbon emissions, aligning with environmental, social, and governance (ESG) principles (IEA, 2023)."),
                         
                         h4("Future Projections for Emissions"),
                         p("Future projections for carbon emissions from energy consumption indicate both challenges and opportunities. As countries commit to net-zero targets, shifts in energy consumption patterns are expected, particularly in transitioning economies (IPCC, 2022)."),
                         p("Analysts predict that technological advancements and increased adoption of renewables will contribute to significant reductions in emissions. However, achieving these targets will require coordinated global efforts and substantial investments in clean energy technologies to ensure a sustainable energy future (World Bank, 2022)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(carbon_dioxide)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_carbon_dioxide")
                ),
                tabPanel("From Fossil Fuel Flaring", 
                         p("In this section, we are revising Carbon Emissions from fossil fuel flaring, an often-overlooked aspect of the energy sector that contributes significantly to greenhouse gas emissions. Flaring occurs when natural gas is burned off at oil extraction sites, releasing carbon dioxide and other pollutants into the atmosphere. This practice not only represents wasted resources but also highlights inefficiencies in the energy industry that can undermine sustainability efforts globally."),
                         
                         p("The following subsections will discuss the relevance of carbon emissions from flaring as an indicator of energy sustainability, the economic implications of high emissions, and the countries that successfully minimize these emissions through clean energy solutions. Furthermore, we will explore how emissions from flaring relate to overall economic activity and project future trends in carbon emissions across various countries. Understanding these dynamics is essential for developing effective strategies to reduce carbon footprints and mitigate climate change (IEA, 2022)."),
                         
                         h4("Significance as a Sustainability Indicator"),
                         p("Carbon emissions from fossil fuel flaring serve as a vital proxy for evaluating energy sustainability. High levels of flaring can indicate inefficiencies in energy production and highlight the need for improved technologies and practices (World Bank, 2022). By tracking emissions from flaring, stakeholders can better assess the effectiveness of regulations and policies aimed at reducing carbon footprints."),
                         p("Furthermore, economist Pizer (2018) emphasizes that minimizing flaring is crucial for achieving climate goals. Transitioning to cleaner energy practices not only reduces emissions but also enhances resource utilization, supporting the broader objectives of sustainable development and climate resilience."),
                         
                         h4("Economic Implications of High Emissions"),
                         p("High carbon emissions from fossil fuel flaring have profound economic implications, particularly concerning environmental degradation and public health. These emissions contribute to climate change, leading to increased costs associated with natural disasters, health care, and infrastructure damage (IPCC, 2021)."),
                         p("Additionally, the economic burdens faced by countries with high flaring rates may result in significant liabilities. As noted by economist Stern (2007), investing in clean technologies can mitigate these risks and create economic opportunities in the renewable energy sector, ultimately benefiting both the environment and the economy."),
                         
                         h4("Countries Minimizing Flaring Emissions"),
                         p("Countries with low carbon emissions from fossil fuel flaring typically implement advanced technologies and effective regulations to minimize gas flaring. For example, Norway has successfully reduced flaring through strict regulations and innovative gas capture technologies, demonstrating how policy can drive sustainable practices (IEA, 2022)."),
                         p("These nations exemplify how transitioning to clean energy sources, such as wind and solar, can lead to significantly reduced emissions from fossil fuel operations. Their experiences provide valuable insights into the effective management of energy resources while promoting environmental sustainability (World Bank, 2022)."),
                         
                         h4("Flaring Emissions and Economic Activity"),
                         p("Carbon emissions from fossil fuel flaring also correlate with economic activity. In regions with high oil production, significant flaring may occur, indicating inefficient resource management (IPCC, 2021). Conversely, countries achieving economic growth alongside low flaring emissions demonstrate that sustainable practices can lead to positive economic outcomes."),
                         p("Achieving high levels of economic development while minimizing emissions from flaring reflects a successful transition toward sustainability. Implementing policies aligned with environmental, social, and governance (ESG) principles can foster economic growth while addressing climate challenges (Pizer, 2018)."),
                         
                         h4("Future Projections for Flaring Emissions"),
                         p("Future projections for carbon emissions from fossil fuel flaring suggest a complex landscape. While efforts to reduce flaring are increasing globally, challenges remain in achieving consistent compliance across the industry (IEA, 2022)."),
                         p("Analysts anticipate that technological advancements and stricter regulations will contribute to reduced flaring emissions in the coming years. However, realizing these reductions will require sustained commitment from governments and industry stakeholders to promote cleaner energy practices and support sustainable development (World Bank, 2022)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(co2_quema)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_co2_quema")
                ),
                tabPanel("From Natural Gas Flaring", 
                         p("In this section, we are revising Carbon Emissions from natural gas flaring, an important aspect of the energy sector that contributes significantly to global greenhouse gas emissions. Flaring occurs when excess natural gas, often a byproduct of oil extraction, is burned off due to a lack of infrastructure for capturing and transporting it. This practice not only represents a waste of a valuable resource but also poses significant environmental challenges, as it releases carbon dioxide and other harmful pollutants into the atmosphere (IEA, 2021)."),
                         
                         p("The subsequent subsections will delve into the relevance of natural gas flaring emissions as an indicator of energy sustainability, examine the economic implications of high emissions, and highlight countries successfully reducing these emissions through clean energy strategies. Additionally, we will discuss how these emissions correlate with economic activity and offer projections for future trends in carbon emissions from flaring. Understanding these dynamics is crucial for developing effective policies aimed at reducing carbon footprints and promoting sustainable energy practices (World Bank, 2022)."),
                         
                         h4("Importance as an Energy Sustainability Indicator"),
                         p("Carbon emissions from natural gas flaring are a key proxy for assessing energy sustainability. High flaring rates can indicate inefficiencies in energy production and a failure to capture valuable resources, which can hinder overall sustainability efforts (IPCC, 2021). Monitoring flaring emissions enables policymakers to identify areas needing improvement and implement strategies to enhance resource utilization."),
                         p("Economist Kauffman (2019) notes that reducing flaring is essential for achieving climate goals. By minimizing emissions from flaring, countries can improve their sustainability profiles, contribute to climate change mitigation, and foster a more resilient energy sector."),
                         
                         h4("Economic Implications of High Emissions"),
                         p("High carbon emissions from natural gas flaring carry significant economic implications, particularly concerning environmental degradation and climate change impacts. These emissions contribute to global warming, which can exacerbate natural disasters and increase public health costs, straining national economies (Stern, 2007)."),
                         p("Moreover, the economic ramifications for countries heavily reliant on fossil fuels can be severe, as they face liabilities associated with climate change impacts. Transitioning to cleaner technologies can mitigate these risks, allowing countries to capitalize on opportunities in the renewable energy sector (Pizer, 2018)."),
                         
                         h4("Countries Achieving Low Flaring Emissions"),
                         p("Countries with low carbon emissions from natural gas flaring often adopt stringent regulations and invest in technology to capture and utilize excess gas. Norway, for example, has established a robust regulatory framework that has significantly reduced flaring through effective gas capture practices (IEA, 2021)."),
                         p("These nations exemplify how a commitment to clean energy solutions, such as wind and solar power, can substantially lower emissions from natural gas flaring. Their experiences provide valuable insights into how proactive policies can enhance sustainability and foster economic growth (World Bank, 2022)."),
                         
                         h4("Flaring Emissions and Economic Activity"),
                         p("Carbon emissions from natural gas flaring are closely linked to overall economic activity. In regions where natural gas production is high, significant flaring may occur, indicating inefficient resource management practices (IPCC, 2021). Conversely, countries that manage to grow economically while keeping flaring emissions low demonstrate that sustainable practices can coexist with economic growth."),
                         p("Achieving high levels of economic development alongside low carbon emissions from flaring reflects a successful transition toward sustainability. As noted by economist Kauffman (2019), effective policies aligned with environmental, social, and governance (ESG) principles can drive this positive change."),
                         
                         h4("Future Projections for Flaring Emissions"),
                         p("Future projections for carbon emissions from natural gas flaring indicate both challenges and opportunities. While efforts to reduce flaring emissions are on the rise, consistent compliance across the industry remains a hurdle (IEA, 2021)."),
                         p("Analysts predict that advancements in technology and stricter regulatory frameworks will contribute to further reductions in emissions over the coming years. However, achieving these targets will require a concerted effort from governments and industry stakeholders to prioritize sustainable energy practices (World Bank, 2022)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(gas_quema)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_gas_quema")
                )
              )
      ),
      
      tabItem(tabName = "petroleo",
              h2("Oil"),
              tabsetPanel(
                tabPanel("Reserves", 
                         p("In this section, we are revising Oil reserves, which play a critical role in the global energy landscape. Oil reserves serve as a vital source of energy and raw materials, influencing both production and consumption patterns worldwide. This analysis will cover the relevance of oil reserves, their economic implications, the countries with the largest reserves, storage capacities, and future projections for oil reserves."),
                         
                         p("The subsections will explore how oil reserves are fundamental for energy production and consumption, impacting everything from energy prices to national security. We will examine the economic implications of these reserves, particularly concerning the depletion of resources and its effect on global markets. Additionally, we will highlight the countries with the most substantial oil reserves and the reasons behind their endowments, along with the importance of storage capacity for economic stability and growth (BP, 2023)."),
                         
                         h4("Relevance of Oil Reserves"),
                         p("Oil reserves are crucial for energy production and consumption, significantly influencing both sectors. On the production side, these reserves provide a stable source of energy that powers industries, transportation, and heating, making them essential for economic development. The availability of oil reserves affects energy prices and supply stability, which are critical for various industries and economic activities (IEA, 2022)."),
                         p("In terms of consumption, oil remains one of the primary energy sources globally, providing fuel for vehicles, electricity generation, and industrial processes. As many countries depend heavily on oil, fluctuations in reserves can lead to significant impacts on energy security and economic stability. Thus, understanding the relevance of oil reserves is crucial for policymakers and businesses operating in the energy sector (World Bank, 2021)."),
                         
                         h4("Economic Implications of Reserves"),
                         p("The economic implications of oil reserves are profound, particularly concerning the potential depletion of these resources. As oil reserves are consumed, the remaining supply can become more costly to extract, leading to higher energy prices for consumers and businesses. Economists argue that managing oil reserves effectively is crucial for maintaining energy prices and overall economic stability (Smith, 2020)."),
                         p("Additionally, the runoff of reserves can impact national economies, particularly for countries heavily reliant on oil exports. A decrease in available reserves may lead to reduced export revenues, negatively affecting government budgets and social programs. Therefore, sustainable management of oil reserves is vital for long-term economic health and energy security (BP, 2023)."),
                         
                         h4("Countries with Significant Reserves"),
                         p("Countries with the largest oil reserves play a crucial role in the global energy market. Nations like Venezuela, Saudi Arabia, and Canada possess substantial reserves due to favorable geological formations and investments in exploration and extraction technologies. These countries have leveraged their oil reserves for economic growth and geopolitical influence, often controlling significant portions of the global oil supply (IEA, 2022)."),
                         p("Moreover, geopolitical factors influence the distribution of oil reserves. Countries with abundant oil reserves can wield considerable power in international relations and energy markets. Understanding the dynamics of oil reserves is essential for policymakers and firms involved in the energy sector, as it shapes energy security and economic strategies (World Bank, 2021)."),
                         
                         h4("Storage Capacity and Economic Implications"),
                         p("Oil reserves storage capacity is crucial for balancing supply and demand fluctuations, particularly during periods of increased consumption. Increasing storage capacity can enhance energy security by allowing countries to manage excess production and meet consumption needs during high-demand seasons. Economists argue that robust storage capabilities lead to more stable prices and reduced market volatility in the oil sector (Smith, 2020)."),
                         p("Furthermore, improved storage facilities can attract investments in the energy sector, creating jobs and fostering economic growth. By ensuring that oil is available when needed, countries can better support their industrial base and maintain competitive energy pricing for consumers, ultimately benefiting their economies (BP, 2023)."),
                         
                         h4("Future Projections for Oil Reserves"),
                         p("Projections for oil reserves indicate a complex future influenced by various factors, including technological advancements and shifting energy policies. As countries increasingly focus on renewable energy sources, the demand for oil may shift, impacting future exploration and development efforts. However, emerging markets may continue to drive demand for oil, complicating the overall outlook (IEA, 2022)."),
                         p("Additionally, ongoing investments in oil extraction technologies are likely to extend the life of existing reserves, contributing to energy security. Analysts suggest that as nations strive to balance energy needs with environmental concerns, oil will remain a critical component of the energy mix in the coming decades (World Bank, 2021)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(petroleo_reservas)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_petroleo_reservas")
                ),
                tabPanel("Production", 
                         p("In this section, we are revising Oil production, which remains a cornerstone of the global energy landscape. Oil is essential for powering industries, transportation, and manufacturing, making it a critical resource for global economic growth. We will delve into the reasons why oil is in high demand by firms, the parts of the value chain where it plays a crucial role, and which countries are the largest producers."),
                         
                         p("Additionally, we will assess the environmental impact of oil production and its economic implications for global welfare. Finally, we will explore future projections for oil production, considering geopolitical factors, technological advances, and global energy transitions."),
                         
                         h4("Oil in Production: Demand by Firms"),
                         p("Oil is widely used in industrial production, especially in sectors such as transportation, petrochemicals, and manufacturing. Companies rely on oil for its energy density and versatility, as it can be refined into various fuels and chemicals. This high demand is fueled by oil's central role in powering machinery, manufacturing goods, and enabling global logistics (IEA, 2021)."),
                         p("Oil also serves as a feedstock for the chemical industry, where it is used to produce plastics, fertilizers, and synthetic materials, all of which are critical for industrial processes (Hamilton, 2019). This versatility makes oil indispensable to firms across multiple sectors (World Bank, 2020)."),
                         p("Furthermore, the stability of oil supply has long been a strategic priority for companies aiming to manage production costs and ensure steady operations (Smith, 2020)."),
                         
                         h4("Economic Role in the Production Value Chain"),
                         p("Oil is predominantly used in the upstream and midstream segments of the production value chain. In the upstream sector, firms invest heavily in exploration and extraction technologies to access oil reserves, which represent a significant portion of global capital expenditure (IMF, 2020)."),
                         p("Midstream, oil is transported via pipelines, ships, and storage facilities, making infrastructure investments crucial to ensuring that oil reaches refineries and markets efficiently (Smith, 2020)."),
                         p("Downstream, oil is refined into products such as gasoline, diesel, and jet fuel, supporting key industries and maintaining economic growth (Hamilton, 2019)."),
                         
                         h4("Top Oil Producing Countries"),
                         p("The largest oil producers globally are the United States, Saudi Arabia, and Russia, each benefiting from vast reserves and advanced extraction technologies. The U.S. has seen rapid growth in oil production due to shale oil extraction, while Saudi Arabia and Russia dominate with their conventional oil fields (IEA, 2021)."),
                         p("These countries not only hold significant reserves but also invest heavily in production infrastructure and technologies, allowing them to lead global output (Smith, 2020)."),
                         p("Their geopolitical influence also plays a key role in shaping global oil supply and prices, impacting markets worldwide (Hamilton, 2019)."),
                         
                         h4("Environmental Impact and Economic Implications"),
                         p("Oil production has a substantial environmental impact, contributing to carbon emissions and air pollution. The extraction and refining processes also lead to ecosystem disruption and water contamination (World Bank, 2020). However, oil remains critical for energy security and economic stability, especially in developing regions reliant on oil revenue."),
                         p("Efforts to balance oil production with environmental sustainability include carbon capture technologies and regulations aimed at reducing emissions (Smith, 2020). Economically, oil production supports employment, energy supply security, and industrial growth, although these benefits must be weighed against environmental costs (Hamilton, 2019)."),
                         
                         h4("Future Projections for Oil Production"),
                         p("Global oil production is expected to face both growth and challenges in the coming decades. While demand for oil remains robust, especially in emerging markets, the global shift towards cleaner energy sources and stricter environmental policies may limit future production growth (IEA, 2021)."),
                         p("Technological advancements in extraction methods, as well as political stability in oil-rich regions, will play key roles in determining the future trajectory of oil production. The energy transition could also lead to shifts in global supply chains, with more emphasis on reducing carbon footprints (Smith, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(petroleo_produccion)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_petroleo_produccion")
                ),
                tabPanel("Consumption", 
                         p("In this section, we are revising Oil consumption, exploring the reasons behind its high demand and examining the key factors driving its use across various sectors. Oil consumption plays a critical role in the global economy, as it powers industries, transportation, and electricity generation. This analysis will provide insights into how oil consumption patterns affect economic growth and the challenges posed by environmental concerns."),
                         
                         p("The following subsections will focus on the primary uses of oil, the value chain where it is most economically significant, the leading oil-consuming countries, the environmental impacts of oil consumption, and future projections of demand. By understanding these elements, we can better grasp the broader implications of oil as a fundamental resource in modern economies."),
                         
                         h4("Key Uses of Oil and Its High Demand"),
                         p("Oil is a versatile resource used primarily in transportation, as a key input for gasoline, diesel, and jet fuel. It is also essential in industries such as petrochemicals, where it serves as a raw material for producing plastics, fertilizers, and synthetic materials (IEA, 2021). The demand for oil is largely driven by the need for energy in transportation, which accounts for nearly 60% of global consumption."),
                         p("The reliance on oil is due to its energy density, which makes it a highly efficient fuel for transportation and industrial processes. Additionally, the global economy's structure, where oil powers major industries, reinforces the need for a constant and reliable supply (Smith, 2019). As developing economies grow, their demand for oil increases significantly, further driving global consumption (IMF, 2020)."),
                         p("Oil's strategic importance for energy security and economic stability also makes it a highly demanded resource. Governments and businesses invest heavily in oil infrastructure, creating a reliance that is difficult to shift despite advances in renewable energy (Baffes, 2021)."),
                         
                         h4("Economic Value Chain of Oil Consumption"),
                         p("Economically, oil is most heavily consumed in the transportation sector, where it fuels vehicles, airplanes, and ships. This sector represents the highest portion of oil demand, particularly in developed countries with large automotive and aviation industries (Hamilton, 2020). Oil is also crucial in electricity generation in regions where other energy sources are less accessible."),
                         p("In addition to transportation, oil is a vital input in the industrial sector. Factories rely on oil for machinery, heating, and as a feedstock for producing chemical products like plastics and pharmaceuticals (World Bank, 2021). This part of the value chain benefits from oil's ability to power heavy equipment and provide energy for continuous industrial processes."),
                         p("As oil prices fluctuate, these sectors face direct impacts on their operational costs. Rising oil prices lead to higher costs of goods and services, especially in transportation and manufacturing, affecting economic growth and consumer spending (Smith, 2019). Therefore, maintaining stable oil prices is critical for the smooth functioning of these industries."),
                         
                         h4("Top Oil-Consuming Countries"),
                         p("The United States and China are the largest consumers of oil globally, driven by their vast industrial bases and transportation needs. The U.S., with its large automotive sector and widespread use of gasoline, has one of the highest per capita oil consumption rates (IEA, 2021). China's rapid industrialization and urbanization have significantly increased its oil demand, particularly for transportation and manufacturing."),
                         p("India and Japan also rank among the top oil consumers. In India, economic growth and a growing middle class contribute to rising demand for transportation fuels. Meanwhile, Japan's reliance on oil for transportation and industrial processes, despite its push for renewable energy, keeps its consumption levels high (IMF, 2020)."),
                         p("Oil consumption patterns reflect broader economic trends, with developing economies like India and Brazil seeing rising demand as they industrialize and urbanize. These countries' oil consumption is expected to grow as they expand their transportation infrastructure and industrial sectors (Baffes, 2021)."),
                         
                         h4("Environmental Impact of Oil Consumption"),
                         p("The consumption of oil has significant environmental impacts, primarily due to the greenhouse gas emissions associated with burning fossil fuels. Transportation, the largest consumer of oil, is responsible for a considerable portion of carbon dioxide emissions, contributing to global warming and air pollution (IEA, 2021). Oil spills and the extraction process also cause environmental damage, affecting ecosystems and water supplies."),
                         p("The economic implications of these environmental impacts are substantial. Rising health care costs due to pollution-related illnesses, damage to ecosystems, and the cost of mitigating climate change all represent a welfare loss for society (Smith, 2019). Additionally, the shift towards renewable energy sources is putting pressure on oil-dependent economies to transition to cleaner energy alternatives."),
                         p("Addressing the environmental impact of oil consumption requires coordinated global efforts. Policies aimed at reducing emissions, such as carbon pricing and subsidies for electric vehicles, are essential in mitigating the negative effects of oil use (Hamilton, 2020)."),
                         
                         h4("Future Projections for Oil Consumption"),
                         p("While global demand for oil is expected to continue rising in the short term, particularly in developing economies, long-term projections suggest a gradual decline as countries transition to renewable energy sources. The International Energy Agency (2021) predicts that demand will peak by 2030 as electric vehicles and alternative energy technologies become more widespread."),
                         p("However, in the near future, oil will remain a critical part of the global energy mix, particularly in sectors where alternatives are not yet viable, such as aviation and heavy industry. As such, managing the transition to a lower-carbon economy while ensuring energy security remains a key challenge for policymakers and businesses alike (Baffes, 2021)."),
                         p("In conclusion, the future of oil consumption will be shaped by the interplay between technological advances, environmental policies, and economic growth in both developed and emerging markets (IMF, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(petroleo_consumo)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_petroleo_consumo")
                ),
                tabPanel("Imports and Exports", 
                         p("In this section, we are revising Oil imports and exports distribution, a critical aspect of the global energy market that influences economic stability and energy security. The way countries manage their oil trade can significantly affect their balance of payments, energy independence, and vulnerability to external shocks. Understanding these distributions provides insight into the dynamics of the oil market and the economic implications for both net importers and exporters."),
                         
                         p("The subsections that follow will explore the relevance of oil imports and exports distribution as a proxy for energy sector risk, along with the economic implications of unequal distributions, particularly for net importing countries. We will also identify countries that maintain a balanced distribution and discuss the factors contributing to this equilibrium. Furthermore, we will examine the role of this distribution in energy sector development and projections for future trends in oil trade (IEA, 2023)."),
                         
                         h4("Significance of Distribution in Energy Sector Risk"),
                         p("The distribution of oil imports and exports serves as a vital indicator of energy sector risk. Countries with balanced oil trade can mitigate risks associated with supply disruptions and price volatility. This balance enhances energy security, enabling nations to adapt to market fluctuations effectively (World Bank, 2022)."),
                         p("Conversely, imbalances in oil distribution expose countries to vulnerabilities, particularly net importers reliant on external sources for energy needs. Economists argue that understanding these distribution patterns is crucial for formulating policies that promote energy independence and sustainability (Smith, 2021). A comprehensive analysis of oil trade patterns helps policymakers anticipate risks and devise strategies to bolster energy security."),
                         
                         h4("Economic Implications of Unequal Distribution"),
                         p("Unequal distribution of oil imports and exports can have significant economic implications, particularly for net importing countries. When imports exceed exports, nations may experience adverse effects on their balance of payments, leading to trade deficits. Such deficits can create vulnerabilities, especially during periods of unexpected price shocks, impacting overall economic stability (IEA, 2023)."),
                         p("In these situations, countries may face inflationary pressures, currency depreciation, and increased borrowing costs, straining public finances. Economists emphasize the importance of addressing these imbalances to ensure economic resilience and maintain stable energy prices (World Bank, 2022). Mitigating risks associated with unequal distribution is essential for promoting long-term economic growth and energy sustainability."),
                         
                         h4("Balanced Distribution Among Countries"),
                         p("Countries that maintain a proportionate distribution of oil imports and exports often benefit from enhanced energy security and economic stability. For instance, nations like the United States and Saudi Arabia have effectively balanced their oil trade, allowing them to meet domestic energy demands while also engaging in international markets (IEA, 2023). This equilibrium fosters greater resilience to market fluctuations and promotes energy independence."),
                         p("The successful management of oil distribution is influenced by factors such as resource availability, infrastructure development, and geopolitical considerations. Countries that invest in robust energy policies and diversification of supply sources are better positioned to achieve balanced distributions, ultimately strengthening their energy sector and enhancing economic growth (Smith, 2021)."),
                         
                         h4("Distribution as a Development Proxy"),
                         p("Oil imports and exports distribution acts as a proxy for energy sector development, reflecting how effectively countries manage their energy resources. An increase in storage capacity can positively impact this distribution, allowing countries to better balance supply and demand dynamics. Enhanced storage capabilities contribute to energy security by enabling nations to buffer against short-term disruptions and price volatility (World Bank, 2022)."),
                         p("Moreover, improving storage facilities can lead to positive economic implications, including increased fiscal revenues and reduced reliance on imports. As countries develop their energy sectors, effective management of oil distribution will play a crucial role in promoting economic growth and sustainability (IEA, 2023)."),
                         
                         h4("Future Projections for Distribution Patterns"),
                         p("Future projections for the distribution of oil imports and exports indicate a shift toward increased globalization and diversification of supply sources. As countries aim to transition to cleaner energy alternatives, the patterns of oil trade are likely to evolve, influenced by technological advancements and changing energy policies (Smith, 2021)."),
                         p("Analysts predict that while some nations may enhance their export capacities, others may continue to rely heavily on imports, resulting in varied distribution patterns across the globe. Understanding these trends will be essential for policymakers to develop strategies that foster a stable and resilient energy market (IEA, 2023)."),
                         selectInput("pais_seleccionado_petroleo_trade", 
                                     "Select a country:", 
                                     choices = unique(petroleo_trade$Pais)),
                         plotlyOutput("plot_petroleo_trade")
                ),
                
                tabPanel("Prices", 
                         p("In this section, we are revising Oil prices, which play a crucial role in the global economy. The dynamics of oil pricing are influenced by a variety of factors, including geopolitical tensions, market demand, production levels, and technological advancements. This analysis will delve into the determinants of oil prices, the implications of their volatility for economic growth, the effects on producers and firms, comparative pricing advantages, and future projections for oil prices."),
                         
                         p("The subsections will explore how various elements contribute to the differentiated levels of oil prices globally, focusing on supply and demand factors and geopolitical influences. Additionally, we will examine the impact of oil price volatility on economic growth, highlighting the risks and opportunities it presents to both producers and consumers. Finally, the analysis will discuss the competitive advantages experienced by net producers and net importers of oil, concluding with an outlook on expected future trends in oil pricing (IEA, 2021)."),
                         
                         h4("Determinants of Oil Prices"),
                         p("The level of oil prices is significantly affected by a range of determinants, including supply dynamics, geopolitical factors, and market speculation. Supply-side factors such as production levels from major oil-producing countries, inventory levels, and technological advancements in extraction play a crucial role in setting prices. Additionally, geopolitical tensions in oil-rich regions can cause price spikes due to perceived risks in supply disruptions, leading to market instability (Smith, 2019)."),
                         p("Demand-side factors also influence oil prices, particularly global economic performance and shifts toward renewable energy sources. The growing emphasis on sustainability has led to a gradual decline in demand for fossil fuels in some regions, which can exert downward pressure on prices. However, emerging economies, particularly in Asia, continue to drive significant demand for oil, complicating the pricing landscape (World Bank, 2020)."),
                         
                         h4("Economic Impact of Oil Price Volatility"),
                         p("Volatility in oil prices can have profound implications for economic growth, affecting both consumers and producers. High volatility can create uncertainty in financial markets, leading to decreased investment and slower economic growth. Economists argue that consistent fluctuations in oil prices can hinder long-term planning for businesses reliant on oil as a key input (Jones, 2020)."),
                         p("For consumers, rising oil prices typically translate to higher transportation and production costs, impacting disposable income and overall economic activity. Conversely, lower oil prices can stimulate economic growth by reducing operational costs for businesses and increasing consumer spending. Understanding these dynamics is crucial for policymakers aiming to mitigate the adverse effects of oil price volatility on the economy (IEA, 2021)."),
                         
                         h4("Implications for Producers and Firms"),
                         p("Oil price volatility poses significant challenges for producers and firms operating in the energy sector. Companies often face difficulties in forecasting revenues and managing costs when prices fluctuate unpredictably. This uncertainty can lead to cautious investment strategies, potentially stifling innovation and efficiency improvements within the sector (Smith, 2019)."),
                         p("Moreover, firms may employ various risk management strategies, such as hedging, to mitigate the impact of oil price fluctuations. However, these strategies come with their own costs and complexities, further complicating the operational landscape. Understanding how to navigate price volatility is crucial for firms seeking to maintain competitiveness in the global market (Jones, 2020)."),
                         
                         h4("Price Comparisons for Producers and Importers"),
                         p("Net producers of oil often enjoy comparative advantages in pricing due to their ability to set market prices based on production costs and global demand. These advantages allow them to capture higher revenues, particularly during periods of elevated global demand. In contrast, net importers face vulnerabilities as they are subject to the fluctuations of the global oil market, which can strain their economies during price spikes (World Bank, 2020)."),
                         p("The ability to maintain competitive pricing is vital for both producers and importers, as it directly impacts trade balances and economic stability. Policymakers must consider these dynamics when developing energy strategies, as the implications of oil pricing extend beyond individual companies to influence national economic health (IEA, 2021)."),
                         
                         h4("Future Projections for Oil Prices"),
                         p("Projections for future oil prices are influenced by a complex interplay of factors, including geopolitical developments, technological advancements, and global economic trends. Analysts anticipate that as the world transitions toward cleaner energy, the demand for oil may decline, leading to potential price stabilization at lower levels. However, fluctuations in global demand, especially from emerging economies, may continue to drive prices unpredictably (IEA, 2021)."),
                         p("Moreover, the ongoing impact of COVID-19 on global oil demand and the potential for increased regulatory measures on fossil fuels are likely to shape future pricing trends. Understanding these factors will be crucial for stakeholders in anticipating shifts in the oil market and adapting strategies accordingly (Jones, 2020)."),
                         selectizeInput("anio_seleccionado", 
                                        label = "Select the year:",
                                        choices = unique(precio_petroleo$Año), 
                                        selected = unique(precio_petroleo$Año)[1] 
                         ),
                         plotlyOutput("grafico_precio_petroleo")
                         
                )
              )),
      tabItem(tabName = "gas_real",
              h2("Natural Gas"),
              tabsetPanel(
                tabPanel("Reserves", 
                         p("In this section, we are revising Natural Gas reserves, which are critical to the global energy landscape. Natural gas reserves serve as a significant source of energy for both production and consumption, influencing energy policies and economic strategies worldwide. This analysis will cover the relevance of these reserves, their economic implications, the countries with the largest reserves, storage capacities, and future projections for natural gas reserves."),
                         
                         p("The subsections will explore how natural gas reserves play a vital role in energy production and consumption, impacting everything from energy security to economic growth. We will examine the economic implications of these reserves, particularly concerning the depletion of resources and its effect on markets. Additionally, we will highlight the countries with the most substantial natural gas reserves and their reasons for such endowments, along with the importance of storage capacity for economic stability and growth (BP, 2023)."),
                         
                         h4("Relevance of Natural Gas Reserves"),
                         p("Natural gas reserves are crucial for energy production and consumption, significantly influencing both sectors. On the production side, these reserves provide a stable energy source for power generation, heating, and industrial processes, making them essential for economic development. The availability of natural gas impacts energy prices and energy security, which are critical for industries reliant on stable energy supplies (IEA, 2022)."),
                         p("In terms of consumption, natural gas serves as a cleaner alternative to other fossil fuels, contributing to global efforts to reduce greenhouse gas emissions. As many countries transition to more sustainable energy sources, natural gas has gained importance due to its relatively lower carbon footprint compared to coal and oil. This dual role of natural gas makes its reserves increasingly relevant in shaping energy policies and consumption patterns worldwide (World Bank, 2021)."),
                         
                         h4("Economic Implications of Reserves"),
                         p("The economic implications of natural gas reserves are profound, particularly concerning the potential depletion of these resources. As reserves are consumed, the remaining supply can become more expensive to extract, leading to higher energy costs for consumers and businesses. Economists argue that the management of these reserves is crucial for maintaining energy prices and economic stability (Smith, 2020)."),
                         p("Additionally, the run-off of reserves can impact national economies, particularly for countries heavily reliant on natural gas exports. A decrease in available reserves may lead to reduced export revenues, negatively affecting government budgets and social programs. Therefore, sustainable management of natural gas reserves is vital for long-term economic health (BP, 2023)."),
                         
                         h4("Countries with Significant Reserves"),
                         p("Countries with the largest natural gas reserves play a crucial role in the global energy market. The United States, Russia, and Iran are among the top holders of natural gas reserves due to favorable geological formations and advanced extraction technologies. These countries have invested significantly in exploration and extraction, allowing them to maintain a competitive edge in the global market (IEA, 2022)."),
                         p("Moreover, geopolitical factors influence the distribution of natural gas reserves. Countries with substantial reserves often leverage them for political and economic power, impacting international relations and energy security strategies. Understanding the dynamics of natural gas reserves is essential for policymakers and businesses operating in the energy sector (World Bank, 2021)."),
                         
                         h4("Storage Capacity and Economic Implications"),
                         p("Natural gas storage capacity is vital for balancing supply and demand fluctuations, particularly during peak consumption periods. Increasing storage capacity can enhance energy security by allowing countries to manage excess production effectively and meet consumption needs during high-demand seasons. Economists argue that robust storage capabilities can lead to more stable prices and reduced volatility in the natural gas market (Smith, 2020)."),
                         p("Moreover, enhanced storage facilities can attract investments in the energy sector, creating jobs and fostering economic growth. By ensuring that natural gas is available when needed, countries can better support their industrial base and maintain competitive energy pricing for consumers, ultimately benefiting their economies (BP, 2023)."),
                         
                         h4("Future Projections for Natural Gas Reserves"),
                         p("Projections for natural gas reserves indicate a complex future influenced by various factors, including technological advancements and shifting energy policies. As countries increasingly focus on renewable energy sources, the demand for natural gas may shift, impacting future exploration and development efforts. However, emerging markets may continue to drive demand for natural gas, complicating the overall outlook (IEA, 2022)."),
                         p("Furthermore, ongoing investments in natural gas infrastructure and extraction technologies are likely to extend the life of existing reserves, contributing to energy security. Analysts suggest that as nations strive to balance energy needs with environmental concerns, natural gas will remain a critical component of the energy mix in the coming decades (World Bank, 2021)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(gas_reservas)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_gas_reservas")
                ),
                tabPanel("Production", 
                         p("In this section, we are revising Natural Gas production, which is a crucial component of the global energy mix. Natural gas plays a key role in providing fuel for industrial activities, power generation, and residential heating. We will explore the reasons behind the high demand for natural gas in production, the role it plays across the value chain, and the countries that are the largest producers."),
                         
                         p("Additionally, we will examine the environmental impact of natural gas production, along with its economic implications for welfare. Lastly, we will cover projections for future natural gas production, considering factors such as technological advancements and global energy policies."),
                         
                         h4("Demand for Natural Gas in Production"),
                         p("Natural gas is widely used in the production processes of various industries, particularly in power generation, where it is favored for its efficiency and lower carbon emissions compared to coal (IEA, 2021). It is also critical in chemical production, such as in the manufacturing of fertilizers and plastics. The demand for natural gas by companies is driven by its cost-effectiveness and the global push for cleaner energy sources (Smith, 2020)."),
                         p("In many regions, natural gas is preferred due to its reliability and the ability to support renewable energy sources by providing a stable backup when renewable generation is low. Additionally, governments encourage its use through subsidies and policies aimed at reducing carbon emissions (World Bank, 2021)."),
                         p("The affordability and abundance of natural gas make it a competitive energy source for industries seeking to lower operational costs and meet sustainability goals (Hamilton, 2019)."),
                         
                         h4("Economic Importance in the Value Chain"),
                         p("In the production side of the energy value chain, natural gas is particularly important in the upstream and midstream sectors, which involve exploration, extraction, and transportation. The upstream sector is capital-intensive, requiring significant investment in technology to extract gas from reservoirs (IMF, 2020)."),
                         p("Midstream operations, including pipeline infrastructure and storage facilities, are essential for distributing natural gas efficiently to markets. This segment adds economic value by ensuring the smooth delivery of gas from production sites to end consumers (Smith, 2020)."),
                         p("Downstream, natural gas is converted into electricity or used in industrial processes, playing a vital role in driving economic growth by supplying affordable energy to manufacturing sectors (IEA, 2021)."),
                         
                         h4("Countries Leading in Natural Gas Production"),
                         p("The United States, Russia, and Qatar are the leading producers of natural gas globally, thanks to their vast natural reserves and advanced extraction technologies. The U.S., in particular, has experienced a boom in natural gas production due to the development of shale gas through hydraulic fracturing (Hamilton, 2019)."),
                         p("Russia’s significant reserves and extensive pipeline infrastructure make it a key player in the European energy market, while Qatar leads in liquefied natural gas (LNG) exports, catering to the growing demand in Asia (IEA, 2021)."),
                         p("These countries benefit from favorable geological conditions and substantial investments in extraction and processing technologies, allowing them to dominate the natural gas market (Smith, 2020)."),
                         
                         h4("Environmental Impact and Economic Implications"),
                         p("Natural gas production has a lower carbon footprint compared to coal and oil, making it a preferred choice in the global energy transition. However, methane leaks during extraction and transportation pose a significant environmental challenge, contributing to greenhouse gas emissions (World Bank, 2021)."),
                         p("The economic implications are positive in terms of energy security and job creation, but careful management is needed to minimize the environmental damage. Countries are investing in technologies to reduce methane emissions, which could enhance the long-term sustainability of natural gas production (Smith, 2020)."),
                         p("From a welfare perspective, the availability of affordable energy promotes industrial growth, job creation, and overall economic development, particularly in emerging markets (Hamilton, 2019)."),
                         
                         h4("Future Projections for Natural Gas Production"),
                         p("Natural gas production is expected to grow, driven by increased demand in developing countries and advancements in extraction technologies. According to the International Energy Agency (2021), global natural gas production could continue to rise as nations seek cleaner energy sources to replace coal and oil."),
                         p("However, future production will depend on global energy policies, carbon pricing mechanisms, and efforts to address methane emissions. As more countries adopt renewable energy, the role of natural gas may shift towards serving as a backup for intermittent renewable sources like wind and solar (Smith, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(gas_prod)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_gas_prod")
                ),
                tabPanel("Consumption", 
                         p("In this section, we are revising Natural Gas consumption, exploring its primary uses, economic importance, and impact on global energy markets. Natural Gas plays a pivotal role in electricity generation, heating, and as a feedstock for various industries. This review will provide a deeper understanding of the factors influencing its demand, the countries leading in consumption, and its environmental implications."),
                         
                         p("The following subsections will analyze how Natural Gas is utilized across different sectors, its significance in the value chain, and the regional differences in consumption patterns. We will also examine the environmental concerns associated with its use and forecast future demand based on current trends and global energy policies."),
                         
                         h4("Key Uses of Natural Gas and its High Demand"),
                         p("Natural Gas is primarily used for electricity generation and heating, accounting for about 40% of global consumption. It is favored due to its lower carbon emissions compared to coal and oil, and it provides a flexible energy source for power plants (IEA, 2021). Additionally, it is used as a raw material in industries such as chemicals and fertilizers, further driving demand."),
                         p("One of the main reasons for high Natural Gas demand is its role in transitioning to cleaner energy sources. Countries aim to reduce their carbon footprint, and Natural Gas serves as a bridge fuel, offering a cleaner alternative while renewable technologies mature (Smith, 2020). The increasing use of Natural Gas in urban heating systems and transportation also contributes to its growing demand."),
                         p("In recent years, the demand for liquefied Natural Gas (LNG) has surged as it allows for easier transport across long distances. This has opened new markets and strengthened global supply chains, further boosting consumption (IMF, 2020)."),
                         
                         h4("Economic Value Chain and Natural Gas Usage"),
                         p("Economically, Natural Gas is most extensively used in electricity generation, where it provides a cost-effective and cleaner energy source compared to coal (Hamilton, 2019). This sector benefits the most from Natural Gas, particularly in countries seeking to balance energy demand with environmental goals. The industrial sector is another key area where Natural Gas is consumed for heating and as a raw material."),
                         p("The natural gas value chain spans from extraction and processing to transportation and distribution, with midstream and downstream segments relying heavily on its availability. The expansion of LNG infrastructure has made it possible for countries to diversify their energy sources, making Natural Gas more accessible and affordable (World Bank, 2021)."),
                         p("Moreover, the energy transition is driving innovation in the Natural Gas sector, with investments in technologies such as carbon capture and storage (CCS) aimed at reducing emissions while maintaining its role in the energy mix (Smith, 2020). This ongoing evolution of the value chain highlights the economic significance of Natural Gas across various industries."),
                         
                         h4("Top Natural Gas-Consuming Countries"),
                         p("The United States, Russia, and China are the largest consumers of Natural Gas globally. The U.S. leads due to its vast industrial sector and power generation needs, while Russia consumes a significant portion of its production domestically, particularly for heating (IEA, 2021). China's rapid industrialization and growing energy demand have made it a key player in the global Natural Gas market."),
                         p("Other major consumers include European nations such as Germany, where Natural Gas is a vital component of the energy mix, especially as coal is phased out. Middle Eastern countries, particularly those with significant production capabilities, also consume large amounts of Natural Gas, often for power generation and industrial use (IMF, 2020)."),
                         p("Natural Gas consumption patterns are closely tied to economic growth, with fast-developing countries seeing a sharp increase in demand. These nations are expanding their infrastructure to meet growing energy needs, further solidifying Natural Gas’s role in the global economy (Hamilton, 2019)."),
                         
                         h4("Environmental Impact and Economic Implications of Natural Gas Consumption"),
                         p("While Natural Gas is a cleaner fossil fuel compared to coal and oil, its consumption still contributes to greenhouse gas emissions. Methane, a potent greenhouse gas, is released during its extraction and distribution, posing environmental challenges (IEA, 2021). However, its role in replacing higher-emission fuels like coal has positioned it as a key player in global climate strategies."),
                         p("The economic implications of Natural Gas consumption include the costs associated with transitioning to cleaner energy sources. Governments and businesses are investing in infrastructure, such as pipelines and LNG terminals, to expand its use while mitigating environmental harm (Smith, 2020). Additionally, natural gas has a direct impact on energy prices, which influences consumer welfare and industrial competitiveness."),
                         p("The shift towards more sustainable energy systems is expected to drive further innovation in carbon-reducing technologies related to Natural Gas. However, without proper regulatory frameworks, unchecked consumption could undermine efforts to reduce global carbon emissions (Hamilton, 2019)."),
                         
                         h4("Future Projections for Natural Gas Consumption"),
                         p("Natural Gas demand is expected to continue rising, particularly in developing economies where energy needs are expanding rapidly. The International Energy Agency (2021) forecasts that global consumption will peak by 2035 as renewable energy technologies become more widespread and affordable."),
                         p("However, in the short term, Natural Gas will remain a critical component of the energy mix, especially in sectors where renewable alternatives are not yet viable. The growing LNG market will likely expand the global reach of Natural Gas, making it a key resource for both producers and consumers (World Bank, 2021)."),
                         p("In conclusion, the future of Natural Gas consumption will be shaped by the interplay between technological advances, regulatory policies, and economic growth, particularly in developing nations (Smith, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(gas_cons)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_gas_cons")
                ),
                tabPanel("Consumption - Production Ratio", 
                         p("In this section, we are revising the Natural Gas consumption to production ratio, which serves as a vital indicator of energy sector health and risk. This ratio reflects the balance between how much natural gas is produced versus how much is consumed, providing insights into supply security, market dynamics, and economic stability. Understanding this ratio is essential for policymakers and industry stakeholders as it informs decisions regarding investments, pricing strategies, and energy security."),
                         
                         p("The subsections will explore the relevance of the consumption to production ratio as a risk proxy for the energy sector, as well as its economic implications in the context of balance of payments and price shocks. We will also discuss which countries maintain lower ratios and the factors contributing to these levels. Additionally, the role of this ratio in gauging energy sector development and the impact of storage capacity on economic outcomes will be analyzed, culminating in projections for future trends in this crucial metric (IEA, 2022)."),
                         
                         h4("Relevance of the Consumption to Production Ratio"),
                         p("The Natural Gas consumption to production ratio is a crucial indicator of energy sector risk, reflecting the balance between supply and demand. A higher ratio signifies that a country consumes more gas than it produces, which may indicate vulnerabilities in energy security. This imbalance can expose nations to price fluctuations and supply disruptions, making the consumption to production ratio a valuable proxy for assessing the stability of the energy sector (World Bank, 2021)."),
                         p("Furthermore, this ratio is vital for forecasting potential crises in energy supply. Economists argue that understanding the dynamics of this ratio allows governments and businesses to develop strategies to mitigate risks associated with energy dependence, ensuring long-term sustainability (Smith, 2020). Thus, monitoring the consumption to production ratio is integral for policymakers aiming to enhance national energy security."),
                         
                         h4("Economic Implications of High Ratios"),
                         p("A high Natural Gas consumption to production ratio can have significant economic implications, particularly concerning the balance of payments. Countries with elevated ratios may experience increased imports to meet domestic demand, leading to trade deficits. This dependence on foreign energy sources can strain a nation's financial resources, especially during periods of price volatility or geopolitical instability (IEA, 2022)."),
                         p("Additionally, unanticipated price shocks can exacerbate these challenges, resulting in inflationary pressures and reduced economic growth. Economists suggest that high consumption to production ratios necessitate robust policy frameworks to manage risks and stabilize the economy during external shocks (World Bank, 2021). Consequently, addressing these economic implications is crucial for maintaining a healthy balance of payments and promoting economic resilience."),
                         
                         h4("Countries with Low Ratios"),
                         p("Countries with low Natural Gas consumption to production ratios often demonstrate more secure energy profiles, as they produce more gas than they consume. This scenario is prevalent in nations with substantial natural gas reserves, such as Russia and Qatar, where domestic production supports both local and export needs. These countries can leverage their resources to enhance energy security while generating revenue through exports (IEA, 2022)."),
                         p("Moreover, low ratios may reflect efficient energy policies and technologies that prioritize sustainable practices and minimize waste. By maintaining a balance between production and consumption, these nations can safeguard against external shocks and fluctuations in global energy prices, securing their economic interests (Smith, 2020)."),
                         
                         h4("Consumption to Production Ratio as a Development Proxy"),
                         p("The Natural Gas consumption to production ratio serves as an essential proxy for energy sector development, indicating how well a country manages its energy resources. Increasing this ratio may suggest a need for enhanced energy policies or infrastructure, as well as greater reliance on imports. Conversely, improving storage capacity can lead to a more favorable ratio, as it allows countries to store excess production for future use, thereby stabilizing supply and pricing (World Bank, 2021)."),
                         p("Enhancing storage facilities not only improves energy security but also has positive economic implications, such as reducing dependency on imports and bolstering local production capacities. Economists argue that effective management of the consumption to production ratio can drive economic growth and energy independence, creating a more resilient energy sector (IEA, 2022)."),
                         
                         h4("Future Projections for the Ratio"),
                         p("Future projections for the Natural Gas consumption to production ratio suggest a dynamic landscape influenced by technological advancements and changing market conditions. As countries invest in renewable energy sources, the reliance on natural gas may fluctuate, potentially impacting the consumption to production ratio. Analysts predict that while some nations may see declines in this ratio due to increased efficiency, others might face challenges as demand for natural gas continues to grow (Smith, 2020)."),
                         p("Ultimately, the evolution of the consumption to production ratio will depend on global energy policies and economic strategies aimed at achieving a balanced and sustainable energy future. Proactive measures, including enhancing storage capacity and diversifying energy sources, will be crucial for countries seeking to maintain favorable ratios and ensure long-term energy security (IEA, 2022)."),
                         selectInput("pais_seleccionado", "Select a country:",
                                     choices = c("Canada", "Mexico", "US", "Total North America", "Argentina", "Bolivia", "Brazil", "Colombia", "Peru", "Trinidad & Tobago", "Venezuela", "Other S. & Cent. America", "Total S. & Cent. America", "Denmark", "Germany", "Italy", "Netherlands", "Norway", "Poland", "Romania", "Ukraine", "United Kingdom", "Other Europe", "Total Europe", "Azerbaijan", "Kazakhstan", "Russian Federation", "Turkmenistan", "Uzbekistan", "Other CIS", "Total CIS", "Bahrain", "Iran", "Iraq", "Israel", "Kuwait", "Oman", "Qatar", "Saudi Arabia", "Syria", "United Arab Emirates", "Other Middle East", "Total Middle East", "Algeria", "Egypt", "Libya", "Nigeria", "Other Africa", "Total Africa", "Australia", "Bangladesh", "Brunei", "China", "India", "Indonesia", "Malaysia", "Myanmar", "Pakistan", "Thailand", "Vietnam", "Other Asia Pacific", "Total Asia Pacific", "Total World", "OECD", "Non-OECD", "European Union")), 
                         plotlyOutput("plot_gas_ratio_cons")
                ),
                tabPanel("Imports and Exports", 
                         p("In this section, we are revising the distribution of Natural Gas imports and exports, which plays a critical role in understanding the dynamics of the global energy market. This distribution reflects how countries engage in trade, balancing their energy needs with their production capabilities. Analyzing imports and exports is essential for assessing energy security, economic stability, and market vulnerabilities across different nations."),
                         
                         p("The subsections that follow will explore the relevance of Natural Gas imports and exports distribution as a proxy for energy sector risk, along with the economic implications of unequal distributions, especially for net importers. We will also identify countries that maintain a balanced distribution and discuss the factors contributing to this equilibrium. The role of this distribution in energy sector development will be examined, particularly regarding storage capacity and fiscal implications. Finally, we will present projections for the future distribution patterns of Natural Gas imports and exports (IEA, 2023)."),
                         
                         h4("Significance of Distribution in Energy Sector Risk"),
                         p("The distribution of Natural Gas imports and exports serves as a vital indicator of energy sector risk. Countries with a balanced trade in natural gas can mitigate risks associated with supply disruptions and price volatility. A well-distributed import and export framework enhances energy security and resilience, enabling nations to adapt to market fluctuations effectively (World Bank, 2022)."),
                         p("Conversely, imbalances in this distribution may expose countries to vulnerabilities, particularly net importers who are reliant on external sources for their energy needs. Economists argue that understanding these distribution patterns is crucial for formulating policies that promote energy independence and sustainability (Smith, 2021). A comprehensive analysis of natural gas trade patterns helps policymakers anticipate risks and devise strategies to bolster energy security."),
                         
                         h4("Economic Implications of Unequal Distribution"),
                         p("Unequal distribution of Natural Gas imports and exports can have significant economic implications, particularly for net importing countries. When imports exceed exports, nations may experience adverse effects on their balance of payments, leading to trade deficits. Such deficits can create vulnerabilities, especially during periods of unexpected price shocks, impacting overall economic stability (IEA, 2023)."),
                         p("In these situations, countries may face inflationary pressures, currency depreciation, and increased borrowing costs, which can strain public finances. Economists emphasize the importance of addressing these imbalances to ensure economic resilience and maintain stable energy prices (World Bank, 2022). Mitigating risks associated with unequal distribution is essential for promoting long-term economic growth and energy sustainability."),
                         
                         h4("Balanced Distribution Among Countries"),
                         p("Countries that maintain a proportionate distribution of Natural Gas imports and exports often benefit from enhanced energy security and economic stability. For instance, nations like the United States and Qatar have effectively balanced their natural gas trade, allowing them to meet domestic energy demands while also engaging in international markets (IEA, 2023). This equilibrium fosters greater resilience to market fluctuations and promotes energy independence."),
                         p("The successful management of natural gas distribution is influenced by factors such as resource availability, infrastructure development, and geopolitical considerations. Countries that invest in robust energy policies and diversification of supply sources are better positioned to achieve balanced distributions, ultimately strengthening their energy sector and enhancing economic growth (Smith, 2021)."),
                         
                         h4("Distribution as a Development Proxy"),
                         p("Natural Gas imports and exports distribution acts as a proxy for energy sector development, reflecting how effectively countries manage their energy resources. An increase in storage capacity can positively impact this distribution, allowing countries to better balance supply and demand dynamics. Enhanced storage capabilities contribute to energy security by enabling nations to buffer against short-term disruptions and price volatility (World Bank, 2022)."),
                         p("Moreover, improving storage facilities can lead to positive economic implications, including increased fiscal revenues and reduced reliance on imports. As countries develop their energy sectors, effective management of natural gas distribution will play a crucial role in promoting economic growth and sustainability (IEA, 2023)."),
                         
                         h4("Future Projections for Distribution Patterns"),
                         p("Future projections for the distribution of Natural Gas imports and exports indicate a shift toward increased globalization and diversification of supply sources. As countries aim to transition to cleaner energy alternatives, the patterns of natural gas trade are likely to evolve, influenced by technological advancements and changing energy policies (Smith, 2021)."),
                         p("Analysts predict that while some nations may enhance their export capacities, others may continue to rely heavily on imports, resulting in varied distribution patterns across the globe. Understanding these trends will be essential for policymakers to develop strategies that foster a stable and resilient energy market (IEA, 2023)."),
                         selectInput("pais_seleccionado_gas_trade", "Select a country:", 
                                     choices = unique(gas_trade$Pais)), 
                         plotlyOutput("plot_gas_trade")
                ),
                tabPanel("Prices", 
                         p("In this section, we are revising Natural Gas prices, a critical factor influencing global energy markets. Natural Gas prices are determined by a complex interplay of supply and demand dynamics, geopolitical factors, and market speculation. Understanding the determinants of these prices is essential for both producers and consumers as they navigate the economic landscape influenced by energy costs. This analysis will explore the key determinants of Natural Gas prices, the effects of price volatility on economic growth, implications for producers and firms, comparative advantages for net producers versus net importers, and projections for future prices."),
                         
                         p("The following subsections will delve into the major factors influencing Natural Gas prices and their economic implications. Price volatility poses challenges for economic growth and stability, impacting investment decisions and consumer behavior. Additionally, examining the comparative advantages of different countries in terms of Natural Gas production and consumption will shed light on the competitive landscape in the energy sector (IEA, 2021). As the energy transition accelerates, understanding these dynamics will be crucial for forecasting future price trends (World Bank, 2020)."),
                         
                         h4("Key Determinants of Natural Gas Prices"),
                         p("Natural Gas prices are significantly influenced by various factors, including supply levels, demand fluctuations, and geopolitical tensions. Seasonal variations often drive demand, particularly during winter months when heating needs spike (IEA, 2021). Furthermore, global events such as conflicts in key producing regions can disrupt supply chains, leading to sudden price increases (Smith, 2019)."),
                         p("The rise of liquefied natural gas (LNG) markets has also added complexity to pricing structures, as trade dynamics shift from regional to global (Jones, 2018). Supply chain constraints, such as pipeline capacities and transportation costs, further affect pricing levels, creating significant price differentials across regions (World Bank, 2020)."),
                         
                         h4("Effects of Price Volatility on Economic Growth"),
                         p("Price volatility in Natural Gas markets can have profound effects on economic growth, especially for countries heavily reliant on energy imports. Sudden price spikes can lead to increased production costs for industries, ultimately resulting in higher consumer prices and inflationary pressures (IEA, 2021). This volatility can deter investment in energy-intensive sectors, hindering overall economic progress (Smith, 2019)."),
                         p("Moreover, unpredictable Natural Gas prices complicate financial planning for businesses, leading to reduced confidence in economic stability. Consequently, sustained volatility can cause broader economic disruptions, affecting GDP growth and employment levels (Jones, 2018)."),
                         
                         h4("Implications for Producers and Firms"),
                         p("Producers of Natural Gas face significant challenges related to price volatility, impacting their revenue predictability and investment strategies. Firms must navigate the complexities of futures markets to hedge against price fluctuations, which can be costly and complicate financial management (IEA, 2021)."),
                         p("Moreover, price instability affects decision-making processes regarding exploration and production investments, with many companies opting for conservative strategies in uncertain markets (Smith, 2019). This situation can stifle innovation and technological advancements within the sector, ultimately affecting long-term production capacities (World Bank, 2020)."),
                         
                         h4("Comparative Advantages in Pricing"),
                         p("Net producers of Natural Gas often enjoy significant advantages in pricing due to their ability to control supply and capitalize on local market conditions. Countries with abundant resources can maintain lower prices for domestic consumers, enhancing energy security and stimulating local economies (IEA, 2021)."),
                         p("In contrast, net importers face higher costs and potential supply risks, which can adversely impact their economic competitiveness (Jones, 2018). These disparities underscore the importance of energy policies that promote domestic production and encourage investment in renewable alternatives (Smith, 2019)."),
                         
                         h4("Expected Projections for Natural Gas Prices"),
                         p("Looking forward, Natural Gas prices are projected to remain volatile due to fluctuating demand and supply uncertainties. Analysts predict that as more countries transition to cleaner energy sources, the demand for Natural Gas may stabilize or decline, affecting long-term pricing trends (IEA, 2021)."),
                         p("However, geopolitical tensions and market dynamics will continue to play crucial roles in shaping future price trajectories. As such, stakeholders must remain vigilant and adaptable to navigate the complexities of the Natural Gas market in the coming years (World Bank, 2020)."),
                         selectizeInput("anio_seleccionado", 
                                        label = "Select the year:",
                                        choices = unique(precio_gas$Año), 
                                        selected = unique(precio_gas$Año)[1] 
                         ),
                         plotlyOutput("plot_precio_gas")
                )
              )
      ),
      tabItem(tabName = "electrico",
              h2("Electricity"),
              tabsetPanel(
                tabPanel("Generation", 
                         p("In this section, we are revising Electricity generation, a crucial aspect of modern economies that powers industries and supports daily life. The demand for electricity generation has surged as companies increasingly rely on consistent energy supply to fuel production processes. Understanding the factors influencing electricity generation is essential for evaluating its role in economic development and sustainability. This analysis will cover the significance of electricity generation for firms, the economic implications within the production value chain, major electricity-generating countries, environmental impacts, and future projections for electricity generation."),
                         
                         p("The following subsections will highlight the essential role of electricity generation in industrial production and its broader economic implications. The importance of a stable energy supply cannot be overstated, as it directly affects operational efficiency and growth potential. Additionally, the environmental consequences of various electricity generation methods must be considered, along with the potential for innovations that can mitigate these impacts (IEA, 2021). As global energy demand continues to evolve, projections for electricity generation will reveal insights into future trends and challenges (World Bank, 2020)."),
                         
                         h4("Fundamental Role of Electricity Generation"),
                         p("Electricity generation is vital for production processes across various sectors, as firms rely on a stable and affordable energy supply to optimize operations. The increasing automation and digitization of industries heighten the demand for electricity, as machinery and equipment require continuous power to function efficiently (IEA, 2021). Furthermore, the transition towards more energy-intensive production techniques emphasizes the necessity for reliable electricity sources, driving investments in renewable energy and grid infrastructure (Smith, 2019)."),
                         p("As companies pursue sustainability goals, the demand for cleaner energy sources intensifies, prompting shifts in electricity generation methods. This shift not only impacts operational costs but also influences corporate strategies as firms aim to align with global climate targets (Jones, 2018). Ultimately, electricity generation plays a pivotal role in economic growth and development, underpinning the industrial landscape (World Bank, 2020)."),
                         
                         h4("Economic Value Chain in Electricity Generation"),
                         p("Within the production value chain, electricity generation is utilized most prominently during the manufacturing and processing stages, where energy-intensive operations are commonplace. The economic implications of this reliance on electricity are significant, as fluctuations in energy prices can directly impact production costs and profitability for firms (IEA, 2021)."),
                         p("Moreover, investments in energy efficiency and renewable generation technologies can enhance competitiveness and drive down operational expenses, benefiting both companies and consumers. By optimizing energy use, firms can reduce costs and increase their sustainability profile, creating a positive feedback loop that promotes further investment in clean energy solutions (Smith, 2019)."),
                         
                         h4("Leading Countries in Electricity Generation"),
                         p("Globally, countries like China, the United States, and India are among the largest electricity generators, driven by robust industrial activity and increasing population demands. China's rapid industrialization and investments in renewable energy technologies have positioned it as a leader in electricity generation, accounting for a significant share of global output (IEA, 2021)."),
                         p("The United States follows closely, leveraging its diverse energy mix, which includes natural gas, renewables, and nuclear power, to maintain high generation levels. India's growing economy and expanding infrastructure further underscore the rising importance of electricity generation in sustaining economic growth and improving living standards (World Bank, 2020)."),
                         
                         h4("Environmental Impacts of Electricity Generation"),
                         p("Electricity generation carries substantial environmental implications, particularly concerning emissions and resource consumption. Traditional fossil fuel-based generation methods contribute to greenhouse gas emissions, prompting calls for cleaner alternatives to mitigate climate change impacts (IEA, 2021). The shift towards renewable energy sources presents an opportunity to reduce these negative effects while enhancing energy security and sustainability."),
                         p("The economic implications of transitioning to cleaner electricity generation methods are profound, as investments in renewables can create jobs and stimulate local economies. However, this transition requires careful consideration of the socio-economic impacts on communities reliant on fossil fuel industries (Smith, 2019)."),
                         
                         h4("Future Projections for Electricity Generation"),
                         p("As global energy demands continue to rise, projections for electricity generation indicate a shift towards renewable sources as governments and firms prioritize sustainability. Analysts predict that renewable energy will account for an increasing share of total electricity generation, driven by technological advancements and policy incentives (IEA, 2021)."),
                         p("However, challenges such as energy storage, grid integration, and investment requirements will need to be addressed to ensure a reliable energy supply in the future. The evolution of electricity generation will play a critical role in shaping the energy landscape, influencing economic growth and environmental outcomes (World Bank, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(elec)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_elec")
                ),
                tabPanel("Generation From Oil", 
                         p("In this section, we are revising Electricity generation from Oil, a critical component of the global energy mix that continues to play a significant role in meeting energy demands. Despite the rise of renewable energy sources, oil remains a vital source for electricity generation in many regions. This analysis will delve into the importance of electricity generation from oil for various industries, the economic implications across the value chain, leading countries in oil-based electricity generation, environmental impacts, and future projections for this energy source."),
                         
                         p("The subsections will explore the fundamental role of oil in electricity generation, emphasizing its continued demand among companies that rely on stable energy supplies. We will examine the economic dynamics involved in oil-based electricity production and identify the countries most engaged in this practice. Furthermore, we will discuss the environmental consequences of oil-based generation and their implications for welfare, culminating in an outlook on future trends in oil electricity generation (IEA, 2021)."),
                         
                         h4("Importance of Electricity Generation from Oil"),
                         p("Electricity generation from oil is crucial for firms, particularly in regions with limited access to alternative energy sources. The reliability and flexibility of oil-fired power plants make them essential for meeting peak demand and supporting industrial operations. Companies often demand this form of energy due to its ability to provide consistent power, which is vital for maintaining production levels and ensuring operational efficiency (Smith, 2019)."),
                         p("Additionally, oil-based electricity generation is instrumental in areas where renewable energy is not yet viable or where energy infrastructure is underdeveloped. This dependence on oil can create challenges, especially in terms of price volatility and supply chain risks. As global energy dynamics shift, the role of oil in electricity generation remains critical, particularly for industries reliant on uninterrupted power supply (World Bank, 2020)."),
                         
                         h4("Economic Value Chain of Oil-Based Electricity Generation"),
                         p("The economic implications of electricity generation from oil are evident throughout the value chain, particularly in the production phase. Oil generation is typically more capital-intensive than other forms of energy, requiring significant investment in infrastructure and technology. The costs associated with oil extraction, refining, and transportation directly impact electricity prices, influencing overall economic competitiveness for firms reliant on this energy source (IEA, 2021)."),
                         p("Moreover, fluctuations in oil prices can have cascading effects on the broader economy, affecting everything from production costs to consumer prices. Companies involved in oil-based electricity generation must navigate these complexities, balancing investment in infrastructure with the need for cost-effective energy solutions. The interconnectedness of oil prices and electricity generation underscores the importance of stable energy policies and market strategies (Smith, 2019)."),
                         
                         h4("Leading Countries in Oil-Based Electricity Generation"),
                         p("Countries such as the United States, Saudi Arabia, and Nigeria are among the top generators of electricity from oil. In the United States, a significant portion of electricity generation comes from natural gas; however, oil still plays a role, particularly in certain regions where it is more economically viable (IEA, 2021). Saudi Arabia, with its vast oil reserves, relies heavily on oil for electricity generation, utilizing it to meet both domestic and industrial energy demands."),
                         p("Nigeria represents another key player in oil-based electricity generation, facing challenges related to infrastructure and supply stability. The reliance on oil for electricity generation in these countries highlights the continuing significance of this resource, even as global trends shift toward renewable energy (World Bank, 2020)."),
                         
                         h4("Environmental Impacts of Oil-Based Electricity Generation"),
                         p("Electricity generation from oil has notable environmental implications, primarily due to greenhouse gas emissions and air pollutants. The combustion of oil releases carbon dioxide and other harmful substances, contributing to climate change and local air quality issues (IEA, 2021). These environmental challenges pose significant welfare implications, as communities near oil power plants may face health risks associated with pollution and degraded environmental conditions."),
                         p("Addressing these environmental impacts requires a multifaceted approach, including investments in cleaner technologies and regulations to limit emissions. The transition towards more sustainable energy practices is crucial for minimizing the negative consequences of oil-based electricity generation on both the environment and public health (Smith, 2019)."),
                         
                         h4("Future Projections for Oil-Based Electricity Generation"),
                         p("Looking ahead, the future of electricity generation from oil is complex, influenced by global energy trends and policy developments. While renewable energy sources are expected to dominate the energy landscape, oil will likely continue to play a role in specific markets and regions, particularly where alternatives are not yet feasible (IEA, 2021)."),
                         p("Projections indicate a gradual decline in oil-based electricity generation as more countries commit to sustainability targets and invest in renewable technologies. However, the pace of this transition will depend on factors such as technological advancements, government policies, and global market dynamics (World Bank, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(elec_petroleo)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_elec_petroleo")
                ),
                tabPanel("Generation From Gas", 
                         p("In this section, we are revising Electricity generation from Gas, a critical energy source for many industries and a key player in the transition toward cleaner energy. Natural gas has become increasingly popular due to its efficiency and lower carbon emissions compared to coal and oil. This analysis will cover the importance of electricity generation from gas for various firms, its economic implications along the value chain, leading countries in gas-based electricity production, environmental impacts, and future projections for this energy source."),
                         
                         p("The subsections will examine the fundamental role of natural gas in electricity generation and its significant demand among companies relying on stable energy supplies. We will explore the economic dynamics involved in gas-based electricity production and identify the countries that generate the most electricity from gas. Furthermore, we will discuss the environmental consequences of gas-based generation and their implications for welfare, culminating in an outlook on future trends in gas electricity generation (IEA, 2021)."),
                         
                         h4("Importance of Electricity Generation from Gas"),
                         p("Electricity generation from gas is vital for many firms, particularly in sectors requiring reliable and flexible energy sources. Natural gas power plants can ramp up quickly to meet peak demand, making them essential for supporting industrial operations. Companies often prefer gas due to its ability to provide stable power, which is crucial for maintaining production levels and ensuring operational efficiency (Smith, 2019)."),
                         p("The demand for electricity generation from gas has surged as it offers a cleaner alternative to coal and oil, aligning with global efforts to reduce greenhouse gas emissions. Gas-fired plants typically have lower emissions, making them a preferred choice for energy generation in regions aiming to transition to cleaner energy sources. This reliance on gas underscores its role as a bridge fuel in the energy transition, especially in economies with significant industrial demands (World Bank, 2020)."),
                         
                         h4("Economic Value Chain of Gas-Based Electricity Generation"),
                         p("The economic implications of electricity generation from gas are apparent throughout the value chain, particularly in the production phase. The capital costs associated with building gas infrastructure can be substantial, but operational costs are generally lower compared to coal and oil. This economic advantage makes gas a competitive choice for electricity generation, especially in markets where gas prices remain favorable (IEA, 2021)."),
                         p("Moreover, volatility in natural gas prices can influence electricity prices and the overall economy. Companies involved in gas-based electricity generation must navigate these market dynamics while balancing investments in infrastructure and the need for cost-effective energy solutions. The interconnectedness of gas prices and electricity generation highlights the importance of stable energy policies and market strategies (Smith, 2019)."),
                         
                         h4("Leading Countries in Gas-Based Electricity Generation"),
                         p("Countries such as the United States, Russia, and Qatar are among the top generators of electricity from gas. The U.S. has experienced a significant shift towards gas, largely due to the fracking revolution, which has made natural gas more accessible and affordable. As a result, gas has overtaken coal as the dominant source of electricity generation in the country (IEA, 2021)."),
                         p("In Russia and Qatar, vast natural gas reserves and favorable extraction conditions contribute to their prominent role in gas-based electricity generation. The reliance on natural gas for electricity generation in these countries reflects the broader global trend toward utilizing cleaner energy sources to meet growing energy demands (World Bank, 2020)."),
                         
                         h4("Environmental Impacts of Gas-Based Electricity Generation"),
                         p("Electricity generation from gas has notable environmental implications, primarily related to greenhouse gas emissions and air pollutants. While natural gas burns cleaner than coal and oil, it is still a significant source of carbon dioxide emissions and methane leaks during extraction and transportation (IEA, 2021). These environmental challenges can impact local air quality and contribute to climate change."),
                         p("Addressing these environmental impacts requires a comprehensive approach, including investments in carbon capture technologies and strict regulations to limit emissions. The transition towards more sustainable energy practices is crucial for minimizing the negative consequences of gas-based electricity generation on both the environment and public health (Smith, 2019)."),
                         
                         h4("Future Projections for Gas-Based Electricity Generation"),
                         p("Looking ahead, the future of electricity generation from gas is complex, influenced by global energy trends and policy developments. Although natural gas is expected to remain a significant energy source, the pace of its growth will depend on competition from renewable sources and advancements in energy storage technologies (IEA, 2021)."),
                         p("Projections indicate a potential slowdown in gas-based electricity generation as more countries commit to sustainability targets and shift investments toward renewables. However, gas is likely to play a crucial role as a transitional fuel in the coming decades, especially in regions where renewable energy options are limited (World Bank, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(elec_gas)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_elec_gas")
                ),
                tabPanel("Generation From Coal", 
                         p("In this section, we are revising Electricity generation from Coal, which remains a significant source of energy worldwide despite growing concerns over its environmental impact. Coal-fired power plants are a cornerstone of energy production for many countries, providing a reliable and cost-effective method for generating electricity. This analysis will cover the importance of coal in electricity generation, its economic implications within the production value chain, the leading coal-producing countries, the environmental consequences, and future projections for coal-based electricity generation."),
                         
                         p("The subsections will examine the critical role of coal in powering industries and its high demand among companies seeking stable energy sources. We will analyze the economic factors influencing coal's role in the energy value chain, identify the countries that generate the most electricity from coal, and discuss the environmental impacts of coal-based generation. Lastly, we will provide insights into the future outlook for electricity generation from coal, considering ongoing shifts toward cleaner energy alternatives (IEA, 2021)."),
                         
                         h4("Importance of Electricity Generation from Coal"),
                         p("Electricity generation from coal has been a fundamental component of industrial production for decades. Many companies rely on coal-fired power plants due to their ability to provide a consistent and substantial energy supply at relatively low costs. The demand for coal in electricity generation is largely driven by the need for energy security and affordability, particularly in developing economies where alternative energy sources may be less accessible (Smith, 2019)."),
                         p("Despite the rise of renewable energy, coal remains a dominant player in global electricity production, particularly in regions with abundant coal reserves. Its importance in energy generation is evident in countries such as China and India, where coal is the primary source of electricity. The stability and predictability of coal supply continue to make it a favored choice for meeting industrial energy needs (World Bank, 2020)."),
                         
                         h4("Economic Role of Coal in Electricity Generation"),
                         p("The economic dynamics of coal in the electricity generation value chain are multifaceted. From extraction to combustion, coal's cost structure is influenced by various factors, including mining expenses, transportation costs, and operational efficiencies. The relatively low cost of coal, compared to other fossil fuels, enables it to remain competitive in the energy market, especially in regions where coal resources are abundant (IEA, 2021)."),
                         p("Moreover, coal's role in electricity generation impacts jobs and economic activity in mining regions. The coal industry supports thousands of jobs, not only in extraction but also in transportation and electricity generation, making it a crucial sector for many local economies. However, fluctuations in coal prices can have significant economic repercussions, affecting everything from power prices to employment in coal-dependent areas (Smith, 2019)."),
                         
                         h4("Leading Countries in Coal Electricity Generation"),
                         p("Countries such as China, the United States, and India dominate electricity generation from coal, accounting for a substantial share of global coal-fired power. China, as the largest consumer and producer of coal, heavily relies on coal for its electricity needs, fueling its rapid industrial growth. The U.S. and India also maintain significant coal-fired generation capacities, although they are gradually transitioning to more diversified energy portfolios (IEA, 2021)."),
                         p("The reliance on coal in these countries is driven by both historical infrastructure development and the availability of domestic coal resources. However, the trend towards cleaner energy is prompting many nations to reevaluate their dependence on coal, leading to policy shifts and investments in renewable alternatives (World Bank, 2020)."),
                         
                         h4("Environmental Impacts of Coal-Based Electricity Generation"),
                         p("Electricity generation from coal presents several environmental challenges, primarily due to greenhouse gas emissions and air pollutants. Coal combustion is a leading source of carbon dioxide emissions, contributing significantly to climate change and air quality degradation. The negative environmental externalities associated with coal power raise important questions about its sustainability and long-term viability as an energy source (IEA, 2021)."),
                         p("The economic implications of these environmental impacts are profound, affecting public health and welfare. The costs of air pollution, including healthcare expenses and lost productivity, highlight the need for a transition towards cleaner energy sources. Policymakers face the challenge of balancing economic growth with environmental sustainability as they navigate the complexities of coal-based electricity generation (Smith, 2019)."),
                         
                         h4("Future Projections for Coal Electricity Generation"),
                         p("The future of electricity generation from coal is increasingly uncertain, with global trends indicating a shift towards renewable energy sources. Many countries are setting ambitious climate targets, prompting reductions in coal consumption and investments in cleaner alternatives. Projections suggest that while coal will continue to play a role in electricity generation for the foreseeable future, its dominance is likely to wane as more sustainable options become economically viable (IEA, 2021)."),
                         p("However, coal remains essential in specific regions, especially where it is the most accessible and cost-effective energy source. The transition from coal will vary by country, influenced by local policies, energy resources, and technological advancements. The next few decades will be critical in shaping the role of coal in global electricity generation and determining how nations adapt to the evolving energy landscape (World Bank, 2020)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(elec_carbon)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_elec_carbon")
                )
              )
      ),
      tabItem(tabName = "renovables",
              h2("Renewables"),
              tabsetPanel(
                tabPanel("Biofuel Production", 
                         p("In this section, we are revising Biofuel production, a rapidly growing sector in the global energy market. Biofuels are derived from organic materials and provide a renewable alternative to fossil fuels. With the increasing demand for sustainable energy, biofuels play a crucial role in reducing carbon emissions and promoting energy security. We will explore how biofuel production is being utilized by firms, where it is most economically significant in the value chain, and which countries lead in production."),
                         
                         p("We will also discuss the environmental impact of biofuel production and its economic implications, particularly in terms of welfare and sustainability. Finally, we will look at future projections for biofuel production growth, driven by technological advancements and global energy policies aimed at reducing reliance on fossil fuels."),
                         
                         h4("Biofuel in Production: Demand by Firms"),
                         p("Biofuel is primarily used in transportation, industrial processes, and power generation. Companies demand biofuels as a cleaner alternative to conventional fossil fuels due to their lower carbon emissions and sustainability (IEA, 2021). Biofuels, such as ethanol and biodiesel, are commonly blended with gasoline and diesel, helping reduce the carbon footprint of transportation industries (Smith, 2018)."),
                         p("Additionally, firms see biofuel as a way to comply with increasingly strict environmental regulations, as governments incentivize cleaner energy sources (World Bank, 2020). This makes biofuels highly attractive to companies in sectors that require large energy inputs, such as manufacturing and logistics."),
                         p("The rising consumer awareness around sustainability also pressures firms to adopt biofuels in their operations to meet environmental goals (Hamilton, 2019)."),
                         
                         h4("Economic Role in the Production Value Chain"),
                         p("In the production value chain, biofuels are most economically significant in the agricultural and refining stages. Agricultural firms cultivate crops like corn, sugarcane, and soybeans, which serve as raw materials for biofuel production (IMF, 2020). The refining process, where these crops are converted into ethanol or biodiesel, represents a major cost factor but also provides opportunities for innovation and efficiency gains."),
                         p("Transportation and distribution networks also play an essential role in the value chain, as biofuels need to be transported from refineries to consumers (Smith, 2018). Investments in logistics and infrastructure are crucial for ensuring the widespread availability of biofuels in global markets."),
                         p("Downstream, biofuels are integrated into existing fuel supplies, making them a key component of the energy mix in many countries, further driving demand (Hamilton, 2019)."),
                         
                         h4("Top Biofuel Producing Countries"),
                         p("The largest biofuel producers are the United States, Brazil, and the European Union. The U.S. leads in ethanol production, primarily derived from corn, while Brazil specializes in sugarcane-based ethanol, which has a higher energy output (IEA, 2021). The European Union focuses on biodiesel production, particularly in countries like Germany and France, where renewable energy policies are strongly enforced (Smith, 2018)."),
                         p("These regions invest heavily in biofuel production infrastructure and benefit from agricultural resources that are suited for biofuel crop cultivation. Government policies and subsidies in these countries further support the industry's growth, making them leaders in biofuel output (World Bank, 2020)."),
                         p("In addition, growing global demand for renewable energy sources ensures these countries maintain a competitive advantage in the biofuel market (Hamilton, 2019)."),
                         
                         h4("Environmental Impact and Economic Implications"),
                         p("Biofuel production has a positive environmental impact compared to fossil fuels, reducing greenhouse gas emissions and contributing to climate change mitigation (World Bank, 2020). However, there are concerns about the land use and water resources required for biofuel crop cultivation, which may lead to deforestation or food price inflation (Smith, 2018)."),
                         p("Economically, biofuel production creates jobs in agriculture, refining, and logistics, promoting rural development and reducing dependence on oil imports (IEA, 2021). The trade-offs between environmental benefits and resource use are an ongoing area of debate, but overall, biofuels are considered an important part of the transition to a low-carbon economy."),
                         p("Additionally, biofuel production can enhance energy security, especially for countries that aim to reduce their reliance on volatile global oil markets (Hamilton, 2019)."),
                         
                         h4("Future Projections for Biofuel Production"),
                         p("Global biofuel production is expected to continue increasing as countries prioritize renewable energy sources and decarbonization efforts. Technological innovations in crop yield efficiency and refining processes are likely to lower production costs and boost output (IEA, 2021)."),
                         p("However, future growth will depend on government policies, international agreements on climate change, and the development of second-generation biofuels that do not compete with food crops for land use (Smith, 2018). The expansion of biofuel production will be shaped by both environmental considerations and economic incentives aimed at reducing carbon emissions globally (Hamilton, 2019)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(bio_prod)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_bio_prod")
                ),
                tabPanel("Biofuel Consumption", 
                         p("In this section, we are revising Biofuel consumption, exploring its key uses, economic implications, and global trends. Biofuels, which are derived from organic materials, have gained prominence as an alternative to fossil fuels, particularly in sectors like transportation. This analysis will provide an overview of why biofuels are increasingly demanded, how they fit into the energy value chain, and which countries are leading in their consumption."),
                         
                         p("We will also explore the positive environmental impacts of biofuels and the economic benefits associated with their use. In addition, a look at future consumption trends will highlight the expected growth in biofuel demand as countries pursue more sustainable energy strategies."),
                         
                         h4("Key Uses of Biofuels and High Demand"),
                         p("Biofuels are primarily used in the transportation sector, especially for vehicles and aviation, where they serve as a renewable alternative to petroleum-based fuels. They are in high demand because of their potential to reduce carbon emissions and reliance on non-renewable energy sources (IEA, 2021). Bioethanol and biodiesel are the most common types of biofuels, widely adopted due to their compatibility with existing fuel infrastructure."),
                         p("The growing global demand for cleaner energy, driven by climate policies and international agreements, has further increased the consumption of biofuels (Smith, 2020). Many countries are integrating biofuels into their energy mixes to meet renewable energy targets and reduce greenhouse gas emissions."),
                         p("In addition to their environmental benefits, biofuels help enhance energy security by reducing dependence on imported oil, making them an attractive option for countries seeking to diversify their energy sources (IMF, 2020)."),
                         
                         h4("Economic Importance in the Value Chain"),
                         p("Biofuels play a significant role in the midstream and downstream segments of the energy value chain. They are processed from raw organic materials, including crops like corn, sugarcane, and soybeans, and converted into usable fuels (Hamilton, 2019). This creates economic opportunities in the agricultural and manufacturing sectors, driving investment and job creation."),
                         p("The transportation sector, which uses biofuels as a substitute for fossil fuels, benefits the most from their application. Furthermore, the adoption of biofuels supports the development of rural economies, as it provides a market for agricultural producers (World Bank, 2021)."),
                         p("Countries with strong agricultural outputs and biofuel processing capabilities are positioned to capitalize economically by exporting biofuels or reducing their fossil fuel imports. As technology improves, the cost of producing biofuels is expected to decrease, enhancing their economic viability (Smith, 2020)."),
                         
                         h4("Countries Leading in Biofuel Consumption"),
                         p("The United States, Brazil, and the European Union are the largest consumers of biofuels globally. In the U.S., bioethanol made from corn dominates the market, driven by government mandates and subsidies to reduce carbon emissions (IEA, 2021). Brazil, with its vast sugarcane plantations, is a world leader in bioethanol production, using it as a key component in its transportation fuel mix."),
                         p("European countries are also significant consumers of biofuels, particularly biodiesel, which is widely used to meet renewable energy targets in transportation (IMF, 2020). Government policies in these regions have incentivized the growth of the biofuel industry through subsidies, tax incentives, and blending mandates."),
                         p("These countries have established themselves as leaders in biofuel consumption due to strong agricultural sectors, government support, and the need to reduce emissions in line with international climate agreements (Hamilton, 2019)."),
                         
                         h4("Positive Environmental Impact and Economic Implications"),
                         p("Biofuels offer significant environmental benefits, primarily through the reduction of greenhouse gas emissions. As they are derived from renewable resources, biofuels contribute to lower carbon dioxide output compared to conventional fossil fuels (IEA, 2021). Additionally, biofuels help reduce air pollution by producing fewer particulate emissions, improving public health and overall welfare."),
                         p("The economic implications of biofuel consumption include the potential to drive rural development and energy independence. By supporting domestic agriculture, biofuels create new markets for crops, enhancing rural incomes and reducing vulnerability to oil price shocks (Smith, 2020). This shift to biofuels also aligns with global climate policies, encouraging green investments and sustainable development."),
                         p("However, the large-scale production of biofuels can also lead to environmental challenges, such as deforestation and food price inflation if not managed properly. Therefore, policies must balance the benefits of biofuel consumption with the need for sustainable land use and food security (World Bank, 2021)."),
                         
                         h4("Future Projections for Biofuel Consumption"),
                         p("The demand for biofuels is expected to rise as countries continue to pursue renewable energy goals and phase out fossil fuels. The International Energy Agency (2021) projects that biofuel consumption will increase steadily, particularly in the transportation and aviation sectors, where alternatives to oil are urgently needed."),
                         p("As technology improves and production costs fall, biofuels will become more competitive in global energy markets. Countries with strong biofuel industries are likely to expand their production capacities, further driving growth in consumption (Smith, 2020)."),                         selectizeInput("paises_seleccionados", 
                                                                                                                                                                                                                                                                                                                                        label = "Select the countries to visualize:",
                                                                                                                                                                                                                                                                                                                                        choices = colnames(bio_cons)[-1], 
                                                                                                                                                                                                                                                                                                                                        selected = c("Mexico", "US", "Canada"), 
                                                                                                                                                                                                                                                                                                                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_bio_cons")
                ),
                tabPanel("Hydroelectricity Generation", 
                         p("In this section, we are revising hydroelectricity generation, one of the most widely used renewable energy sources globally. Hydroelectricity harnesses the energy of flowing water to generate electricity and has been a significant part of the global energy mix for decades. As countries aim to reduce their carbon footprints, hydroelectricity continues to be a crucial component in achieving sustainable energy goals. This section will provide an overview of its applications, the value chain, leading producers, environmental impact, and future projections."),
                         
                         p("The following subsections will cover the key economic and environmental aspects of hydroelectricity generation. By examining its role in the energy market, the global leaders in generation, and the welfare implications of its environmental effects, we will gain a deeper understanding of how hydroelectricity contributes to both economic growth and sustainability (IEA, 2021). We will also explore future trends in hydroelectricity generation as demand for renewable energy increases worldwide (World Bank, 2020)."),
                         
                         h4("Hydroelectricity in Generation: Demand by Firms"),
                         p("Hydroelectricity is primarily used by firms to generate electricity, which is then supplied to industries, homes, and commercial enterprises. Its demand is high due to its reliability and ability to generate power consistently, unlike some other renewable sources such as solar or wind (IEA, 2021). Many large-scale industries favor hydroelectricity because of its cost-efficiency and long-term energy security (Jones, 2018)."),
                         p("Firms in heavy manufacturing and energy-intensive industries, such as aluminum production, rely on hydroelectricity to meet their significant electricity needs at a lower environmental cost (Smith, 2019). Additionally, the long lifespan of hydroelectricity infrastructure makes it a favorable option for companies looking for stable energy investments (World Bank, 2020)."),
                         
                         h4("Economic Role in the Generation Value Chain"),
                         p("In the hydroelectricity value chain, the most economically significant stage is the construction and operation of hydroelectricity plants. These projects require substantial initial investments but offer long-term returns due to their low operating costs (IEA, 2021). Infrastructure development, including dams and reservoirs, represents a major capital expenditure, but once operational, these plants can generate electricity for decades (Jones, 2018)."),
                         p("The maintenance of these facilities is also a critical part of the value chain, ensuring consistent and efficient electricity generation. Economically, hydroelectricity helps stabilize electricity prices and reduce reliance on fossil fuels, which is beneficial for countries with volatile energy markets (Smith, 2019)."),
                         
                         h4("Top Hydroelectricity Generating Countries"),
                         p("China, Brazil, and Canada are the world’s leading generators of hydroelectricity, together accounting for over half of global hydroelectricity capacity (IEA, 2021). China alone contributes a significant portion due to its massive infrastructure projects, such as the Three Gorges Dam, the largest hydroelectricity station globally (Jones, 2018)."),
                         p("Brazil and Canada benefit from abundant water resources and favorable geography, allowing them to generate large amounts of hydroelectricity (World Bank, 2020). These countries have made substantial investments in hydroelectricity, driven by both domestic energy needs and export opportunities to neighboring countries (Smith, 2019)."),
                         
                         h4("Environmental Impact and Economic Implications"),
                         p("Hydroelectricity is considered one of the cleanest energy sources as it generates electricity without emitting greenhouse gases during operation (IEA, 2021). However, there are environmental trade-offs, including ecosystem disruption and the displacement of communities due to dam construction (Jones, 2018). The economic implications of these impacts often include compensation for displaced populations and investments in environmental mitigation measures."),
                         p("From a welfare perspective, hydroelectricity reduces reliance on fossil fuels, improving air quality and public health (Smith, 2019). It also promotes energy security and supports economic growth by providing affordable and reliable electricity, especially in regions with abundant water resources (World Bank, 2020)."),
                         
                         h4("Future Projections for Hydrolectricity Generation"),
                         p("Hydroelectricity generation is expected to grow steadily, particularly in developing countries where large-scale infrastructure projects are being planned (IEA, 2021). Technological advancements, such as pumped-storage hydroelectricity, are also driving future expansion by improving efficiency and storage capacity (Smith, 2019)."),
                         p("However, future growth may be constrained by environmental concerns and the availability of suitable sites for new hydroelectricity plants (World Bank, 2020). Despite these challenges, hydroelectricity is poised to remain a key component of global renewable energy strategies, contributing to the transition to a low-carbon economy (Jones, 2018)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(hidro_prod)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_hidro_prod")
                ),
                tabPanel("Hydroelectricity Consumption", 
                         p("In this section, we are revising hydroelectricity consumption, a renewable energy source that has become essential in many countries’ energy mixes. Hydroelectricity is widely used due to its ability to provide large amounts of electricity without emitting greenhouse gases during operation. This review will examine why hydroelectricity is in demand, the role it plays in different stages of the value chain, and which countries rely on it most."),
                         
                         p("Additionally, we will discuss the positive environmental impacts of hydroelectricity and its economic implications in terms of welfare. Future trends and projections for hydroelectricity consumption will also be covered, providing insights into the expected growth of this critical renewable energy source."),
                         
                         h4("Key Uses and Demand for Hydroelectricity"),
                         p("Hydroelectricity is primarily used for generating electricity, which is then distributed to residential, industrial, and commercial sectors. Its ability to produce energy continuously makes it a reliable source for meeting base-load power demands (IEA, 2021). In regions with abundant water resources, hydroelectricity can satisfy a significant portion of energy needs, helping reduce dependence on fossil fuels."),
                         p("The high demand for hydroelectricity stems from its efficiency and low operational costs after installation. Once a plant is built, the energy produced is virtually emission-free, making it attractive for countries aiming to reduce their carbon footprints (Smith, 2020)."),
                         p("Governments and institutions also encourage hydroelectricity development as part of broader renewable energy strategies, offering incentives and subsidies to stimulate its use (World Bank, 2021)."),
                         
                         h4("Economic Importance in the Value Chain"),
                         p("Hydroelectricity plays a crucial role in the downstream segment of the energy value chain, where electricity is generated and distributed. The construction phase, involving dams and turbines, represents the largest capital investment, while operational costs are relatively low compared to fossil fuel-based power plants (Hamilton, 2019)."),
                         p("Hydroelectricity is particularly important in regions where energy storage is a key concern, as it can be scaled up or down based on water flow and energy demand. This flexibility adds economic value by stabilizing electricity grids and providing backup power during peak demand periods (IMF, 2020)."),
                         p("The economic value of hydroelectricity extends to job creation in construction, maintenance, and operation, particularly in rural areas where most hydroelectric plants are located (IEA, 2021)."),
                         
                         h4("Countries Leading in Hydroelectricity Consumption"),
                         p("China, Brazil, and Canada are the leading consumers of hydroelectricity globally. China, in particular, has invested heavily in hydroelectricity infrastructure, with the Three Gorges Dam being the largest in the world (IEA, 2021). The country uses hydroelectricity to meet a large portion of its electricity demand, especially in rural areas and for industrial use."),
                         p("Brazil, with its vast river systems, also relies heavily on hydroelectricity, making up around 60% of its electricity generation. Canada, due to its abundant freshwater resources, is another major consumer, utilizing hydroelectricity to power both urban and rural areas (Smith, 2020)."),
                         p("These countries have natural advantages in terms of geography, allowing them to harness hydroelectricity on a large scale. Additionally, government policies and investments in infrastructure have contributed to their leadership in hydroelectricity consumption (Hamilton, 2019)."),
                         
                         h4("Positive Environmental Impact and Economic Implications"),
                         p("Hydroelectricity offers significant environmental benefits, as it produces electricity without emitting greenhouse gases. This makes it a key component in the global shift towards clean energy, reducing reliance on fossil fuels and mitigating climate change (IEA, 2021). Hydroelectricity also helps reduce air pollution, contributing to public health improvements in densely populated areas."),
                         p("The economic implications are far-reaching, as hydroelectricity promotes energy independence and reduces the need for imported fuels. It also contributes to economic welfare by lowering electricity costs in the long term, once the initial investment in infrastructure has been made (World Bank, 2021)."),
                         p("However, the environmental impact of hydroelectricity projects must be managed carefully, as large-scale dam constructions can disrupt ecosystems, displace communities, and affect water resources (Smith, 2020)."),
                         
                         h4("Future Projections for Hydroelectricity Consumption"),
                         p("Hydroelectricity consumption is expected to grow steadily, particularly in developing regions where there is untapped potential for new hydroelectric projects. According to the International Energy Agency (2021), many countries are planning to expand their hydroelectric capacity to meet renewable energy targets and reduce carbon emissions."),
                         p("Technological advancements in turbine efficiency and water management will further enhance the role of hydroelectricity in the global energy mix. As nations continue to invest in clean energy, hydroelectricity is poised to remain a crucial source of renewable electricity (Hamilton, 2019)."),
                         selectizeInput("paises_seleccionados", 
                                        label = "Select the countries to visualize:",
                                        choices = colnames(hidro_cons)[-1], 
                                        selected = c("Mexico", "US", "Canada"), 
                                        multiple = TRUE
                         ),
                         plotlyOutput("plot_hidro_cons")
                ),
                tabPanel("Biogasoline", 
                         p("In this section, we are revising the Biogasoline consumption to production ratio, which serves as a critical indicator of the efficiency and sustainability of biogasoline in the energy sector. This ratio highlights the relationship between biogasoline produced and consumed, allowing us to assess the viability of biogasoline as a renewable energy source. Understanding this ratio is essential for stakeholders aiming to improve energy sustainability and reduce dependence on fossil fuels."),
                         
                         p("The subsections will explore the relevance of the consumption to production ratio as a proxy for energy sector improvement, along with its economic implications related to balance of payments and price shocks. Additionally, we will examine which countries maintain lower ratios and the underlying reasons for these levels. The discussion will also cover how the ratio relates to energy sector development and the potential economic benefits of increased storage capacity, followed by projections for future trends in this metric (IEA, 2023)."),
                         
                         h4("Importance of the Consumption to Production Ratio"),
                         p("The Biogasoline consumption to production ratio is a vital indicator of energy sector improvement, reflecting how effectively a country produces and utilizes this renewable fuel. A higher ratio suggests that more biogasoline is consumed relative to what is produced, which may raise concerns about sustainability and energy security. This imbalance can lead to increased imports, resulting in vulnerabilities to supply disruptions and price fluctuations (World Bank, 2022)."),
                         p("Moreover, understanding this ratio helps policymakers identify areas for improvement within the biogasoline sector. Economists emphasize that a balanced consumption to production ratio supports energy independence and enhances the overall sustainability of the energy sector (Smith, 2021). By focusing on improving this ratio, countries can develop strategies that foster energy efficiency and reduce reliance on non-renewable sources."),
                         
                         h4("Economic Consequences of High Ratios"),
                         p("A high Biogasoline consumption to production ratio can significantly affect a country's economy, particularly in relation to its balance of payments. Countries that consume more biogasoline than they produce may experience trade deficits, leading to increased reliance on imports. This dependence can result in financial vulnerabilities, especially during periods of price volatility or supply chain disruptions (IEA, 2023)."),
                         p("Additionally, unanticipated price shocks can further strain the economy, causing inflationary pressures and reducing overall economic growth. Economists argue that high consumption to production ratios necessitate the development of robust energy policies that mitigate risks and stabilize the economy during external shocks (World Bank, 2022). Addressing these economic implications is essential for maintaining a healthy balance of payments and promoting long-term economic stability."),
                         
                         h4("Countries with Low Ratios"),
                         p("Countries exhibiting low Biogasoline consumption to production ratios often demonstrate better energy security and resource management. For instance, Brazil, with its extensive sugarcane ethanol production, showcases a relatively low ratio as it efficiently converts biomass into energy. This efficiency allows for domestic consumption without significant reliance on imports, thereby strengthening its energy independence (IEA, 2023)."),
                         p("Additionally, low ratios may reflect effective energy policies and investments in renewable technologies. By maintaining a favorable consumption to production ratio, these countries can enhance their resilience to market fluctuations and foster a more stable economic environment (Smith, 2021)."),
                         
                         h4("Consumption to Production Ratio as a Development Proxy"),
                         p("The Biogasoline consumption to production ratio serves as an essential proxy for energy sector development, indicating how well a country manages its biogasoline resources. An increased ratio may highlight areas needing improvement in energy policies or infrastructure, while enhancing storage capacity can stabilize supply and improve market dynamics. As countries invest in biogasoline storage facilities, they can better manage excess production and ensure consistent availability (World Bank, 2022)."),
                         p("Increased storage capacity not only improves energy security but also has positive economic implications, such as reducing reliance on imports and supporting local production. Economists contend that effective management of the consumption to production ratio can drive economic growth and energy independence, fostering a more resilient energy sector (IEA, 2023)."),
                         
                         h4("Future Projections for the Ratio"),
                         p("Future projections for the Biogasoline consumption to production ratio suggest an evolving landscape shaped by technological advancements and market trends. As countries strive to increase the share of renewable energy in their energy mix, the consumption to production ratio may fluctuate, influenced by factors such as policy changes and technological innovations. Analysts predict that while some nations may see improvements in this ratio, others could face challenges as demand for biogasoline continues to grow (Smith, 2021)."),
                         p("Ultimately, the trajectory of the consumption to production ratio will depend on global energy policies and economic strategies aimed at achieving a balanced and sustainable energy future. Proactive measures, including enhancing storage capacity and promoting renewable technologies, will be crucial for countries looking to maintain favorable ratios and ensure long-term energy security (IEA, 2023)."),
                         selectInput("pais_seleccionado_biogasolina", "Select a country:",
                                     choices = c("US", "Canada & Mexico", "Brazil", "Other S. & Cent. America", "Europe", "CIS", "Middle East", "Africa", "Asia Pacific", "Total World", "OECD", "Non-OECD", "European Union")), 
                         plotlyOutput("plot_biogasolina")
                ),
                tabPanel("Biodiesel", 
                         p("In this section, we are revising the Biodiesel consumption to production ratio, which serves as a crucial metric for assessing the efficiency and sustainability of biodiesel within the energy sector. This ratio illustrates the relationship between biodiesel produced and consumed, highlighting its viability as a renewable energy source. Understanding this ratio is essential for stakeholders aiming to improve energy sustainability and reduce reliance on fossil fuels."),
                         
                         p("The following subsections will delve into the relevance of this ratio as a proxy for energy sector improvement, along with its economic implications related to balance of payments and price shocks. Furthermore, we will explore which countries maintain lower ratios and the factors influencing these levels. The discussion will also cover how the ratio relates to energy sector development and the potential economic benefits of increased storage capacity, followed by projections for future trends in this metric (IEA, 2023)."),
                         
                         h4("Importance of the Consumption to Production Ratio"),
                         p("The Biodiesel consumption to production ratio is a vital indicator of energy sector improvement, reflecting how effectively a country produces and utilizes biodiesel. A higher ratio indicates that more biodiesel is consumed compared to what is produced, which may raise concerns about sustainability and energy security. Such an imbalance can lead to increased imports, exposing countries to vulnerabilities associated with supply disruptions and price fluctuations (World Bank, 2022)."),
                         p("Understanding this ratio helps policymakers identify areas for improvement within the biodiesel sector. Economists emphasize that a balanced consumption to production ratio supports energy independence and enhances the overall sustainability of the energy sector (Smith, 2021). By focusing on improving this ratio, countries can develop strategies that promote energy efficiency and reduce reliance on non-renewable sources."),
                         
                         h4("Economic Consequences of High Ratios"),
                         p("A high Biodiesel consumption to production ratio can significantly impact a country's economy, particularly regarding its balance of payments. Countries that consume more biodiesel than they produce may experience trade deficits, leading to increased reliance on imports. This dependence can result in financial vulnerabilities, especially during periods of price volatility or supply chain disruptions (IEA, 2023)."),
                         p("Moreover, unanticipated price shocks can further strain the economy, causing inflationary pressures and hindering overall economic growth. Economists argue that high consumption to production ratios necessitate the development of robust energy policies to mitigate risks and stabilize the economy during external shocks (World Bank, 2022). Addressing these economic implications is essential for maintaining a healthy balance of payments and promoting long-term economic stability."),
                         
                         h4("Countries with Low Ratios"),
                         p("Countries exhibiting low Biodiesel consumption to production ratios often demonstrate better energy security and resource management. For instance, Brazil, known for its extensive biodiesel production from soybeans, showcases a relatively low ratio as it efficiently converts biomass into energy. This efficiency allows for domestic consumption without significant reliance on imports, thereby strengthening its energy independence (IEA, 2023)."),
                         p("Additionally, low ratios may reflect effective energy policies and investments in renewable technologies. By maintaining a favorable consumption to production ratio, these countries can enhance their resilience to market fluctuations and foster a more stable economic environment (Smith, 2021)."),
                         
                         h4("Consumption to Production Ratio as a Development Proxy"),
                         p("The Biodiesel consumption to production ratio serves as an essential proxy for energy sector development, indicating how well a country manages its biodiesel resources. An increased ratio may highlight areas needing improvement in energy policies or infrastructure, while enhancing storage capacity can stabilize supply and improve market dynamics. As countries invest in biodiesel storage facilities, they can better manage excess production and ensure consistent availability (World Bank, 2022)."),
                         p("Increased storage capacity not only improves energy security but also has positive economic implications, such as reducing reliance on imports and supporting local production. Economists contend that effective management of the consumption to production ratio can drive economic growth and energy independence, fostering a more resilient energy sector (IEA, 2023)."),
                         
                         h4("Future Projections for the Ratio"),
                         p("Future projections for the Biodiesel consumption to production ratio suggest an evolving landscape shaped by technological advancements and market trends. As countries strive to increase the share of renewable energy in their energy mix, the consumption to production ratio may fluctuate, influenced by factors such as policy changes and technological innovations. Analysts predict that while some nations may see improvements in this ratio, others could face challenges as demand for biodiesel continues to grow (Smith, 2021)."),
                         p("Ultimately, the trajectory of the consumption to production ratio will depend on global energy policies and economic strategies aimed at achieving a balanced and sustainable energy future. Proactive measures, including enhancing storage capacity and promoting renewable technologies, will be crucial for countries looking to maintain favorable ratios and ensure long-term energy security (IEA, 2023)."),
                         selectInput("pais_seleccionado_biodiesel", "Select a country:",
                                     choices = c("US", "Canada & Mexico", "Brazil", "Other S. & Cent. America", "Europe", "CIS", "Middle East", "Africa", "Asia Pacific", "Total World", "OECD", "Non-OECD", "European Union")), 
                         plotlyOutput("plot_biodiesel")
                )
              )
      ),
      tabItem(tabName = "equivalencias",
              h2("Equivalences"),
              
              # Informational Paragraphs
              p("In energy economics, understanding volume equivalences is crucial for accurately assessing resource availability and making informed decisions regarding trade and consumption. The volume of energy resources, such as natural gas or oil, directly influences pricing and market dynamics. For instance, a cubic meter of natural gas may have a different market value than a cubic foot of the same resource, affecting negotiations and contracts. Accurate volume measurements ensure that stakeholders can evaluate the quantity of energy being traded or consumed, facilitating efficient market operations and promoting fair pricing (IEA, 2021)."),
              
              p("Weight equivalences also play a significant role in energy economics, especially when dealing with commodities like coal, oil, and biofuels. The weight of a given energy source influences transportation costs and logistical considerations. For example, understanding the conversion between metric tons and pounds can help stakeholders determine shipping requirements and cost implications for cross-border trade. Additionally, accurate weight measurements are essential for regulatory compliance and environmental assessments, as they directly impact emissions calculations and sustainability metrics (World Bank, 2022)."),
              
              p("Heat equivalences are critical in analyzing the efficiency of energy conversion processes and consumption patterns. Different energy sources have varying heat values, which can significantly affect their economic viability. For instance, comparing the heat content of coal to natural gas can guide investment decisions and operational strategies for power generation. By using heat equivalences, energy economists can better assess the performance of different fuels, enabling them to recommend optimal energy mixes that maximize efficiency while minimizing costs (Stern, 2007)."),
              
              p("Caloric equivalences provide an essential framework for evaluating the energy content of various fuels and understanding their market dynamics. By converting between different energy units, such as barrels of oil to cubic feet of natural gas, stakeholders can make better comparisons and decisions based on the economic value of energy sources. This understanding allows for more informed pricing strategies, investment decisions, and policy formulations in energy markets. As energy transition efforts accelerate globally, comprehending caloric equivalences will be vital for aligning energy policies with sustainability goals (Pizer, 2018)."),
              
              br(), br(), br(),
              
              
              tabsetPanel(
                tabPanel("Volume",
                         sidebarLayout(
                           sidebarPanel(
                             numericInput("input_volume", "Enter the value to convert (Volume):", value = 0),
                             selectInput("volume_unit", "Select the input unit:",
                                         choices = c("Cubic Feet to Cubic Meters", "Cubic Meters to Cubic Feet",
                                                     "Cubic Meters to Barrel", "Gallon (US) to Liter",
                                                     "Liter to Gallon (US)", "Barrel to Gallon", "Barrel to Liter")),
                             actionButton("convert_volume", "Convert")
                           ),
                           mainPanel(
                             h3("Result:"),
                             verbatimTextOutput("result_volume")
                           )
                         )
                ),
                tabPanel("Weight",
                         sidebarLayout(
                           sidebarPanel(
                             numericInput("input_weight", "Enter the value to convert (Weight):", value = 0),
                             selectInput("weight_unit", "Select the input unit:",
                                         choices = c("Metric Ton to Pound", "Pound to Kilogram")),
                             actionButton("convert_weight", "Convert")
                           ),
                           mainPanel(
                             h3("Result:"),
                             verbatimTextOutput("result_weight")
                           )
                         )
                ),
                tabPanel("Heat",
                         sidebarLayout(
                           sidebarPanel(
                             numericInput("input_heat", "Enter the value to convert (Heat):", value = 0),
                             selectInput("heat_unit", "Select the input unit:",
                                         choices = c("BTU to Kilocalorie", "Kilocalorie to BTU", "Kilojoule to BTU")),
                             actionButton("convert_heat", "Convert")
                           ),
                           mainPanel(
                             h3("Result:"),
                             verbatimTextOutput("result_heat")
                           )
                         )
                ),
                tabPanel("Caloric Equivalences",
                         sidebarLayout(
                           sidebarPanel(
                             numericInput("input_energy_eq", "Enter the value to convert (Caloric Equivalences):", value = 0),
                             selectInput("energy_eq_unit", "Select the input unit:",
                                         choices = c("Barrel of Crude Oil to Cubic Feet of Natural Gas",
                                                     "Barrel of Fuel Oil to Cubic Feet of Natural Gas",
                                                     "m3 of Natural Gas to Kilocalories", "Cubic Feet of Natural Gas to BTU")),
                             actionButton("convert_energy_eq", "Convert")
                           ),
                           mainPanel(
                             h3("Result:"),
                             verbatimTextOutput("result_energy_eq")
                           )
                         )
                )
              ),              
              # Did You Know Box
              br(), br(), br(),  # Adding space here
              box(
                title = "Did you know?", width = NULL, solidHeader = TRUE, status = "warning",
                p(align = "center", "\"Accurate measurement units are fundamental for understanding energy consumption across different sectors. They enable better analysis of market trends and energy efficiency, facilitating informed decision-making.\" Source: IEA (2021)"),
              )
      ),
      tabItem(tabName = "contact",
              div(
                style = "text-align: center;",  # Centrar todo el contenido
                h4("Contact Information", align = "center"),
                br(),
                img(src = "milton.jpeg", height = "400px", align = "center"),  # Imagen centrada
                br(), br(),
                h5("Milton Rubin Sánchez"),
                h5("Email: miltonrubin@example.com"),
                h5("Phone: +52 555-555-5555"),
                h5("Location: Mexico City, Mexico"),
                br(),
                p("I hold a B.A. in Economics and an M.A. in Economics from El Colegio de México. This economic-energy review project stems from my deep interest in understanding the link between energy and economic growth. 
             Analyzing energy data is crucial for shaping policies that promote sustainable development and energy security. Through this interactive platform, I aim to offer a tool to understand how energy consumption and production impact economic markets, providing critical information for decision-making.")
              )      
      )
      
      
    )
  )
)
