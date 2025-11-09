head(iris)
str(iris)
summary(iris)

mean(iris$Sepal.Length)
median(iris$Sepal.Length)

# To find the mode, create a table of frequencies
freq_table <- table(iris$Sepal.Length)
# Find the name of the most frequent value
names(freq_table)[which.max(freq_table)]

# Calculate the range
range_val <- range(iris$Sepal.Length)
max(range_val) - min(range_val)

# Calculate variance
var(iris$Sepal.Length)

# Calculate standard deviation
sd(iris$Sepal.Length)

# Calculate the Interquartile Range
IQR(iris$Sepal.Length)

# Get specific quantiles (e.g., 25th and 75th percentiles)
quantile(iris$Sepal.Length, probs = c(0.25, 0.75))

library(dplyr)

# Calculate mean, sd, and count for each species
iris %>%
  group_by(Species) %>%
  summarise(
    count = n(),
    mean_sepal_length = mean(Sepal.Length),
    sd_sepal_length = sd(Sepal.Length),
    mean_petal_length = mean(Petal.Length),
    sd_petal_length = sd(Petal.Length)
  )

pairs(iris[, 1:4], main = "Scatterplot Matrix of Iris Data", col = iris$Species)


# Exercise part
library(readr)

url <- "https://drive.google.com/uc?export=download&id=1rgdfBB2karf4BusnXRd8WnVYQou-QSLy"
dataset <- read_csv(url)

head(dataset)
str(dataset)
summary(dataset)

mean(dataset$jaundice_level_mg_dl)
median(dataset$oxygen_saturation)

# To find the mode, create a table of frequencies
freq_table <- table(dataset$jaundice_level_mg_dl)
# Find the name of the most frequent value
names(freq_table)[which.max(freq_table)]

# Calculate the range
range_val <- range(dataset$jaundice_level_mg_dl)
max(range_val) - min(range_val)

# Calculate variance
var(dataset$jaundice_level_mg_dl)
sd(dataset$jaundice_level_mg_dl)

# Calculate the Interquartile Range
IQR(dataset$jaundice_level_mg_dl)

# Get specific quantiles (e.g., 25th and 75th percentiles)
quantile(dataset$jaundice_level_mg_dl, probs = c(0.25, 0.75))

library(dplyr)

# Calculate mean, sd, and count for each species
dataset %>%
  group_by(name) %>%
  summarise(
    count = n(),
    mean_heart_rate = mean(heart_rate_bpm),
    sd_heart_rate = sd(heart_rate_bpm),
    mean_respiratory_rate_bpm = mean(respiratory_rate_bpm),
    sd_respiratory_rate_bpm = sd(respiratory_rate_bpm)
  )

#Multivariate Analysis
vars <- c("birth_weight_kg", "birth_length_cm", "head_circumference_cm",
          "temperature_c", "heart_rate_bpm", "respiratory_rate_bpm",
          "oxygen_saturation", "jaundice_level_mg_dl")
pairs(dataset[, vars],
      main = "Scatterplot Matrix of Newborn Vital Parameters",
      col = as.factor(dataset$risk_level))



