# Missing-value visualization and imputation examples
# 1
data("iris")
head(iris)

# 2
#introduce missing values
set.seed(123)
iris_missing <-iris

iris_missing$Sepal.Length[sample(1:nrow(iris),10)]<-NA

#install and load VIM package for missing data visualization
install.packages("VIM")
library(VIM)

#Visualize missing values
aggr(iris_missing,col=c('navyblue','red'),numbers=TRUE,sortVars=TRUE)

# 3
library(VIM)
data(airquality)
head(airquality)

quality_air <- airquality

#Visualize missing values
aggr(quality_air,col=c('green','purple'),numbers=TRUE,sortVars=TRUE)

# 4 
library(dplyr)
iris_filled <- iris_missing %>%
  mutate(across(where(is.numeric), ~ ifelse(is.na(.), mean(., na.rm = TRUE), .)))

summary(is.na(iris_filled))

# 5
summary(iris)

# 6
hist(iris$Sepal.Length, 
     main = "Sepal Length", 
     xlab = "Length", 
     col = "blue", 
     border = "black")

# 7
library(ggplot2)
ggplot(iris, aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point(color = "black") +
  labs(title = "Scatterplot for Sepal.Length against Petal.Length", x = "Sepal.Length", y = "Petal.Length")

# 8
install.packages("psych")
library(psych)

result <- corr.test(iris$Sepal.Length, iris$Petal.Length)
print(result)

# 9 testing and splitting
library(caret)
split <- sample(1:nrow(iris), size = 0.8 * nrow(iris))
train_data <- iris[split, ]
test_data <- iris[-split, ]

dim(train_data)
dim(test_data)

# 10

# Z-scores
z_scores <- scale(iris$Sepal.Length)

outlierz<- iris$Sepal.Length[abs(z_scores) > 3]
outlierz


