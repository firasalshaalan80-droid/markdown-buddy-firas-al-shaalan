AI Assistance Declaration: I used Gemini (November 29, 2026) for drafting Markdown structure, generating R documentation templates, and syntax validation. Prompts used: "Generate a professional README.md file using Markdown" and "Review the Markdown for syntax errors." I verified outputs using GitHub's Markdown preview and Posit Cloud. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

# Synthetic Retail Sales Analysis in R

## Overview
This repository contains an R data analysis workflow designed to clean, summarize, and visualize synthetic retail transaction data. It demonstrates reproducible data science practices using structured R scripts and R Markdown documentation.

## Repository Structure
* `README.md` - Project overview, setup instructions, and usage guide.
* `analysis_script.R` - Core R script for data cleaning and summary statistics.
* `script_documentation.Rmd` - Detailed R Markdown documentation of the analysis script.
* `Reflection.md` - Reflection on AI-assisted documentation workflows and validation.
* `Appendix_AI_Prompts.md` - Log of iterative AI prompts and validation checks.

## Installation & Dependencies
To run the scripts in this project, install R (version 4.3+) and the required `tidyverse` packages in RStudio or Posit Cloud:

```r
install.packages(c("dplyr", "ggplot2", "readr"))
```
library(dplyr)
library(dplyr)
library(dplyr)
library(ggplot2)
library(readr)

# Load synthetic dataset
sales_data <- read_csv("synthetic_sales.csv")

# Summarize revenue by category
summary_table <- sales_data %>%
  group_by(Category) %>%
  summarise(
    Total_Revenue = sum(Revenue, na.rm = TRUE),
    Avg_Order = mean(Revenue, na.rm = TRUE)
  )

print(summary_table)
