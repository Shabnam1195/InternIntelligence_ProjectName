data = read.csv("AEP_hourly11.csv")
aep_weekdays_sum=dataset %>% group_by(Weekday) %>% summarise(sum_AEP=sum(AEP_MW))
