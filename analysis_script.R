# AI Assistance Declaration: I used Gemini (November 29, 2026) for structuring this synthetic R script example.
# Prompts used: "Provide a short synthetic R script for retail sales aggregation."
# I verified outputs manually and reviewed the script structure. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

library(dplyr)
library(ggplot2)

# Create synthetic retail sales dataset
set.seed(42)
sales_data <- data.frame(
  Transaction_ID = 1001:1012,
  Category = c("Electronics", "Clothing", "Home", "Books",
               "Electronics", "Clothing", "Home", "Books",
               "Electronics", "Clothing", "Home", "Books"),
  Units_Sold = c(2, 5, 3, 4, 1, 6, 2, 3, 4, 2, 5, 1),
  Revenue = c(240, 150, 90, 60, 120, 180, 65, 45, 480, 70, 155, 20)
)

# Summarize revenue by product category
summary_table <- sales_data %>%
  group_by(Category) %>%
  summarise(
    Transactions = n(),
    Total_Units = sum(Units_Sold, na.rm = TRUE),
    Total_Revenue = sum(Revenue, na.rm = TRUE),
    Avg_Revenue = mean(Revenue, na.rm = TRUE)
  )

print(summary_table)

# Visualize total revenue by category
ggplot(summary_table, aes(x = reorder(Category, -Total_Revenue), y = Total_Revenue, fill = Category)) +
  geom_col() +
  labs(
    title = "Total Synthetic Revenue by Category",
    x = "Product Category",
    y = "Revenue ($)"
  ) +
  theme_minimal()
