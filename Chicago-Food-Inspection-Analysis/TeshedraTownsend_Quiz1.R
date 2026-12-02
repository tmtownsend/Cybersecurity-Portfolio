# Teshedra Townsend
# Quiz 1

# Clear any existing user-defined objects
rm(list=ls())

library(dplyr)
library(e1071)
library(reshape2)
library(ggplot2)
library(zoo)

# Download the real-time USGS Earthquake data
USGS <- read.csv("https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_month.csv")

# Welcome to your first hands-on work in R. Don't worry if the language feels unfamiliar, every question below is a small variation on the example script we worked through in class, 
# so you already have a working template for each task. You are encouraged to use AI assistants (ChatGPT, Claude, Copilot, and the like) to help you write and debug your code. The only
# condition is that you supervise the AI rather than trust it blindly: read the code it produces, confirm the inputs are the dataset and columns you actually intend, check that the 
# logic matches what the question is asking, and verify that the output is sensible before you accept it. An AI that hands you a confident, wrong answer is worse than no answer at all,
# and catching that is exactly the skill this course is built to teach. Submit your work as a single R file. Put your name in a comment on the very first line, and place your code that
# answers the question below each Question number (for example, # Question 1) so your work can be graded easily. Questions? Slack preferred, direct email (not Canvas email) is ok too.

# Grading: Tier 1 (Q1–Q5):  1 point  each — correct, working result earns the point.
#          Tier 2 (Q6–Q10): 3 points each — 1 working code + 1 correct numeric result + 1 interpretation.

# Question 1 - Read the earthquake data into R from the URL above, then report how many earthquakes were recorded in the past 30 days.
View(USGS) #View the dataframe
nrow(USGS) #how many were recorded in the last 30 days

# Question 2 - Find the single largest earthquake in the dataset and report both its magnitude (mag) and its location (place)
USGS %>% arrange(desc(mag)) %>% select(mag,place) %>% head(1)

# Question 3 - How many of these earthquakes were recorded by the Texas seismic network (net == "tx")?
USGS %>% filter(net == "tx") %>% nrow()

# Question 4 - Report how many earthquakes had a magnitude of 4.5 or greater — the rough threshold above which quakes are widely felt and can cause damage.
USGS %>% filter(mag >= 4.5) %>% nrow()

# Question 5 - Report the mean magnitude (mag) of all earthquakes in the dataset.
mean(USGS$mag, na.rm=TRUE)

### Questions 6-10 require a code answer AND your interpretation of results. Your interpretation can be in comments below your answer.
# Question 6 - Compute the median magnitude and compare it to the mean from Question 5. State which is larger and explain in a comment what that difference says about the shape (skew) of the magnitude distribution.
mean(USGS$mag, na.rm=TRUE)
median(USGS$mag, na.rm=TRUE)
#The mean magnitude(1.667483) is larger than the median magnitude(1.42). 
#Indicating that the distrubion of earthquake magnitudes is right skewed. 

# Question 7 - Compute the skewness and kurtosis of magnitude. In a comment, interpret each: what does the sign of the skewness say about the tail, and what does the kurtosis say about how peaked or heavy-tailed the distribution is? 
skewness(USGS$mag, na.rm=TRUE)
kurtosis(USGS$mag, na.rm=TRUE)
#The skewnew is 1.077447, which is positive. This indicates the magnitude 
#distribution is right-skewed, meaning most earthquakes have smaller magnitude 
# The kurtosis is 0.9684189, indicating the distribution has somewhat heavier
#tails and is slighly more peaked than a normal distribution. 

# Question 8 - Compute the first quartile (25th percentile), third quartile (75th percentile), and the interquartile range (IQR) of magnitude. In a comment, state the range the middle 50% of earthquakes fall within and what that tells you about typical earthquake size.
quantile(USGS$mag, 0.25, na.rm=TRUE)
quantile(USGS$mag, 0.75, na.rm=TRUE)
IQR(USGS$mag, na.rm=TRUE)
#The first quartile(25th) is 0.8 and the third quartile(75th) is 2.1. 
#This means the middle 50% of earthquake magnitudes fall between 0.8 and 2.1. 
#the IQR is 1.3, indicating that most earthquakes are small in magnitude

# Question 9 - Compute the mean magnitude of just the Texas-network earthquakes (net == "tx") and compare it to the overall mean from Question 5. In a comment, explain why Texas earthquakes might differ from the global average.
mean(USGS$mag, na.rm=TRUE)
USGS %>% filter(net == "tx") %>% summarise(Texas_Mean_Magnitude = mean(mag, na.rm=TRUE))
# The mean magnitude for Texas-network earthquakes is 1.278031, which is lower than the overal mean magnitude of 1.667483. 

# Question 10 - Filter the data to keep only events whose type is "earthquake" (removing quarry blasts and other non-tectonic events), then recompute the mean magnitude. In a comment, state whether it changed from Question 5 and explain why removing non-earthquake events matters before trusting a statistic.
mean(USGS$mag, na.rm=TRUE)
USGS %>% filter(type == "earthquake") %>% summarise(Earthquake_Only_Mean = mean(mag, na.rm=TRUE))
#The mean magnitude changed slightly from 1.667483 to 1.672813 after removing
# non-earthquake events. This shows that non-earthquake events, such as quarry
# blasts and explosions, can influence the overall average.