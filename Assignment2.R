# Install necessary package in order to read .xlsx files
# and load the data from it into a data frame
install.packages("readxl")
library("readxl")

# Load data from a .xlsx file with the relevant data
# into a data frame
df <- read_excel("D598 Data Set.xlsx")

# Identify any duplicate rows in the data frame (if any)
duplicated(df)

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
filterdf <- df %>%
  filter(`Debt to Equity` < 0)

# Create new data frame that provides debt-to-income ratios
# for every business in the data set
debtincomedf <- df[,c('Total Long-term Debt', 'Total Revenue')]
debtincomedf$`Debt to Income` <-
  debtincomedf$`Total Long-term Debt`/debtincomedf$`Total Revenue`
debtincomedf <- subset(debtincomedf,
                       select = c(`Debt to Income`))

# Concatenate the debt-to-income ratio data frame with
# the original data frame
df <- cbind(df, debtincomedf)
