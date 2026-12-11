

dataset <- read.csv("data/population_data.csv")

#mssing values
missing_values <- colSums(is.na(dataset))
print(missing_values)

# colmns correct data type
dataset$Age <- as.numeric(dataset$Age)
dataset$Income <- as.numeric(dataset$Income)
dataset$Years_of_Experience <- as.numeric(dataset$Years_of_Experience)

# Categorical colmns
dataset$Gender <- as.factor(dataset$Gender)
dataset$Marital_Status <- as.factor(dataset$Marital_Status)
dataset$Region <- as.factor(dataset$Region)

str(dataset)
summary(dataset)

library(dplyr)

# a) Group by Marital_Status, Gender, Region. summarize mean Income and Years_of_Experience
common_combinations <- dataset %>%
  group_by(Marital_Status, Gender, Region) %>%
  summarise(
    count = n(),
    mean_income = mean(Income, na.rm = TRUE),
    mean_experience = mean(Years_of_Experience, na.rm = TRUE)
  ) %>%
  arrange(desc(count))

print(common_combinations)


# b)	Explore association rules between Age groups and Marital_Status 
library(arules)

# Create Age Groups
dataset$Age_Group <- cut(dataset$Age, breaks = c(18, 25, 35, 45, 60, Inf), 
                         labels = c("18-25", "26-35", "36-45", "46-60", "60+"))

# variables as factors
dataset$Marital_Status <- as.factor(dataset$Marital_Status)
dataset$Age_Group <- as.factor(dataset$Age_Group)

# As Subset
subset_data <- dataset[, c("Age_Group", "Marital_Status")]

# to transactions
trans <- as(subset_data, "transactions")


# apriori alg to find associations between Age_Group and Marital_Status
rules <- apriori(trans, parameter = list(supp = 0.001, conf = 0.5),
                 appearance = list(lhs = paste0("Age_Group=", levels(dataset$Age_Group)), 
                                   rhs = paste0("Marital_Status=", levels(dataset$Marital_Status))),
                 control = list(verbose = FALSE))

# check
if (length(rules) > 0) {
  inspect(sort(rules, by = "lift")[1:min(10, length(rules))])
} else {
  print("No rules found. lower further.")
}

# 2
# a)	Discretize the Income variable into bins of equal width, and analyze the distribution of individuals across these bins
# Load necessary libraries
library(dplyr)

# income equal width
income_bins <- cut(dataset$Income, breaks = 5, labels = c("Low", "Lower-Middle", "Middle", "Upper-Middle", "High"))

# Add bins
dataset <- dataset %>% mutate(Income_Bin = income_bins)

# Analyze
income_distribution <- dataset %>%
  group_by(Income_Bin) %>%
  summarise(count = n()) %>%
  arrange(desc(count))

print(income_distribution)

# b) b)	Apply K-means clustering to group individuals based on their Income and Years_of_Experience, and analyze how these groups differ in their demographic characteristics. 
library(ggplot2)

# Remove missing values
dataset_clean <- na.omit(dataset)

# Apply K-means clustering
set.seed(123)
kmeans_result <- kmeans(dataset_clean[, c("Income", "Years_of_Experience")], centers = 3, nstart = 25)

# Add cluster results
dataset_clean$Cluster <- as.factor(kmeans_result$cluster)

# Analyze
cluster_summary <- dataset_clean %>%
  group_by(Cluster) %>%
  summarise(
    mean_income = mean(Income),
    mean_experience = mean(Years_of_Experience),
    gender_dist = list(table(Gender)),
    marital_status_dist = list(table(Marital_Status)),
    age_mean = mean(Age)
  )

print(cluster_summary)

# View
ggplot(dataset_clean, aes(x = Income, y = Years_of_Experience, color = Cluster)) +
  geom_point() +
  labs(title = "K-means Clustering: Income vs. Years of Experience",
       x = "Income", y = "Years of Experience")

# c) strongest correlations observed among Age, Income, Years_of_Experience, and demographic variables, 
library(corrplot)

# correlation matrix
correlation_matrix <- dataset %>%
  select(Age, Income, Years_of_Experience) %>%
  cor(use = "complete.obs")

# view
print(correlation_matrix)

# plot
corrplot(correlation_matrix, method = "circle")






