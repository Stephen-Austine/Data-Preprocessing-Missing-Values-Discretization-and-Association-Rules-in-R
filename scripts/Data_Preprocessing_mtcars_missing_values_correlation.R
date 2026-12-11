# Load mtcars dataset
df <- mtcars

# Check for missing values in the dataset
colSums(is.na(df))

# Summary statistics of the dataset
summary(df)

# Scatter plot smoothed trend line
plot(df$mpg, df$hp,span = 2/3, degree = 1,
     family = "symmetric",
     xlab = "Miles Per Gallon (mpg)", 
     ylab = "Horsepower (hp)",
     evaluation = 50, lpars = list())

# Correlation test (Pearson method by default)
cor.test(df$mpg, df$hp, method = "pearson")
# since it is closer to one there is a strong negative correlation.