library(ggplot2)

# Plotting average energy consumption by year
dataset %>%
  group_by(Year) %>%
  summarise(Avg_MW = mean(AEP_MW, na.rm = TRUE)) %>%
  ggplot(aes(x = factor(Year), y = Avg_MW)) +
  geom_col(fill = "steelblue") +
  labs(title = "Average Energy Consumption by Year",
       x = "Year", y = "Average MW")
# Plotting average hourly consumption across all days
dataset %>%
  group_by(Hour) %>%
  summarise(Avg_MW = mean(AEP_MW, na.rm = TRUE)) %>%
  ggplot(aes(x = Hour, y = Avg_MW)) +
  geom_line(color = "darkgreen", linewidth = 1) +
  geom_point() +
  labs(title = "Average Hourly Energy Consumption",
       x = "Hour of Day", y = "Average MW")
# Plotting monthly average energy consumption by year
dataset %>%
  group_by(Year, Month) %>%
  summarise(Avg_MW = mean(AEP_MW, na.rm = TRUE)) %>%
  ggplot(aes(x = Month, y = Avg_MW, group = Year, color = factor(Year))) +
  geom_line() +
  labs(title = "Monthly Average Energy Consumption by Year",
       x = "Month", y = "Average MW") +
  scale_x_continuous(breaks = 1:12) +
  theme_minimal()


# Creating a new column 'Season' based on month
dataset <- dataset %>%
  mutate(Season = case_when(
    Month %in% c(12, 1, 2)  ~ "Winter",
    Month %in% c(3, 4, 5)   ~ "Spring",
    Month %in% c(6, 7, 8)   ~ "Summer",
    Month %in% c(9, 10, 11) ~ "Fall"
  ))


# Plotting energy consumption distribution by season using boxplots
dataset %>%
  group_by(Year, Season) %>%
  summarise(Avg_MW = mean(AEP_MW, na.rm = TRUE)) %>%
  ggplot(aes(x = Season, y = Avg_MW, fill = Season)) +
  geom_boxplot() +
  labs(title = "Energy Consumption Distribution by Season",
       x = "Season", y = "Average MW") +
  theme_minimal()
