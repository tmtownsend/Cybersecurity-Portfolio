# Teshedra Townsend
# Quiz 5

# Clear any existing user-defined objects
rm(list=ls())

library(tidyverse)
library(janitor)
library(lubridate)
library(skimr)
library(DataExplorer)
library(lpSolve)

# Download the Chicago Food Inspections data (data dictionary: https://data.cityofchicago.org/Health-Human-Services/Food-Inspections/4ijn-s7e5)
inspections <- read_csv("https://data.cityofchicago.org/resource/4ijn-s7e5.csv?$limit=50000", show_col_types = FALSE)

# Question 1 - Report how many distinct establishments (license_) appear in the data.
inspections %>%
  summarise(distinct_establishments = n_distinct(license_))
#Result: 16,659

# Question 2 - Report which column has the most missing values, and how many.
inspections %>%
  summarise(across(everything(), ~sum(is.na(.)))) %>%
  pivot_longer(everything(),
               names_to = "column",
               values_to = "missing_values") %>%
  arrange(desc(missing_values)) %>%
  slice(1)
#The violations column has the most missing values, with 16,181.  

# Question 3 - Report how many distinct values appear in the city column.
inspections %>%
  summarise(distinct_cities = n_distinct(city))
#Result: 40

# Question 4 - Report how many inspections have a results value of "Fail".
inspections %>%
  filter(results == "Fail") %>%
  summarise(failed_inspections = n())
#8,895 failed inspections

# Question 5 - Report which establishment (dba_name) failed the most inspections, and how many times it failed.
inspections %>%
  filter(results == "Fail") %>%
  count(dba_name, name = "failures") %>%
  arrange(desc(failures)) %>%
  slice(1)
#Subway with 77 failed inspections

### Questions 6-10 require a code answer AND your interpretation of results. Your interpretation can be in comments below your answer.
# Question 6 - Group by facility_type and compute both the number of inspections and the fail rate for each type, keeping only those types with at least 100 inspections. Plot the fail rates as a bar chart. Report the facility type with the highest fail rate. In a comment, interpret what that tells you.

#group the data
facility_summary <- inspections %>%
  group_by(facility_type) %>%
  summarise(
    number_inspections = n(),
    fail_rate = mean(results == "Fail", na.rm = TRUE)
  ) %>%
  filter(number_inspections >= 100) %>%  #keep only facility types that have at least 100 inspections.
  arrange(desc(fail_rate))               #sout the facility types from highest to lwest failure rate. 

facility_summary

#Create a bar chart comparing failures rates across facility types. 
ggplot(facility_summary,
       aes(x = reorder(facility_type, fail_rate),
           y = fail_rate)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Fail Rate by Facility Type",
    x = "Facility Type",
    y = "Fail Rate"
  ) +
  scale_y_continuous(labels = scales::percent)

# Display the facility type with the highest failure rate.
facility_summary %>%
  slice(1)
# Mobile Food Preparer had the highest failure rate among facility
# types with at least 100 inspections in this 50,000-record extract.
# Of its 393 inspections, approximately 22.9% resulted in failure.
# These results describe this extract, not the entire dataset.

# Question 7 - Anti-join the facility_type values in the data against the tribble of standard facility categories supplied below. Report how many facility types are NOT on the standard list. In a comment, interpret what that says about how the facility_type field is recorded.

#create the standard list of facility categories. 
standard_facilities <- tribble(
  ~facility_type,
  "Restaurant",
  "Grocery Store",
  "School",
  "Bakery",
  "Daycare Above and Under 2 Years",
  "Catering"
)
# Find facility types in the inspection data that are not on the standard list.
nonstandard_facilities <- inspections %>%
  distinct(facility_type) %>%
  anti_join(standard_facilities, by = "facility_type")
# Count how many facility types are not on the standard list.
nonstandard_facilities %>%
  summarise(number_not_standard = n())
# Display the facility types that are not on the standard list.
nonstandard_facilities
# Interpretation: There are 184 facility types that are not included
# on the standard facility list. This suggests that the facility_type
# field is not recorded using only a small set of standardized categories.
# Instead, it contains many different and more specific facility descriptions.
# Question 8 - Plot the number of inspections per month across the life of the dataset. Identify any break or anomaly in the series, investigate it, and in a comment explain whether it reflects a real change in inspection activity or a change in how the data is collected.

# Convert the inspection date to Date format and count inspections by month.
monthly_inspections <- inspections %>%
  mutate(
    inspection_date = as.Date(inspection_date),
    month = floor_date(inspection_date, "month")
  ) %>%
  count(month)

# Plot the number of inspections per month.
ggplot(monthly_inspections, aes(x = month, y = n)) +
  geom_line() +
  labs(
    title = "Chicago Food Inspections by Month",
    x = "Month",
    y = "Number of Inspections"
  )

# Check the date range to investigate the unusual drop at the end.
inspections %>%
  summarise(
    earliest_date = min(as.Date(inspection_date), na.rm = TRUE),
    latest_date = max(as.Date(inspection_date), na.rm = TRUE)
  )

# Examine the most recent monthly inspection counts.
monthly_inspections %>%
  arrange(desc(month)) %>%
  slice_head(n = 12)
range(as.Date(inspections$inspection_date), na.rm = TRUE)
# This 50,000-record extract covers February 27, 2024 through
# November 13, 2026. February 2024 and November 2026 are partial
# months, so their counts are not directly comparable with full
# months. November contains 323 inspections in this extract.
# The endpoint drops do not establish a real decline in activity.
# The row limit also means this is not the full historical dataset.

# Question 9 - The Chicago Department of Public Health runs food inspections out of two field offices. Next month the North Office can staff at most 50 inspections and the South Office at most 40. Three districts must be covered: Lakeview requires at least 30 inspections, Pilsen at least 35, and Englewood at least 20. The travel cost per inspection depends on which office covers which district:
#    ------------------------------------------------------------
#    -                - Lakeview - Pilsen - Englewood -  Capacity
#    ------------------------------------------------------------
#    - North Office   - $4       - $6     - $8        -  50
#    - South Office   - $7       - $3     - $5        -  40
#    ------------------------------------------------------------
#    - Required       - 30       - 35     - 20
#
#    Every district's requirement must be met and neither office may exceed its capacity. Inspections are whole numbers, not decimals.
#    Write the objective function and the constraints, solve the model with lp(), and report how many inspections each office sends to each district as well as the minimum total travel cost.
#    In a comment, explain why the solver routes the work the way it does.
# Travel cost per inspection for each office-district combination.
objective <- c(4, 6, 8, 7, 3, 5)

# Set up the capacity and district coverage constraints.
constraints <- matrix(c(
  1, 1, 1, 0, 0, 0,   # North Office capacity
  0, 0, 0, 1, 1, 1,   # South Office capacity
  1, 0, 0, 1, 0, 0,   # Lakeview requirement
  0, 1, 0, 0, 1, 0,   # Pilsen requirement
  0, 0, 1, 0, 0, 1    # Englewood requirement
), nrow = 5, byrow = TRUE)

# North and South cannot exceed capacity.
# Each district must receive at least its required number of inspections.
directions <- c("<=", "<=", ">=", ">=", ">=")

requirements <- c(50, 40, 30, 35, 20)

# Solve the model using whole-number inspections.
q9_solution <- lp(
  direction = "min",
  objective.in = objective,
  const.mat = constraints,
  const.dir = directions,
  const.rhs = requirements,
  all.int = TRUE
)

# Display the solution.
q9_solution$solution

# Display the minimum total travel cost.
q9_solution$objval

# Display the solver status.
q9_solution$status

# North Office sends 30 inspections to Lakeview, 15 to Pilsen,
# and 0 to Englewood.
# South Office sends 0 inspections to Lakeview, 20 to Pilsen,
# and 20 to Englewood.
# The minimum total travel cost is $370.

# Interpretation: The solver sends Lakeview inspections to the North Office
# because North has the lower travel cost for Lakeview. South's limited
# capacity is used for Pilsen and Englewood because South has lower travel
# costs for those districts. This allocation meets all district requirements
# without exceeding either office's capacity while minimizing total cost.

# Question 10 - Staff departures cut the South Office's capacity from 40 down to 25. Change ONLY that number in your Question 9 model and re-solve. Report the solution vector, the objective value, AND the status code that lp() returns. In a comment, state whether this is a valid solution and justify your answer.

# Change only the South Office capacity from 40 to 25.
requirements_q10 <- c(50, 25, 30, 35, 20)

# Re-solve the same model with the reduced South Office capacity.
q10_solution <- lp(
  direction = "min",
  objective.in = objective,
  const.mat = constraints,
  const.dir = directions,
  const.rhs = requirements_q10,
  all.int = TRUE
)

# Display the solution vector.
q10_solution$solution

# Display the objective value.
q10_solution$objval

# Display the solver status code.
q10_solution$status

# Solution vector = 0 0 0 0 0 0
# Objective value = 0
# Status code = 2

# Interpretation: This is not a valid solution because status code 2
# indicates that the model is infeasible. North Office can perform at most
# 50 inspections and South Office can perform at most 25, giving a total
# capacity of 75 inspections. However, Lakeview, Pilsen, and Englewood
# require at least 85 inspections in total. Therefore, there is not enough
# capacity to meet all three district requirements.

