# Use this when years are listed in the rows ------------------------------

# GDP Deflator data pulled 12/5/2025

#Load library
library(writexl)

#Input GDP Deflator from BEA
gdp_deflator <- c(97.316,	98.241, 100.000,	102.291,	103.979,	105.377,	110.186,	118.023,	122.390,	125.428)

#Vector of Years
year <- c(2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024)

#Index GDP Deflator
convert <-  function(i) {
  index <- gdp_deflator[10] / i
  return(index)
}
deflator <- convert(gdp_deflator)

#Create data frame for year and GDP deflator
df <- as.data.frame(cbind(year, deflator))

#Merge data by year (enter dataframe name)
adjusted <- merge(grants_data, df, by = 'year')

#Multiply amount by deflator
adjusted$new_pa <- adjusted$pa_amount * adjusted$deflator
adjusted$new_ih <- adjusted$ihp_amount * adjusted$deflator

#Export to Excel file
write_xlsx(adjusted, 'scaled_disaster_data.xlsx')