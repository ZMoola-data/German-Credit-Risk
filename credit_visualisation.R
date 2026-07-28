library(DBI)
library(RPostgres)
library(ggplot2)
library(dplyr)
library(scales)

con <- dbConnect(RPostgres::Postgres(),
                 dbname = "credit_risk_db",
                 host = "localhost",
                 port = 5432,
                 user = "postgres",
                 password = "Dummy_Password")

query <- "
    SELECT purpose, credit_amount 
    FROM credit_origination;"

credit_data <- dbGetQuery(con, query)


ggplot(credit_data, aes(x = reorder(purpose, credit_amount, FUN = median), y = credit_amount, fill = purpose)) +
  geom_boxplot(alpha = 0.8, outlier.colour = "red", outlier.alpha = 0.6) +
  scale_y_continuous(labels = scales::comma) + 
  scale_fill_viridis_d(option = "mako", begin = 0.3, end = 0.8) +
  coord_flip() +
  labs(
    title = "Distribution of Credit Amounts by Loan Purpose",
    subtitle = "Analysing median requests and application outliers (in DM)",
    x = "Loan Purpose",
    y = "Credit Amount",
    caption = "Data Source: German Credit Risk Database"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "none", 
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(colour = "grey40", size = 11, margin = margin(b = 10)),
    panel.grid.major.y = element_blank(), 
    panel.grid.minor = element_blank(),
    axis.text = element_text(colour = "black")
  )

dbDisconnect(con)