# Install necessary package in order to read .xlsx files
# and load the data from it into a data frame
install.packages("readxl")
library("readxl")

# Load data from a .xlsx file with the relevant data
# into a data frame
df <- read_excel("D598 Data Set.xlsx")

# Identify any duplicate rows in the data frame (if any)
duplicated(df)

# Remove any duplicate rows in the data frame (if any)
df <- df[!duplicated(df),]

# Install necessary package in order to group data
install.packages("dplyr")
library("dplyr")

# Group IDs by state, and run descriptive stats for all numeric
# variables by state, storing this result as a new data frame
desc_stats_df <- df %>%
  group_by(`Business State`) %>%
  summarize(across(where(is.numeric) &
                     !'Business ID', list(mean = mean,
                                           median = median,
                                           max = max,
                                           min = min)))

# Identify all businesses with negative debt-to-equity ratios
# in the data frame, storing the result in a new data frame
# If none are found, filterdf will be an empty data frame
filterdf <- df %>%
  filter(`Debt to Equity` < 0)

# Create new data frame that provides debt-to-income ratios
# for every business in the data set
debtincomedf <- df[,c('Total Long-term Debt', 'Total Revenue')]

# Handle division by 0 or NA by using ifelse
debtincomedf$`Debt to Income` <- with(debtincomedf,
                                      ifelse(`Total Revenue` == 0 | is.na(`Total Revenue`), NA,
                                             `Total Long-term Debt` / `Total Revenue`)
)
debtincomedf <- subset(debtincomedf,
                       select = c(`Debt to Income`))

# Concatenate the debt-to-income ratio data frame with
# the original data frame
df <- cbind(df, debtincomedf)

# Vertical bar plot for average (mean) debt to equity by state
barplot(desc_stats_df$`Debt to Equity_mean`,
        names.arg = desc_stats_df$`Business State`,
        main = 'Average Debt to Equity by State',
        las=3, col = 'blue', horiz = FALSE)

# Scatter plot for debt-to-equity vs profit margin
# High debt = a lot of profit or not?
data(df)
plot(df$`Debt to Equity`, df$`Profit Margin`,
     main = "Debt to Equity vs Profit Margin",
     xlab = "Debt to Equity", ylab = "Profit Margin",
     ylim = c(-4, 2))

# Scatter plot for debt-to-equity vs debt-to-income
# (High debt-to-equity correlated with high debt-to-income?)
data(df)
plot(df$`Debt to Equity`, df$`Debt to Income`,
     main = "Debt to Equity vs Debt to Income",
     xlab = "Debt to Equity", ylab = "Debt to Income")

# Vertical bar plot for max profit margin by state
barplot(desc_stats_df$`Profit Margin_max`,
        names.arg = desc_stats_df$`Business State`,
        main = 'Max Profit Margin by State',
        las=3, col = 'blue', horiz = FALSE)

