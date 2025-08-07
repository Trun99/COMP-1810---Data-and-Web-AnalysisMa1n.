setwd("C:/Users/Admin/OneDrive/COMP 1810/CW")
getwd()
View(df)



# Read file CSV
df <- read.csv("Web Analytic_Dataset.csv")

# Define cleaning function to remove commas & percentages signs, then convert to numeric
clean_numeric <- function(x)
{
  as.numeric(gsub(",","",gsub("%","",as.character(x))))
} 
cols_to_clean <- c("Users","New Users","Sessions","Bounce.Rate","Pageviews","Conversion.Rate",
                   "Transactions","Revenue","Quantity.Sold")
df["Users"] <- lapply(df["Users"], clean_numeric)