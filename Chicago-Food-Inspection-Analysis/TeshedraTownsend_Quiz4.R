# Teshedra Townsend
# Quiz 4

# Clear any existing user-defined objects
rm(list=ls())

library(dplyr)
library(ggplot2)
library(forecast)
library(zoo)

# Download the Austin Animal Center Intakes data (data dictionary: https://data.austintexas.gov/Health-and-Community-Services/Austin-Animal-Center-Intakes-10-01-2013-to-05-05-2/wter-evkm)
Intakes <- read.csv("https://data.austintexas.gov/api/views/wter-evkm/rows.csv?accessType=DOWNLOAD")

# Welcome to your fourth hands-on work in R. By now the syntax should be familiar, every question below is a variation on the example scripts we worked through in class,
# so you already have a working template for each task. You are encouraged to use AI assistants (ChatGPT, Claude, Copilot, and the like) to help you write and debug your code. The only
# condition is that you supervise the AI rather than trust it blindly: read the code it produces, confirm the inputs are the dataset and columns you actually intend, check that the
# logic matches what the question is asking, and verify that the output is sensible before you accept it. An AI that hands you a confident, wrong answer is worse than no answer at all,
# and catching that is exactly the skill this course is built to teach. Submit your work as a single R file. Put your name in a comment on the very first line, and place your code that
# answers the question below each Question number (for example, # Question 1) so your work can be graded easily. Questions? Slack preferred, direct email (not Canvas email) is ok too.

# Grading: Tier 1 (Q1–Q5):  1 point  each — correct, working result earns the point.
#          Tier 2 (Q6–Q10): 3 points each — 1 working code + 1 correct numeric result + 1 interpretation.

# Question 1 - The DateTime column is stored as text. Convert it to a proper date and report the earliest and the latest intake dates in the data.
Intakes$Intake.DateTime <- as.POSIXct(
  Intakes$DateTime,
  format = "%m/%d/%Y %I:%M:%S %p"
)

Intakes$Intake.Date <- as.Date(Intakes$Intake.DateTime)

earliest_date <- min(Intakes$Intake.Date, na.rm = TRUE)
latest_date <- max(Intakes$Intake.Date, na.rm = TRUE)

earliest_date
latest_date
# The earliest intake date is 2013-10-01.
# The latest intake date is 2025-05-05.

# Question 2 - Report how many intakes have no Name recorded.
missing_names <- sum(
  is.na(Intakes$Name) | trimws(Intakes$Name) == ""
)

missing_names
#49,991 intakes have no name recorded. 

# Question 3 - Report how many Animal.ID values appear more than once. These are animals returning to the shelter.
returning_animals <- Intakes %>%
  filter(!is.na(Animal.ID), Animal.ID != "") %>%
  count(Animal.ID) %>%
  filter(n > 1)

number_returning_animals <- nrow(returning_animals)

number_returning_animals
#13487 Animal.ID values appear more than once. 

# Question 4 - Age.upon.Intake is stored as text (for example "2 years", "3 weeks"). Convert it to a number of years and report the minimum.

age_parts <- strsplit(as.character(Intakes$Age.upon.Intake), " ")

Intakes$Age.Number <- suppressWarnings(
  as.numeric(sapply(age_parts, function(x) {
    if (length(x) >= 1) x[1] else NA
  }))
)

Intakes$Age.Unit <- sapply(age_parts, function(x) {
  if (length(x) >= 2) x[2] else NA
})

Intakes$Age.Years <- case_when(
  grepl("^year", Intakes$Age.Unit, ignore.case = TRUE) ~
    Intakes$Age.Number,
  
  grepl("^month", Intakes$Age.Unit, ignore.case = TRUE) ~
    Intakes$Age.Number / 12,
  
  grepl("^week", Intakes$Age.Unit, ignore.case = TRUE) ~
    Intakes$Age.Number / 52,
  
  grepl("^day", Intakes$Age.Unit, ignore.case = TRUE) ~
    Intakes$Age.Number / 365,
  
  TRUE ~ NA_real_
)

min(Intakes$Age.Years, na.rm = TRUE)
minimum_age <- min(Intakes$Age.Years, na.rm = TRUE)
#The minimum age is -4 years.
#A negative age is impossible and represents a data-entry error.

# Question 5 - Report the mean age at intake including every record, then report it again excluding the impossible ages you found in Question 4.
mean_age_all <- mean(Intakes$Age.Years, na.rm = TRUE)

mean_age_valid <- mean(
  Intakes$Age.Years[Intakes$Age.Years >= 0],
  na.rm = TRUE
)

mean_age_all
mean_age_valid
#The mean age including every record is approximately 1.9371 years.
#The mean age after removing impossible negative ages is approximately 1.9373 years.
#Removing the impossible ages slightly increases the mean age.

### Questions 6-10 require a code answer AND your interpretation of results. Your interpretation can be in comments below your answer.
monthly_counts <- Intakes %>%
  filter(!is.na(Intake.Date)) %>%
  mutate(Month = as.yearmon(Intake.Date)) %>%
  count(Month, name = "Intakes") %>%
  arrange(Month)

monthly_zoo <- read.zoo(
  monthly_counts,
  index.column = 1,
  FUN = as.yearmon
)

monthly_ts <- ts(
  as.numeric(monthly_zoo),
  start = c(
    as.numeric(format(start(monthly_zoo), "%Y")),
    as.numeric(format(start(monthly_zoo), "%m"))
  ),
  frequency = 12
)

summary(monthly_counts$Intakes)
# Question 6 - Aggregate the intakes into a monthly count. Convert that monthly series with as.yearmon() and read.zoo(), then fit auto.arima() to it. Report the model order. In a comment, interpret what the seasonal term represents in the life of an animal shelter.
seasonal_model <- auto.arima(monthly_ts)

seasonal_order <- arimaorder(seasonal_model)
seasonal_order
#The selected model order is ARIMA(0,1,0)(2,0,0)[12]
# Interpretation:The seasonal term represents a pattern in shelter intakes that repeats every 12 months. This indicates that animal intake levels follow a yearly cycle, likely influenced by breeding seasons, weather, holidays, and other recurring factors that affect when animals enter the shelter.

# Question 7 - Forecast your Question 6 model 12 months ahead and plot the actual series against the forecast (solid black line for actuals, dashed line for the forecast). Report the first three forecast values. In a comment, state whether you find the forecast believable and why.
seasonal_forecast <- forecast(seasonal_model, h = 12)

round(seasonal_forecast$mean[1:3], 2)

plot(
  monthly_ts,
  type = "l",
  col = "black",
  lty = 1,
  xlab = "Year",
  ylab = "Monthly intakes",
  main = "Monthly Animal Intakes and 12-Month Forecast"
)

lines(
  seasonal_forecast$mean,
  col = "black",
  lty = 2
)
#A forecast of -31.38, -130.74 and -123.51 
## I do not find this forecast believable because it predicts negative monthly
# intake counts, which are impossible. The final observation is only 137
# intakes because May 2025 is an incomplete month. The model interprets this
# unusually low partial-month value as a sharp decline and extends that decline
# into the forecast. Therefore, the negative forecasts reflect a data-coverage
# problem rather than a realistic expectation for shelter activity.

# Question 8 - Fit a second model to the same monthly series using auto.arima() with the seasonal component turned off (seasonal = FALSE). Report the model order and the AIC for BOTH this model and your Question 6 model. In a comment, state which model fits better and explain what that tells you about shelter intakes.
nonseasonal_model <- auto.arima(
  monthly_ts,
  seasonal = FALSE
)

arimaorder(nonseasonal_model)

seasonal_aic <- AIC(seasonal_model)
nonseasonal_aic <- AIC(nonseasonal_model)

seasonal_aic
nonseasonal_aic
#ARIMA(0,1,0)(2,0,0)[12]
#Nonseasonal Model ARIMA(0,1,0)
#The seasonal model AIC is 1867.801
#The nonseasaonal model AIC is 1891.942
#The seasonal model fits better because it has the lower AIC. 

# Question 9 - Plot your monthly intake series. Identify any month whose value looks inconsistent with the rest of the series, and determine whether it represents a real change in shelter activity or a defect in the data. Then fit your Question 6 model twice, once on the series as-is and once with the questionable observation handled as you see fit, and report how the 12-month forecast changes. In a comment, justify the decision you made and explain what it cost or gained you.
plot(
  monthly_ts,
  type = "l",
  col = "black",
  xlab = "Year",
  ylab = "Monthly intakes",
  main = "Austin Animal Center Monthly Intakes"
)

tail(monthly_counts, 12)

# The final May observation is incomplete.
complete_monthly_counts <- monthly_counts %>%
  filter(Month < max(Month))

complete_monthly_zoo <- read.zoo(
  complete_monthly_counts,
  index.column = 1,
  FUN = as.yearmon
)

complete_monthly_ts <- ts(
  as.numeric(complete_monthly_zoo),
  start = c(
    as.numeric(format(start(complete_monthly_zoo), "%Y")),
    as.numeric(format(start(complete_monthly_zoo), "%m"))
  ),
  frequency = 12
)

model_as_is <- auto.arima(monthly_ts)
model_without_partial_month <- auto.arima(complete_monthly_ts)

forecast_as_is <- forecast(model_as_is, h = 12)
forecast_without_partial_month <- forecast(
  model_without_partial_month,
  h = 12
)

mean_as_is <- mean(forecast_as_is$mean)
mean_without_partial <- mean(
  forecast_without_partial_month$mean
)

mean_as_is
mean_without_partial
mean_without_partial - mean_as_is
#The average 12-month forecast with the incomplete May 2025 data included is -140.3195.
#The average 12-month forecast after removing the incomplete May 2025 data is 910.4661.
#Removing the incomplete month changes the average forecast by 1050.786 intakes.

# Interpretation:
#The month that appears inconsistent is May 2025 because the dataset only includes data through May 4, making it an incomplete month rather than a true decrease in shelter activity. I removed the incomplete month before refitting the model. This produced a much more realistic forecast, increasing the average forecast by about 1,050.8 intakes. Although removing the partial month eliminates a few days of valid observations, it prevents the model from being distorted by an incomplete month and results in a more accurate forecast.

# Question 10 - Split the monthly counts into two series, dogs and cats, and fit auto.arima() to each. Report both model orders and forecast each one 12 months ahead. In a comment, state which species shows the stronger seasonal pattern and explain why a shelter would see that.
dog_monthly <- Intakes %>%
  filter(Animal.Type == "Dog") %>%
  mutate(Month = as.yearmon(Intake.Date)) %>%
  count(Month, name = "Intakes") %>%
  arrange(Month)

cat_monthly <- Intakes %>%
  filter(Animal.Type == "Cat") %>%
  mutate(Month = as.yearmon(Intake.Date)) %>%
  count(Month, name = "Intakes") %>%
  arrange(Month)

dog_zoo <- read.zoo(
  dog_monthly,
  index.column = 1,
  FUN = as.yearmon
)

cat_zoo <- read.zoo(
  cat_monthly,
  index.column = 1,
  FUN = as.yearmon
)

dog_ts <- ts(
  as.numeric(dog_zoo),
  start = c(
    as.numeric(format(start(dog_zoo), "%Y")),
    as.numeric(format(start(dog_zoo), "%m"))
  ),
  frequency = 12
)

cat_ts <- ts(
  as.numeric(cat_zoo),
  start = c(
    as.numeric(format(start(cat_zoo), "%Y")),
    as.numeric(format(start(cat_zoo), "%m"))
  ),
  frequency = 12
)

dog_model <- auto.arima(dog_ts)
cat_model <- auto.arima(cat_ts)

arimaorder(dog_model)
arimaorder(cat_model)

dog_forecast <- forecast(dog_model, h = 12)
cat_forecast <- forecast(cat_model, h = 12)

dog_forecast$mean
cat_forecast$mean

#The dog model order is ARIMA(1,1,1)(1,0,0)[12]
#The cat model order is ARIMA(1,0,0)(0,1,1)[12]

# Dog 12-month forecast:
# Jan: 252.5263
# Feb: 261.2730
# Mar: 268.5327
# Apr: 258.9265
# May: 206.7610
# Jun: 92.6587
# Jul: 116.0929
# Aug: 142.0614
# Sep: 173.6319
# Oct: 198.3773
# Nov: 199.3934
# Dec: 231.3198

# Cat 12-month forecast:
# Jan: 178.7900
# Feb: 157.5280
# Mar: 234.9940
# Apr: 411.2751
# May: 509.9972
# Jun: 111.8096
# Jul: 147.1716
# Aug: 237.0605
# Sep: 292.6634
# Oct: 330.6572
# Nov: 207.5627
# Dec: 165.1384

# Interpretation:
# The cat model, ARIMA(1,0,0)(0,1,1)[12], shows the stronger seasonal pattern because 
#it includes a seasonal differencing term and a seasonal moving-average component. 
#The forecasts also show a much larger increase during the spring months than the 
#dog forecasts. This is expected because shelters experience "kitten season" each year, 
#when warmer weather leads to more litters of kittens entering shelters. 
#Dog intakes are generally more consistent throughout the year, so their seasonal pattern is weaker.
