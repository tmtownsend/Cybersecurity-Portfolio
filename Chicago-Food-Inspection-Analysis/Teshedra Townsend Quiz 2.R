# Teshedra Townsend
# Quiz 2

# Clear any existing user-defined objects
rm(list=ls())
install.packages("corrplot")

library(dplyr)
library(ggplot2)
library(MASS)
library(corrplot)

# Download Medical Costs Personal Dataset from https://www.kaggle.com/datasets/mirichoi0218/insurance/data
insurance <- read.csv(file.choose())

# Welcome to your second hands-on work in R. Don't worry if the language still feels unfamiliar, every question below is a small variation on the example script we worked through in class, 
# so you already have a working template for each task. You are encouraged to use AI assistants (ChatGPT, Claude, Copilot, and the like) to help you write and debug your code. The only
# condition is that you supervise the AI rather than trust it blindly: read the code it produces, confirm the inputs are the dataset and columns you actually intend, check that the 
# logic matches what the question is asking, and verify that the output is sensible before you accept it. An AI that hands you a confident, wrong answer is worse than no answer at all,
# and catching that is exactly the skill this course is built to teach. Submit your work as a single R file. Put your name in a comment on the very first line, and place your code that
# answers the question below each Question number (for example, # Question 1) so your work can be graded easily. Questions? Slack preferred, direct email (not Canvas email) is ok too.

# Grading: Tier 1 (Q1–Q5):  1 point  each — correct, working result earns the point.
#          Tier 2 (Q6–Q10): 3 points each — 1 working code + 1 correct numeric result + 1 interpretation.

# Question 1 - Fit lm(charges ~ age), and report the slope coefficient for age, the added cost per additional year of age.
model1 <- lm(charges ~ age, data = insurance)

coef(model1)["age"]

# Question 2 - Report the adjusted R-squared of that charges ~ age model. 
summary(model1)$adj.r.squared
# Question 3 - Report the overall p-value of the charges ~ age model and state whether it is significant at the 0.05 level.
summary(model1)$fstatistic

pf(summary(model1)$fstatistic[1],
   summary(model1)$fstatistic[2],
   summary(model1)$fstatistic[3],
   lower.tail = FALSE)
# Comment:
# If the p-value is less than 0.05, the model is statistically significant.

# Question 4 - Using the charges ~ age model, predict the charges for a 45-year-old.

predict(model1,
        newdata = data.frame(age = 45))
# Question 5 - Fit lm(charges ~ bmi) and report the slope coefficient for bmi, the added cost per one-unit increase in BMI.
model2 <- lm(charges ~ bmi, data = insurance)

coef(model2)["bmi"]
### Questions 6-10 require a code answer AND your interpretation of results. Your interpretation can be in comments below your answer.
# Question 6 - Fit the multiple regression lm(charges ~ age + bmi + children). Report the three slope coefficients, and in a comment state which predictor moves charges the most per unit and what that implies.
model3 <- lm(charges ~ age + bmi + children,
             data = insurance)

summary(model3)

coef(model3)
# Compare the absolute values of the coefficients for age,
# bmi, and children. The largest coefficient represents
# the greatest increase in charges for a one-unit increase
# while holding the other variables constant.

# Question 7 - Using your Q6 model, predict the charges for a new person aged 50, BMI 30, with 2 children, by plugging those values into the fitted equation. In a comment, state whether the prediction looks reasonable and how you'd check it.
predict(model3,
        newdata = data.frame(
          age = 50,
          bmi = 30,
          children = 2
        ))
# The prediction appears reasonable if it falls within
# the general range of insurance charges in the dataset.
# I would verify it by comparing it to similar observations
# and examining the model residuals.
# Question 8 - Fit a second-order polynomial model lm(charges ~ poly(age, 2)) and compare its adjusted R² to the linear charges ~ age model from Q2. In a comment, state whether the polynomial term meaningfully improves the fit or whether the added complexity isn't justified. 
poly.model <- lm(charges ~ poly(age, 2),
                 data = insurance)

summary(poly.model)$adj.r.squared

summary(model1)$adj.r.squared
# Question 9 - Check for multicollinearity among age, bmi, and children using corrplot from the template. In a comment, state whether the three predictors look independent or collinear based on the off-diagonal values. 
cor.matrix <- cor(insurance[, c("age","bmi","children")])

cor.matrix

corrplot(cor.matrix,
         method = "number")

# Question 10 - Compare the "charges ~ age" model against the "charges ~ age + bmi + children" model by adjusted R². In a comment, state which you'd trust more and why, and name one thing you'd verify before believing the result.
summary(model1)$adj.r.squared

summary(model3)$adj.r.squared

anova(model1, model3)

