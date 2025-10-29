# Loading necessary libraries for data import, manipulation, and date handling
library(readr)
library(dplyr)
library(lubridate)
# Reading the dataset from CSV file
dataset <- read_csv("AEP_hourly11.csv")
# Creating new time-related features from the Datetime column

dataset$Datetime <- dmy_hm(dataset$Datetime)

dataset <- dataset %>%
  mutate(
    Year = year(Datetime),
    Month = month(Datetime),
    Day = day(Datetime),
    Hour = hour(Datetime),
    Weekday = wday(Datetime, label = TRUE)  # gives weekday names like Mon, Tue
  )
# Checking for missing values in the dataset
sum(is.na(dataset))

# Looking at the structure of the dataset
str(dataset)

# Viewing summary statistics for numeric columns
summary(dataset)

