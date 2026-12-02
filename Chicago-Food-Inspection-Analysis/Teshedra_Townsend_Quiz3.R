# Teshedra Townsend
# Quiz 3

# Clear any existing user-defined objects
rm(list = ls())

library(dplyr)
library(ggplot2)
library(corrplot)
library(palmerpenguins)

# Collect data from palmerpenguins
data(penguins)

# Question 1 - Using penguins, run a one-way ANOVA of body_mass_g by species,
# report the p-value, and state whether species significantly affects body mass at 0.05.
q1.model <- aov(body_mass_g ~ species, data = penguins)
q1.summary <- summary(q1.model)
q1.pvalue <- q1.summary[[1]][["Pr(>F)"]][1]

q1.summary
q1.pvalue

# Result: p-value = 2.892368e-82.
# Because the p-value is below 0.05, species significantly affects penguin body mass.

# Question 2 - Run a t.test comparing body_mass_g between male and female penguins;
# report the p-value and whether the difference is significant at 0.05.
q2.test <- t.test(body_mass_g ~ sex, data = penguins)
q2.test
q2.test$p.value

# Result: p-value = 4.793891e-16.
# Because the p-value is below 0.05, male and female penguins have significantly
# different mean body masses. Males are heavier on average than females.

# Question 3 - Report the Pearson correlation between flipper_length_mm and body_mass_g.
q3.correlation <- cor(
  penguins$flipper_length_mm,
  penguins$body_mass_g,
  use = "complete.obs",
  method = "pearson"
)
q3.correlation

# Result: r = 0.871202, indicating a strong positive relationship between
# flipper length and body mass.

# Question 4 - Square that correlation to obtain r² and report it.
q4.r.squared <- q3.correlation^2
q4.r.squared

# Result: r-squared = 0.758993, or approximately 75.90%.

# Question 5 - Report the Pearson correlation between bill_length_mm and bill_depth_mm.
q5.correlation <- cor(
  penguins$bill_length_mm,
  penguins$bill_depth_mm,
  use = "complete.obs",
  method = "pearson"
)
q5.correlation

# Result: r = -0.235053, indicating a weak negative overall relationship.

### Questions 6-10 require a code answer AND your interpretation of results.

# Question 6 - Run a two-way ANOVA body_mass_g ~ species + sex + species:sex.
# Report the three p-values, and state whether each main factor matters and
# whether the interaction term is significant.
q6.model <- aov(body_mass_g ~ species + sex + species:sex, data = penguins)
q6.summary <- summary(q6.model)
q6.summary

q6.pvalues <- q6.summary[[1]][["Pr(>F)"]][1:3]
names(q6.pvalues) <- c("species", "sex", "species:sex")
q6.pvalues

# Results:
# Species p-value = 1.540207e-123
# Sex p-value = 1.902273e-57
# Species-by-sex interaction p-value = 0.0001973489
# All three p-values are below 0.05. Species and sex both significantly affect
# body mass. The interaction is also significant, meaning the size of the
# male-female body-mass difference is not identical across all three species.

# Question 7 - Build a correlation matrix of the four measurement columns and
# render it with corrplot. Name the most strongly positive pair and the negative pair.
measurement.columns <- penguins %>%
  select(bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g)

q7.cor.matrix <- cor(measurement.columns, use = "complete.obs")
q7.cor.matrix

corrplot(q7.cor.matrix, method = "number")

# Results: The strongest positive pair is flipper_length_mm and body_mass_g,
# with r = 0.871202. The negative pairs are bill_depth_mm and body_mass_g
# (r = -0.471916) and bill_length_mm and bill_depth_mm (r = -0.235053).
# Therefore, the strongest negative pair is bill_depth_mm and body_mass_g.

# Question 8 - Compute the bill-length/bill-depth correlation separately within each species.
q8.correlations <- penguins %>%
  group_by(species) %>%
  summarize(
    correlation = cor(bill_length_mm, bill_depth_mm, use = "complete.obs"),
    .groups = "drop"
  )
q8.correlations

# Results:
# Adelie: r = 0.391
# Chinstrap: r = 0.654
# Gentoo: r = 0.643
# The overall correlation is negative even though each within-species correlation
# is positive because the species form separate groups with different typical bill
# dimensions. Combining the groups creates a misleading overall pattern, an example
# of Simpson's paradox. This warns that one correlation number can hide important
# group-level differences, so relevant categories should be checked separately.

# Question 9 - Square the flipper/body-mass correlation and confirm it equals
# the Multiple R-squared from the corresponding linear regression.
q9.correlation.squared <- q3.correlation^2
q9.model <- lm(body_mass_g ~ flipper_length_mm, data = penguins)
q9.model.r.squared <- summary(q9.model)$r.squared

q9.correlation.squared
q9.model.r.squared
all.equal(q9.correlation.squared, q9.model.r.squared)

# Results: The squared correlation and regression Multiple R-squared both equal
# 0.758993. This means approximately 75.90% of the variation in penguin body mass
# is statistically associated with its linear relationship with flipper length.
# It does not prove that longer flippers cause greater body mass.

# Question 10 - Re-run the Q1 ANOVA and compute mean body mass for each species.
q10.model <- aov(body_mass_g ~ species, data = penguins)
summary(q10.model)

q10.means <- penguins %>%
  group_by(species) %>%
  summarize(
    mean_body_mass_g = mean(body_mass_g, na.rm = TRUE),
    .groups = "drop"
  )
q10.means

# Results:
# Adelie mean = 3701 g
# Chinstrap mean = 3733 g
# Gentoo mean = 5076 g
# The significant ANOVA p-value only shows that at least one species mean differs;
# it does not identify the direction or practical size of the differences. The group
# means show that Gentoo penguins are much heavier on average, while Adelie and
# Chinstrap penguins have similar average body masses.
