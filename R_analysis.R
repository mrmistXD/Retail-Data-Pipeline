library(DBI)
library(RMySQL)
library(ggplot2)


con <- dbConnect(MySQL(), 
                 user = "root", 
                 password = "YOUR_PASSWORD_HERE", # Replace with your local MySQL password 
                 dbname = "retail_db", 
                 host = "localhost")


df <- dbGetQuery(con, "
    SELECT p.category, SUM(s.units_sold) as total_units
    FROM Sales s
    JOIN Products p ON s.product_id = p.product_id
    GROUP BY p.category
")


ggplot(df, aes(x = category, y = total_units, fill = category)) +
  geom_bar(stat = "identity") +
  theme_minimal() +
  labs(title = "Total Units Sold by Category", x = "Category", y = "Units Sold")

dbDisconnect(con)